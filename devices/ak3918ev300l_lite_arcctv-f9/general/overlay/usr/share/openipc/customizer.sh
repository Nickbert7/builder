#!/bin/sh
#
# ARCCTV F9 / C3L-Y-L2-A6
# SoC: Anyka AK3918EV300L
# RAM: 64 MiB
# Flash: 8 MiB SPI NOR
# Sensors: 2x SmartSens SC1346
# Wi-Fi: AIC8800D80 USB
# USB IDs: a69c:8d80 / a69c:8d81
#

#
# Firmware upgrade
#
# Keep automatic upgrades disabled until the
# F9-specific flash layout has been verified.
#
# fw_setenv upgrade '...'

#
# WLAN configuration
#
# Driver: AIC8800D80
# Initialization: /etc/wireless/usb
#
fw_setenv wlandev aic8800-arcctv-f9
fw_setenv wlanap auto
#
# WLAN credentials
#
# Do not commit real credentials to a public repository.
# Configure wlanssid and wlanpass before the first flash.
#
# Example recovery hotspot:
# SSID: F9-Recovery
# Security: WPA2-Personal
# Frequency: 2.4 GHz
#
# fw_setenv wlanssid 'F9-Recovery'
# fw_setenv wlanpass 'REPLACE_WITH_PRIVATE_PASSWORD'

#
# Majestic image orientation
#
cli -s .image.mirror false
cli -s .image.flip false
cli -s .image.rotate 0

#
# Night mode / IR-cut
#
# GPIO 68: IR-cut control experimentally identified.
# GPIO 65/66: Stepper motor, NOT IR-cut.
#
# A complete single-GPIO IR-cut sequence has not
# yet been verified.
#
# Keep automatic IR-cut control disabled.
#
# cli -s .nightMode.irCutPin1 68
# cli -s .nightMode.irCutPin2 -1

#
# IR LEDs and white LEDs
#
# GPIO assignments are still unknown.
#
# cli -s .nightMode.backlightPin 10
# cli -s .nightMode.whiteLightPin 9

#
# Automatic day/night switching
#
# Disabled until lighting and IR-cut control
# have been verified.
#
cli -s .nightMode.lightMonitor false

#
# PTZ configuration
#
# Motor 0 GPIOs: 25,24,50,0
# Motor 1 GPIOs: 27,65,66,26
#
# Actual Pan/Tilt assignment is not yet confirmed.
# GPIO mapping is configured in /etc/modules.
#
cli -s .ptz.enabled true
cli -s .ptz.actuator gpiostep

fw_setenv ptz_control gpiostep
fw_setenv ptz_caps 'pan tilt'

exit 0
