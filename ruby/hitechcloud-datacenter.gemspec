# frozen_string_literal: true

require_relative "lib/hitechcloud/datacenter/version"

Gem::Specification.new do |spec|
  spec.name = "hitechcloud-datacenter"
  spec.version = HiTechCloudDatacenter::VERSION
  spec.authors = ["HiTechCloud"]
  spec.summary = "Official Ruby SDK for HiTechCloud Data Center"
  spec.description = "Ruby client for HiTechCloud Data Center with request signing, retries and typed errors."
  spec.homepage = "https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"
  spec.metadata = {
    "source_code_uri" => "https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk",
    "documentation_uri" => "https://developers.hitechcloud.vn/sdk",
    "rubygems_mfa_required" => "true"
  }
  spec.files = Dir["lib/**/*.rb", "README.md"]
  spec.require_paths = ["lib"]
end
