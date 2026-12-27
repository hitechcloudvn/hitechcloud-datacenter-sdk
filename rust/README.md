# hitechcloud-datacenter (Rust)

Official Rust SDK for HiTechCloud Data Center. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-datacenter = { git = "https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_datacenter::{Client, Options};

# async fn run() -> Result<(), hitechcloud_datacenter::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
