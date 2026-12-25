#!/usr/bin/env python3

import sys
import urllib.request
import urllib.error

def check_application(url):

    try:
        request = urllib.request.Request(
            url,
            method="GET",
            headers={"User-Agent": "Accuknox-Health-Checker"}
        )

        with urllib.request.urlopen(request, timeout=5) as response:

            status = response.status

            if 200 <= status < 400:
                print(f"UP: Application is running. HTTP Status: {status}")
            else:
                print(f"DOWN: HTTP Status: {status}")

    except (urllib.error.URLError, TimeoutError, ValueError) as error:
        print(f"DOWN: Application unavailable. Reason: {error}")


if __name__ == "__main__":

    if len(sys.argv) != 2:
        print("Usage: python3 application_health.py <URL>")
        sys.exit(1)

    check_application(sys.argv[1])
