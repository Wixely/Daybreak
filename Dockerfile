# syntax=docker/dockerfile:1
FROM mcr.microsoft.com/dotnet/sdk:11.0.100-resolute@sha256:df45bb838cf806ad4436aac1bf2246187824dd6b87c7c6d08b35238a33a57112 AS build
ARG VERSION
WORKDIR /source

COPY Directory.Build.props global.json Daybreak.slnx ./
COPY src/Daybreak/Daybreak.csproj src/Daybreak/
COPY src/Daybreak/packages.lock.json src/Daybreak/
COPY vendor/SelfHosted.AppShell/ vendor/SelfHosted.AppShell/
COPY vendor/Nager.Date/src/Nager.Date/Nager.Date.csproj vendor/Nager.Date/src/Nager.Date/
# Re-evaluate the lock inside the pinned Linux SDK because .NET 10 otherwise
# derives the internal Blazor asset package from the host SDK patch.
RUN dotnet restore src/Daybreak/Daybreak.csproj --force-evaluate

COPY src/Daybreak/ src/Daybreak/
COPY vendor/Nager.Date/src/Nager.Date/ vendor/Nager.Date/src/Nager.Date/
RUN dotnet publish src/Daybreak/Daybreak.csproj \
    --configuration Release \
    --no-restore \
    --output /app/publish \
    /p:UseAppHost=false \
    ${VERSION:+/p:DaybreakVersion=$VERSION}

FROM mcr.microsoft.com/dotnet/aspnet:11.0.0-resolute@sha256:529e320c926237e4e65460db697c580d8f83c0c573bb340e6846a7e8d46cb8bf AS runtime
WORKDIR /app
ARG SOURCE_REVISION=not-recorded
ARG SOURCE_DIGEST=not-recorded
ENV APPLICATION_SOURCE_REVISION=$SOURCE_REVISION APPLICATION_BUILD_ID=$SOURCE_DIGEST
ENV ASPNETCORE_HTTP_PORTS=8080 \
    ASPNETCORE_ENVIRONMENT=Production \
    ConnectionStrings__Daybreak="Data Source=/data/daybreak.db" \
    Daybreak__DataProtectionKeysPath=/data/keys \
    Daybreak__EnableApi=false \
    Daybreak__EnableMcp=false \
    DAYBREAK_ADMIN_PASSWORD=admin
EXPOSE 8080
VOLUME ["/data"]
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 CMD ["dotnet", "Daybreak.dll", "--healthcheck"]

COPY --from=build /app/publish .
COPY --chmod=755 docker-entrypoint.sh /usr/local/bin/daybreak-entrypoint
RUN mkdir -p /data && chown -R $APP_UID:$APP_UID /data
ENTRYPOINT ["daybreak-entrypoint"]
CMD ["dotnet", "Daybreak.dll"]
