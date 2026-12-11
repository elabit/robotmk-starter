<!-- First include the example/template's partial. Examples include the exmaple-intro.partial in turn. -->

# Robotmk Masterclass

## About this Repository

This repository is the hands-on environment for the [**Robotmk Masterclass** course](https://lp.robotmk.org/robotmk-masterclass-4d-en) — a four-day course on
[Robot Framework](https://robotframework.org/) and synthetic monitoring with
[Robotmk](https://www.robotmk.org) and [Checkmk](https://checkmk.com).

It starts two containers: a Checkmk site and a separate machine that the site monitors.

You work on the **monitored machine**/container, so server and target are as separate as they are
outside.


## How to Open the Lab

### Run in a GitHub Codespace (recommended)

Click the button below to open this lab in a fully configured VS Code environment in the browser — Checkmk, Robot Framework, Firefox, and a VNC desktop included, no local installation needed:

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/robotmk/lab-rmk-mc)

> **What is a GitHub Codespace?**  
> A Codespace is a browser-based VS Code environment hosted by GitHub.  
> The devcontainer automatically installs Checkmk, RCC, and all RF dependencies on first start.

### Run locally with Docker

Clone this repository and open it in VS Code with the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers).  
VS Code will detect `.devcontainer/devcontainer.json` and prompt you to reopen in container.


## Reaching Checkmk

The desktop opens right away; Checkmk needs another one to two minutes to start.
When it is ready, it opens in a new browser tab by itself. If your browser blocks
that tab, open the **PORTS** tab in VS Code and click the globe icon next to
**Checkmk** (port 5000). Until Checkmk is ready, port 5000 is not listed there.

Log in as `cmkadmin` with the password `cmk`.

## Links

- [Robotmk Academy](https://academy.robotmk.org)
- [Robotmk](https://www.robotmk.org)
- [Robot Framework](https://robotframework.org/)



## Libraries and Versions used in this example

| Library | Version |
|---|---|
| Python | `3.12` |
| Robot Framework | `7.5` |


## About

Also try the other [RF example suites](https://github.com/elabit/robotmk-starter#content), they all work in the Codespace environment.  

🪲 Found a bug or have a suggestion?  
→ [Open an issue](https://github.com/robotmk/robotmk-starter/issues) or submit a [pull request](https://github.com/robotmk/robotmk-starter/pulls) — contributions are welcome.

📖 Want to go deeper? Want ot get a certified professional?  
→ I offer [Synthetic Monitoring Trainings](https://lp.robotmk.org/robotmk-masterclass-4d-en) or book a free [call](https://meet.brevo.com/simon-meggle).

**Simon Meggle** — Founder of Robotmk, Product Manager Synthetic Monitoring at Checkmk
