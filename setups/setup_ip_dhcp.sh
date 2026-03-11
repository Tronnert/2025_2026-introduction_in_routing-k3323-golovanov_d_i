#!/bin/sh

ip route del default

INTERFACE="$1"

udhcpc -i "$INTERFACE" -v -b
