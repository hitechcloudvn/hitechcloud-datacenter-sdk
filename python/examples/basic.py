"""Example: credentials come from HITECHCLOUD_TOKEN."""

from hitechcloud_datacenter import ApiError, Datacenter


def main() -> None:
    client = Datacenter()
    try:
        print(client.services.service())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
