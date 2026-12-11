<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://www.robotmk.org/rmk_crop_transp_w150.png">
  <source media="(prefers-color-scheme: light)" srcset="https://www.robotmk.org/rmk_crop_transp_150.png">
  <img alt="Robotmk" src="https://www.robotmk.org/rmk_crop_transp_150.png">
</picture>

<!-- CI-BADGE-START -->
[![Run Suites](https://github.com/elabit/robotmk-starter/actions/workflows/run-suites.yml/badge.svg)](https://github.com/elabit/robotmk-starter/actions/workflows/run-suites.yml)
<!-- CI-BADGE-END -->
# robotmk-starter



## What is this?

This repository provides **working examples** to learn and test [Robot Framework](https://robotframework.org/) automation - the test scripting language used by [Robotmk](https://www.robotmk.org) for *Synthetic Monitoring* in [Checkmk](https://checkmk.com).

## Choose your path:

You want to...

- ... play around with working **Robot Framework** examples?  
  → Read the [example guide](docs/example_guide.md) - *Copy/Paste the examples or try them online.*
- ... need a skeleton to start your own **Robot Framework** suite?  
  → Check out the [templates](templates/) folder - *Copy one, fill in your test steps, run it.*
- ... 🚀 want to **start a Checkmk playground** to live test **Robotmk** for Synthetic Monitoring*?  
  → Read the [Checkmk codespace documentation](docs/CMK-Codespace.md).  




## Content

### 👀 Folder "/examples"

A great starting point to **learn** from working Robot Framework test suites. 

To try them out, just click on "*try out*" which opens the repository, where you find instructions.

<!-- EXAMPLES-TABLE-START -->

| Robot Framework Suite | Description | Repository Link |
|---|---|---|
| [api-roombooking](examples/api-roombooking) | REST API testing with the **RequestsLibrary** on a meeting room booking API: find a room, book it, reschedule and cancel it. Covers GET, HEAD, OPTIONS, POST, PUT, PATCH and DELETE, token login and error cases. A local demo API server is started in the Suite Setup. | [try out](https://github.com/robotmk/example-api-roombooking) |
| [cryptolibrary-simple](examples/cryptolibrary-simple) | A minimalistic example of how to use the **CryptoLibrary**, without bells and whistles. | [try out](https://github.com/robotmk/example-cryptolibrary-simple) |
| [rf-custom-library](examples/rf-custom-library) | This suite demonstrates the use of a **custom library**, written with a simple Python class. | [try out](https://github.com/robotmk/example-rf-custom-library) |
| [rf-python-varfiles](examples/rf-python-varfiles) | A suite to demonstrate how to load **variables** from **Python**, **JSON** and **YAML** variable files, including nested data structures. | [try out](https://github.com/robotmk/example-rf-python-varfiles) |
| [web-carinsurance](examples/web-carinsurance) | A car insurance quote workflow on a sample application using the Browser Library. Covers the complete process from vehicle and insurant data entry through product configuration, price selection, and quote submission via email. | [try out](https://github.com/robotmk/example-web-carinsurance) |
| [web-cryptolibrary](examples/web-cryptolibrary) | A example of how to use the **CryptoLibrary** in a web test (**BrowserLibrary**). | [try out](https://github.com/robotmk/example-web-cryptolibrary) |
| [web-recorder](examples/web-recorder) | This is an exmaple of keywords that have been recorded using the Keyword Recorder of the Browser Library (new in 21.0.0). | [try out](https://github.com/robotmk/example-web-recorder) |
| [web-roboland](examples/web-roboland) | Roboland — your first synthetic check. One question, asked the way a guest would ask it: can somebody still buy a burger? Before you run this, set the environment variable ROBOLAND_KEY to your own workspace key. You get one at https://demo.robotmk.org — it is free and lasts 30 days. | [try out](https://github.com/robotmk/example-web-roboland) |
| [web-todomvc](examples/web-todomvc) | A simple web test on the famous todoMVC web application, with a special emphasis on the assertion after actions. | [try out](https://github.com/robotmk/example-web-todomvc) |

<!-- EXAMPLES-TABLE-END -->

---

### 🗍 Folder "/templates"

These templates provide useful **skeletons** when you want to start your own Robot Framework suite.  

Each template focuses on a specific use case or integration, providing a ready-to-use structure and example test cases.

<!-- TEMPLATES-TABLE-START -->

| Robot Framework Suite | Description |
|---|---|
| [rf-skeleton](templates/rf-skeleton) | A minimal Robot Framework skeleton |
| [web-browserlibrary](templates/web-browserlibrary) | A minimal skeleton to start with BrowserLibrary and Resource files. |

<!-- TEMPLATES-TABLE-END -->

---

### ⚗️ Folder "/labs"

Structured labs to learn and test Robotmk in self-contained scenarios.

To try them out, just click on "*try out*" which opens the repository, where you find instructions.

<!-- LABS-TABLE-START -->

| Robot Framework Suite | Description | Repository Link |
|---|---|---|
| [cmk12-2026](labs/cmk12-2026) | — | [try out](https://github.com/robotmk/lab-cmk12-2026) |
| [rf-mcp](labs/rf-mcp) | — | [try out](https://github.com/robotmk/lab-rf-mcp) |
| [rmk-mc](labs/rmk-mc) | — | [try out](https://github.com/robotmk/lab-rmk-mc) |
| [rmk-quickstart](labs/rmk-quickstart) | — | [try out](https://github.com/robotmk/lab-rmk-quickstart) |
| [robotmk-bridge](labs/robotmk-bridge) | — | [try out](https://github.com/robotmk/lab-robotmk-bridge) |
| [slac2026](labs/slac2026) | — | [try out](https://github.com/robotmk/lab-slac2026) |

<!-- LABS-TABLE-END -->

---

### 🐧 Folder "/os"

Proof that each target OS can be provisioned from a stock install (via Ansible, in a devcontainer) and actually run a Robot Framework web test end-to-end — not just "packages installed", but "the browser test passes".

<!-- OS-TABLE-START -->

| OS | Base Image | Repository Link |
|---|---|---|
| [centos](os/centos) | `quay.io/centos/centos:stream9` | [try out](https://github.com/robotmk/os-centos) |
| [debian](os/debian) | `debian:13` | [try out](https://github.com/robotmk/os-debian) |
| [rhel](os/rhel) | `rockylinux/rockylinux:10` | [try out](https://github.com/robotmk/os-rhel) |
| [sles](os/sles) | `registry.suse.com/suse/sle15:15.7` | [try out](https://github.com/robotmk/os-sles) |
| [ubuntu](os/ubuntu) | `ubuntu:24.04` | [try out](https://github.com/robotmk/os-ubuntu) |

<!-- OS-TABLE-END -->

---

## For maintainers

Examples and templates are generated from Copier sources in `_dev/`.
Version pins live in a single file with packages and versions — edit, `task generate`, done.

→ [Dev documentation](_dev/README.md)


## About

Found a bug or have a suggestion?  
→ [Open an issue](https://github.com/robotmk/robotmk-starter/issues) or submit a [pull request](https://github.com/robotmk/robotmk-starter/pulls) — contributions are welcome.

Want to go deeper? Want ot get a certified professional?  
→ I offer [Synthetic Monitoring Trainings](https://lp.robotmk.org/robotmk-masterclass-4d-en) or book a free [call](https://meet.brevo.com/simon-meggle).

**Simon Meggle** — Founder of Robotmk, Product Manager Synthetic Monitoring at Checkmk
