# frozen_string_literal: true

# Credentials come from HITECHCLOUD_TOKEN.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/datacenter"

client = HiTechCloudDatacenter::Client.new
begin
  puts client.services.service.inspect
rescue HiTechCloudDatacenter::Error => e
  warn "#{e.class}: #{e.message}"
end
