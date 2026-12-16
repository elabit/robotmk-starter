*** Settings ***
# Import the Browser library.
# If a keyword fails, the library embeds a screenshot in the log.
Library    Browser
...    enable_playwright_debug=disabled
...    auto_delete_passed_tracing=True
...    run_on_failure=Take Screenshot \ EMBED \ fileType=jpeg \ quality=80
