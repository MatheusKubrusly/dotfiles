#!/bin/bash

# Toggle the Voxtype dictation service (push-to-talk stays on SUPER+D)
if systemctl --user is-active --quiet voxtype
then
    systemctl --user stop voxtype
    notify-send "Ditado" "Voxtype: DESLIGADO" -i audio-input-microphone
else
    systemctl --user start voxtype
    notify-send "Ditado" "Voxtype: LIGADO (segure SUPER+D para falar)" -i audio-input-microphone
fi
