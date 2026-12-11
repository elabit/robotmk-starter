# Robotmk Masterclass

## About this Repository

This repository is the hands-on environment for the [**Robotmk Masterclass** course](https://lp.robotmk.org/robotmk-masterclass-4d-en) — a four-day course on
[Robot Framework](https://robotframework.org/) and synthetic monitoring with
[Robotmk](https://www.robotmk.org) and [Checkmk](https://checkmk.com).

It starts two containers: a Checkmk site and a separate machine that the site monitors.

You work on the **monitored machine**/container, so server and target are as separate as they are
outside.

{% include 'how-to-run-lab.partial.md' %}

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
