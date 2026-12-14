# final.mk for the lab's Checkmk site — read after all other configuration.
#
# Hides the standard services of a Linux host at discovery: filesystems, CPU,
# memory, interfaces, systemd units and so on. On the monitored host they are
# noise; the course is about the Robotmk services, and those stay visible.
#
# Taken from elabit/robotmk-bridge-plugin, .devcontainer/conf/checkmk/final.mk.txt
# (d558298). Installed by cmk-hide-standard-services, from checkmk-port.service.
# It lives in final.mk, not in the Setup rules, so the learner does not see a
# rule they did not create.

common_patterns = [
    "Filesystem",
    "Memory",
    "Process",
    "Number",
    "Systemd",
    "Temperature",
    "Site",
    "Kernel",
    "CPU",
    "Site cmk",
    "Disk IO",
    "Interface",
    "Mount",
    "OMD",
    "Process cmk",
    "TCP",
    "Uptime",
    "Postfix",
]

ignored_services = [
    {
        "id": "97f888b9-e1b8-4c94-9fa1-3be3d903dbd3",
        "value": True,
        "condition": {
            "service_description": [
                {"$regex": f"{pattern}.*"} for pattern in common_patterns
            ]
        },
        "options": {"disabled": False},
    },
] + ignored_services
