"""A small proxy for the course. mitmproxy loads this file as an addon.

The addon does three things:
1. It answers requests to http://proxy.robotmk.test itself.
   This host does not exist in DNS. Only a browser that uses the proxy gets a page.
2. It blocks the hosts in BLOCKED_HOSTS with status 403.
3. It writes one line for each request to proxy.log.
"""

from datetime import datetime
from pathlib import Path

from mitmproxy import http

# The proxy answers requests to this host itself.
TEST_HOST = "proxy.robotmk.test"

# The proxy blocks requests to these hosts. It sends status 403.
# Add a host to see what a strict company proxy does.
# Example: BLOCKED_HOSTS = {"shop.polymer-project.org"}
BLOCKED_HOSTS = set()

LOG_FILE = Path(__file__).parent / "proxy.log"


def request(flow: http.HTTPFlow) -> None:
    # mitmproxy already sent an answer (for example "407: wrong password"). Keep it.
    if flow.response:
        return

    host = flow.request.pretty_host
    with LOG_FILE.open("a", encoding="utf-8") as log:
        log.write(f"{datetime.now():%H:%M:%S} {flow.request.method} {flow.request.pretty_url}\n")

    if host == TEST_HOST:
        flow.response = http.Response.make(
            200,
            "<html><body><h1>Hello from your local proxy</h1></body></html>",
            {"Content-Type": "text/html"},
        )
    elif host in BLOCKED_HOSTS:
        flow.response = http.Response.make(
            403, f"Blocked by the course proxy: {host}", {"Content-Type": "text/plain"}
        )
