<!-- First include the example/template's partial. Examples include the exmaple-intro.partial in turn. -->

# Robotmk Masterclass

## About this Repository

This repository is the hands-on environment for the [**Robotmk Masterclass** course](https://lp.robotmk.org/robotmk-masterclass-4d-en) — a four-day course on
[Robot Framework](https://robotframework.org/) and synthetic monitoring with
[Robotmk](https://www.robotmk.org) and [Checkmk](https://checkmk.com).

The lab has two containers:

| Container | Function |
|---|---|
| `host` | The machine that you work on. This host is monitored by Checkmk. |
| `cmk` | The Checkmk site. |



## How to Open the Lab

### Run in a GitHub Codespace (recommended)

Click the button below to open this lab in a fully configured VS Code environment in the browser (no local installation needed):

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/robotmk/lab-rmk-mc)

> **What is a GitHub Codespace?**  
> A Codespace is a browser-based VS Code environment hosted by GitHub.  
> The devcontainer automatically installs Checkmk, RCC, and all RF dependencies on first start.

### Run locally with Docker

Clone this repository and open it in VS Code with the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers).  
VS Code will detect `.devcontainer/devcontainer.json` and prompt you to reopen in container.


## Lab day 1-3

On days 1 to 3, you only work with the `host` container. The lab does not start Checkmk automatically.  

1. Click the button "Open in Github Codespaces" above. A new tab should open.
2. Click on **Change options**.
3. Select Machine type **4-core**.
4. Click **Create codespace**.

> **CAUTION:** Do not delete your codespace. If you delete it, you lose all your work.
> To change the machine, use only the procedure that follows.

The codespace container runs with a predefined Python/Nodes environment with all packages and libraries you need for the course.  

To open the desktop: 

1. in VS Code, click on the **PORTS** tab.
2. Find the line **Desktop (noVNC)** (port 6080).
3. Click the globe icon in this line. A new browser tab opens with the desktop.



## Lab day 4 - start Checkmk

1. Open a terminal. You can use the VS Code terminal or the terminal on the desktop.
2. Type this command, then push the Enter key:

   ```bash
   cmk-start
   ```

3. Answer the questions of `cmk-start`:

   | Question | Default value |
   |---|---|
   | Step 1 of 2: Type the Checkmk version (for example `2.4` or `2.5`) | Latest stable version |
   | Step 2 of 2: Type the release (for example `2.5.0p24`) | Latest release of this version |
   | Add the host container to the monitoring automatically? (y/n) | `n` |

   To use the default value, push the Enter key.
   If your trainer gives you a version, type this version.
   If you type `y` for the last question, `cmk-start` does all steps of
   [Add the host to the monitoring](#add-the-host-to-the-monitoring) for you.

   > **CAUTION:** You can select the version one time only. Later, `cmk-start` does not
   > ask again.

4. Wait. The first start downloads Checkmk. This can take up to 5 minutes.
5. Make sure that Checkmk opens in a new browser tab.
6. If no browser tab opens, do these steps:
   1. In VS Code, click the **PORTS** tab.
   2. Find the line **Checkmk** (port 5000).
   3. Click the globe icon in this line.

   > **Note:** Port 5000 shows in the **PORTS** tab only when Checkmk is ready.

7. Log in to Checkmk:

   | Field | Value |
   |---|---|
   | Username | `cmkadmin` |
   | Password | `cmk` |

   > **Note:** This lab hides the standard services of the monitored host, for example
   > CPU, Memory and Filesystem. After a service discovery, Checkmk shows only the services
   > that are important for this course.

### Add the host to the monitoring

Checkmk monitors the `host` container. You install the Checkmk agent on this container,
then you add the container to Checkmk as the host `host`.

> **Note:** If you typed `y` for the last question of `cmk-start`, these steps are complete.
> You can also do all steps automatically at a later time. Type `cmk-add-host`.

**Procedure 1: Install the agent**

Do these steps in a terminal of the `host` container (VS Code terminal or desktop terminal).

1. Download the agent package. Replace `2.5.0p24` with your Checkmk release:

   ```bash
   cd /tmp
   wget http://localhost:5000/cmk/check_mk/agents/check-mk-agent_2.5.0p24-1_all.deb
   ```

   > **Note:** To see all agent packages of your release, open
   > <http://localhost:5000/cmk/check_mk/agents/> in Firefox on the desktop.

2. Install the package:

   ```bash
   dpkg -i check-mk-agent_2.5.0p24-1_all.deb
   ```

**Procedure 2: Add the host in Checkmk**

1. In Checkmk, click **Setup > Hosts > Hosts**.
2. Click **Add host**.
3. In the field **Host name**, type `host`.
4. Click **Save & view folder**.
5. Activate the changes. Use [Procedure 5](#procedure-5-activate-the-changes).

> **Note:** Do not type an IP address. The lab network finds the host with the name `host`.

> **CAUTION:** Activate the changes before the service discovery. If you do not activate
> the changes, Checkmk 2.5 finds no services.

**Procedure 3: Register the agent**

The registration makes the connection between agent and Checkmk secure (TLS).

1. In the terminal, type this command:

   ```bash
   cmk-agent-ctl register --hostname host --server cmk:8000 --site cmk --user cmkadmin --trust-cert
   ```

2. When the command asks for the password, type `cmk`.

**Procedure 4: Discover the services**

1. In Checkmk, click **Setup > Hosts > Hosts**.
2. Click the host `host`.
3. Click **Save & run service discovery**.
4. Click **Accept all**.

   > **Note:** If the list shows no services, wait 1 minute. Then do step 3 again.

5. Activate the changes. Use [Procedure 5](#procedure-5-activate-the-changes).
6. Make sure that the services **Check_MK** and **Check_MK Agent** show the state OK.

<a id="procedure-5-activate-the-changes"></a>
**Procedure 5: Activate the changes**

The steps are different for each Checkmk version:

| Checkmk version | Steps |
|---|---|
| 2.3 and 2.4 | In the top-right corner, click the yellow field with the number of changes. Then click **Activate on selected sites**. |
| 2.5 | In the main menu on the left, click **Changes**. Then click **Activate pending changes**. |

### After a restart

You type `cmk-start` one time only. After a restart of the codespace, Checkmk starts
automatically. It is not necessary to type `cmk-start` again.

After a restart, Checkmk needs approximately 2 minutes until it is ready.

## Links

- [Robotmk Academy](https://academy.robotmk.org)
- [Robotmk](https://www.robotmk.org)
- [Robot Framework](https://robotframework.org/)



## Libraries and Versions used in this example

See `conda.yaml` in the lab root. It lists all packages and versions of the RCC environment.


## About

Also try the other [RF example suites](https://github.com/elabit/robotmk-starter#content), they all work in the Codespace environment.  

🪲 Found a bug or have a suggestion?  
→ [Open an issue](https://github.com/robotmk/robotmk-starter/issues) or submit a [pull request](https://github.com/robotmk/robotmk-starter/pulls) — contributions are welcome.

📖 Want to go deeper? Want ot get a certified professional?  
→ I offer [Synthetic Monitoring Trainings](https://lp.robotmk.org/robotmk-masterclass-4d-en) or book a free [call](https://meet.brevo.com/simon-meggle).

**Simon Meggle** — Founder of Robotmk, Product Manager Synthetic Monitoring at Checkmk
