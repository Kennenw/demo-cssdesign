FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copy project files first for better layer caching
COPY ["BDBq/BDBq/BDBq.csproj", "BDBq/BDBq/"]
COPY ["BDBq/BDBq.Client/BDBq.Client.csproj", "BDBq/BDBq.Client/"]
RUN dotnet restore "BDBq/BDBq/BDBq.csproj"

# Copy the remaining source and publish
COPY . .
RUN dotnet publish "BDBq/BDBq/BDBq.csproj" -c Release -o /app/publish /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
COPY --from=build /app/publish .

# Render uses port 8080 for web services
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080

ENTRYPOINT ["dotnet", "BDBq.dll"]
