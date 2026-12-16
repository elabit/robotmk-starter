"""Start the course proxy, run Robot Framework, stop the proxy.

RobotCode calls this script as a wrapper (see robot.toml, profile "proxy"):

    python with_proxy.py <python of the environment> -m robotcode.cli <arguments>

This script uses only the Python standard library.
It starts mitmproxy with the Python of the environment (the first argument),
because mitmproxy is installed in the environment.
"""

import os
import socket
import subprocess
import sys
import time
from pathlib import Path

HERE = Path(__file__).parent
PORT = int(os.environ.get("RMK_PROXY_PORT", "8888"))
USER = os.environ.get("RMK_PROXY_USER", "student")
PASSWORD = os.environ.get("RMK_PROXY_PASSWORD", "robotmk")


def port_is_open(port: int) -> bool:
    with socket.socket() as s:
        s.settimeout(0.2)
        return s.connect_ex(("127.0.0.1", port)) == 0


def main() -> int:
    robot_command = sys.argv[1:]
    env_python = robot_command[0]

    if port_is_open(PORT):
        print(f"[proxy] Port {PORT} is in use. Stop the other program or set RMK_PROXY_PORT.")
        return 252

    proxy = subprocess.Popen(
        [
            env_python, "-c", "from mitmproxy.tools.main import mitmdump; mitmdump()",
            "--listen-host", "127.0.0.1",
            "--listen-port", str(PORT),
            "--proxyauth", f"{USER}:{PASSWORD}",
            # Keep the certificates of mitmproxy in this folder, not in the home folder.
            "--set", f"confdir={HERE / 'certs'}",
            "--quiet",
            "-s", str(HERE / "course_proxy.py"),
        ]
    )
    try:
        # Wait until the proxy accepts connections (max. 15 s).
        for _ in range(150):
            if port_is_open(PORT):
                break
            if proxy.poll() is not None:
                print("[proxy] mitmproxy did not start. Is mitmproxy installed in the environment?")
                return 252
            time.sleep(0.1)
        else:
            print("[proxy] mitmproxy did not open the port in 15 s.")
            return 252

        print(f"[proxy] Proxy runs on http://127.0.0.1:{PORT} (log: {HERE / 'proxy.log'})")
        return subprocess.run(robot_command).returncode
    finally:
        proxy.terminate()
        try:
            proxy.wait(timeout=5)
        except subprocess.TimeoutExpired:
            proxy.kill()
        print("[proxy] Proxy stopped.")


if __name__ == "__main__":
    sys.exit(main())
