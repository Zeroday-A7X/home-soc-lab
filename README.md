# Home SOC Lab

Self-hosted security operations lab. 100% open source, 100% free, runs on a single PC.

## Architecture

| Component | Tech | Access |
|-----------|------|--------|
| SIEM | SIEMLite (Go, SQLite) | https://localhost:8443 |
| Attack Box | Kali Linux (Kasm) | https://localhost:6901 |
| Target | Ubuntu 24.04 (Docker) | 172.20.0.3 |
| AI Triage | Ollama + Qwen3 8B | localhost:11434 |
| Detection | Custom Sigma rules | ./rules/ |
| Automation | Nightly attack + AI report | ./scripts/ |

## What I Built

1. Deployed a full SIEM pipeline on a single machine (Docker)
2. Ran real attacks from a browser-tab Kali instance
3. Built an AI triage layer using a local LLM (no cloud)
4. Wrote custom Sigma detection rules mapped to MITRE ATT&CK
5. Automated nightly attack simulations with AI triage
6. Tuned detection rules to suppress known lab traffic

## Screenshots

See [docs/screenshots/](docs/screenshots/)

## Case Studies

See [docs/investigations/](docs/investigations/)

## Stack

100% open source. No cloud. No API keys. No data leaves this machine.   # home-soc-lab
Home SOC Lab — SIEMLite, Kali, Ollama AI triage
