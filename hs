#!/usr/bin/env bash
set -e

function _hs_init {
  if ! (type motion && type curl && type screen) &>/dev/null; then
    pax i motion curl screen psmisc -y
  fi

  sudo rm -vf /usr/local/bin/_hs_*

  sudo cp -vr "$dothome/lib/housesitter/usr/local" /usr

  if ! [[ -f '/etc/default/housesitter' ]]; then
    sudo cp -v "$dothome/lib/housesitter/etc/default/housesitter" /etc/default
  fi

  source /etc/default/housesitter
  if [[ "$USE_SYSTEMD" != true ]]; then
    (sudo systemctl stop motion && sudo systemctl disable motion && sudo systemctl mask motion) ||:
  fi
  if [[ -f '/etc/motion/motion.conf' && ! -f '/etc/motion/motion.conf.original' ]]; then
    sudo mv /etc/motion/motion.conf /etc/motion/motion.conf.original
  fi
  sudo cp -vr "$dothome/lib/housesitter/etc/motion" /etc
  sudo su -c "echo \"`camera_config`\" >> /etc/motion/motion.conf"
}

function camera_config {
  if [[ "$CAMERA" == 'rtsp://'* && "$CAMERA_USER" && "$CAMERA_PASS" ]]; then
    echo "videodevice none
netcam_url $CAMERA:554/stream2
netcam_userpass $CAMERA_USER:$CAMERA_PASS
netcam_params rtsp_transport=tcp"
  elif [[ "$CAMERA" ]]; then
    echo "video_device ${CAMERA}"
  else
    echo 'video_device /dev/video0'
  fi
}

function _hs_clear { sudo rm /dev/shm/hs/*.jpg -rv; }

function _hs_cron {
  echo -e "*/15 * * * * /usr/local/bin/_hs_beat\n`crontab -l`" \
    | sort \
    | uniq \
    | crontab -
  crontab -l
}

function _hs_ls { sudo ls -lAth /dev/shm/hs/; }

function _hs_ { _hs_stat; }

function _hs_watchdog {
  :
}

if [[ "$hsmock" == 'true' ]]; then
  function _hs_stat { echo hsmock stat called at `this_time`; sleep 3; }
  function _hs_start { echo hsmock start called at `this_time`; sleep 3; }
  function _hs_stop { echo hsmock stop called at `this_time`; sleep 3; }
  function this_time { date +"%H:%M:%S"; }
fi

_hs_$@
