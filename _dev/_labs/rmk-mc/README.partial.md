# Robotmk Masterclass

## About this Repository

This repository is the hands-on environment for the [**Robotmk Masterclass** course](https://lp.robotmk.org/robotmk-masterclass-4d-en) — a four-day course on
[Robot Framework](https://robotframework.org/) and synthetic monitoring with
[Robotmk](https://www.robotmk.org) and [Checkmk](https://checkmk.com).

The lab has two containers:

| Container | Function |
|---|---|
| `host` | The machine that you work on. Checkmk monitors this machine. |
| `cmk` | The Checkmk site. It does not start with the lab. You start it on day 4. |

The two containers are separate machines. A real monitoring server and a real monitored
machine are also separate.

{% include 'how-to-run-lab.partial.md' %}

## Days 1 to 3: work without Checkmk

On days 1 to 3, you do not use Checkmk. The lab does not start Checkmk.
For this reason, the lab needs less memory. A 2-core machine is sufficient.

> **Note:** Use a 2-core machine on days 1 to 3.
> With a 2-core machine, your free Codespaces hours last two times longer than with a 4-core machine.

## Start Checkmk (day 4)

Do these two procedures at the start of day 4.

> **CAUTION:** Do not delete your codespace. If you delete it, you lose all your work.
> To change the machine, use only the procedure that follows.

### Procedure 1: Change the machine type to 4 cores

Checkmk needs more memory. For this reason, you must change the machine type first.
Your files stay in the codespace.

1. Go to <https://github.com/codespaces>.
2. Find the codespace of this lab.
3. Click the three dots (**…**) on the right side of the codespace.
4. Click **Change machine type**.
5. Select **4-core**.
6. Click **Update codespace**.
7. If GitHub asks you to restart the codespace now, accept the restart.
8. Open the codespace again. Wait until the desktop shows.

### Procedure 2: Start Checkmk

1. Open a terminal. You can use the VS Code terminal or the terminal on the desktop.
2. Type this command, then push the Enter key:

   ```bash
   cmk-start
   ```

3. Wait. The first start downloads Checkmk. This can take up to 5 minutes.
4. Make sure that Checkmk opens in a new browser tab.
5. If no browser tab opens, do these steps:
   1. In VS Code, click the **PORTS** tab.
   2. Find the line **Checkmk** (port 5000).
   3. Click the globe icon in this line.

   > **Note:** Port 5000 shows in the **PORTS** tab only when Checkmk is ready.

6. Log in to Checkmk:

   | Field | Value |
   |---|---|
   | Username | `cmkadmin` |
   | Password | `cmk` |

   > **Note:** This lab hides the standard services of the monitored host, for example
   > CPU, Memory and Filesystem. After a service discovery, Checkmk shows only the services
   > that are important for this course.

### After a restart

You type `cmk-start` one time only. After a restart of the codespace, Checkmk starts
automatically. It is not necessary to type `cmk-start` again.

After a restart, Checkmk needs approximately 2 minutes until it is ready.

## Links

- [Robotmk Academy](https://academy.robotmk.org)
- [Robotmk](https://www.robotmk.org)
- [Robot Framework](https://robotframework.org/)
