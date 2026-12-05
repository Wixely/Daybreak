using Dapper;
using Microsoft.Extensions.Diagnostics.HealthChecks;

namespace Daybreak.Data;

public sealed class DatabaseHealthCheck(DatabaseConnectionFactory connections) : IHealthCheck
{
    public async Task<HealthCheckResult> CheckHealthAsync(
        HealthCheckContext context,
        CancellationToken cancellationToken = default)
    {
        try
        {
            await using var connection = await connections.OpenAsync(cancellationToken);
            await connection.ExecuteAsync(new CommandDefinition("""
                SELECT 1 FROM HouseholdSettings
                CROSS JOIN Activities CROSS JOIN OneOffTasks CROSS JOIN Occurrences
                CROSS JOIN OccurrenceEvents CROSS JOIN AgentCredentials CROSS JOIN AgentAccessEvents
                LIMIT 0;
                """, cancellationToken: cancellationToken));
            var result = await connection.ExecuteScalarAsync<int>(new CommandDefinition("""
                SELECT CASE WHEN COUNT(*) = @Version AND MIN(Version) = 1 AND MAX(Version) = @Version
                    THEN 1 ELSE 0 END FROM SchemaMigrations;
                """, new { Version = SchemaManifest.CurrentVersion }, cancellationToken: cancellationToken));
            return result == 1
                ? HealthCheckResult.Healthy("SQLite is available.")
                : HealthCheckResult.Unhealthy("SQLite returned an unexpected health result.");
        }
        catch (Exception exception)
        {
            return HealthCheckResult.Unhealthy("SQLite is unavailable.", exception);
        }
    }
}
