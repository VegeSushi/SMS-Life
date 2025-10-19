#!/bin/bash

set -e

cvbasic --sms main.bas main.asm
gasm80 main.asm -o cgol.sms -sms
