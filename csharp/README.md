# HiTechCloud Data Center — .NET SDK

NuGet package: `HiTechCloud.Datacenter` (.NET 8).

```csharp
using HiTechCloud.Datacenter;

var client = new DatacenterClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_TOKEN") });
```

Build and test: `dotnet test tests/HiTechCloud.Datacenter.Tests`. See the repository [README](../README.md) for the full guide.
