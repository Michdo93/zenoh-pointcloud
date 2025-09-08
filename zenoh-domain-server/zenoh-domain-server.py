#! /usr/bin/env python3
"""
This script is used to automatically update the following domain:
    zenoh-server.theconstruct.ai

Just call this script and it will retrieve the current IP and call the API
that actually sets that domain

🚨️🚨️🚨️
    1. Please don't share this file, because anybody calling the endpoint that
        we use here '/d1d68416fd36-zenoh-domain/' could easily change the
        value of zenoh-server.theconstruct.ai

    2. Be aware that zenoh-server.theconstruct.ai is actually pointing to the
        office where we have many open ports.
        Anybody could easily find our open ports using nmap and exploit them.
        We definitely don't want that, and that is why I chose zenoh-server
        instead of the obvious office.theconstruct.ai domain.
        We are open to suggestions no how to improve this.
"""
import sys
from datetime import datetime

import requests


def custom_print(*args, **kwargs):
    time_str = datetime.now().time().strftime('[%H:%M:%S]')
    print(f'{time_str}', *args, **kwargs)


def call_api_to_update_ip():
    url = 'https://app.theconstruct.ai/d1d68416fd36-zenoh-domain/'

    # -------------------
    # Retrieve current IP
    # -------------------
    ip_address = requests.get('https://api.ipify.org').text

    payload = {'ip_address': ip_address}

    # -------------------------------
    # Asking the API to update the IP
    # -------------------------------
    custom_print(f'Sending {ip_address} to {url} ...')
    response = requests.post(url, payload, timeout=10)

    custom_print('Response: ', response.content)

    return response.status_code


if __name__ == '__main__':
    status_code = call_api_to_update_ip()
    custom_print('Final status code:', status_code)

    if status_code == 201:
        sys.exit(0)

    sys.exit(status_code)

