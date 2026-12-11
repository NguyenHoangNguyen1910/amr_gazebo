#!/bin/bash

while true
do
    sleep 10
    cd /home/reeman/frp && ./frpc -c ./frpc.ini
done
