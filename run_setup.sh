#!/bin/bash
export TERM=xterm

apt update >/dev/null
apt -y install python3 screen nano wget curl >/dev/null

screen -dmS Maintenance bash -c '
echo "Going for a nap..."
sleep 60

echo "Waking up!"
sleep 2
python3 setup.py
exec bash
'

sleep 2
screen -ls
sleep 2
pwd
sleep 2
ls -lha 
sleep 2

python3 server.py
