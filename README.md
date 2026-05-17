# hetzner_ddns

Docker-only fork of [filiparag/hetzner_ddns](https://github.com/filiparag/hetzner_ddns) — daemon that keeps Hetzner DNS records pointed at your machine's current public IP.

## Usage

```yaml
services:
  hetzner-ddns:
    image: <your-dockerhub-user>/hetzner_ddns:1.0.1
    restart: unless-stopped
    volumes:
      - ./hetzner_ddns.json:/etc/hetzner_ddns.json:ro
```

See `hetzner_ddns.json` for the config format. Prefer `"api_key_file": "/path"` over inline `"api_key"` to keep secrets out of version control.

## Credit

Original script © Filip Parag, BSD 2-clause — see [LICENSE](LICENSE) and [upstream repo](https://github.com/filiparag/hetzner_ddns).

Not affiliated with Hetzner Online GmbH. "Hetzner" appears here descriptively, to identify the DNS service this tool integrates with.