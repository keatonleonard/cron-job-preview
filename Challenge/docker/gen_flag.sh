#!/bin/bash
set -e

p1="Q1lCRVIyNjZ7Q3Iw"
p2="bl9KMGI1X1IwY2sh"
p3="fQ=="

printf '%s' "${p1}${p2}${p3}" | base64 -d > /root/flag.txt
printf '\n' >> /root/flag.txt

chown root:root /root/flag.txt
chmod 600 /root/flag.txt
