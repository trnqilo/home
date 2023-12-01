#!/usr/bin/env bash
set -e

[[ "${C920X:-false}" == true ]] || exit 0

dev='/dev/video0'

v4l2-ctl -d "$dev" -c focus_automatic_continuous=0
v4l2-ctl -d "$dev" -c focus_absolute=25
v4l2-ctl -d "$dev" -c white_balance_automatic=0
v4l2-ctl -d "$dev" -c white_balance_temperature=3200
v4l2-ctl -d "$dev" -c auto_exposure=1
v4l2-ctl -d "$dev" -c exposure_time_absolute=250
v4l2-ctl -d "$dev" -c exposure_dynamic_framerate=0
