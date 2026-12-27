# hitechcloud-datacenter (Ruby)

Official Ruby SDK for HiTechCloud Data Center. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-datacenter", git: "https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/datacenter"

client = HiTechCloudDatacenter::Client.new # reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
```

Errors inherit from `HiTechCloudDatacenter::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
