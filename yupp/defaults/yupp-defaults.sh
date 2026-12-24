#!/system/bin/sh
# The mirror's first-boot settings. Each is set once (persist.yupp.<name>_default
# records it), so changing it afterwards sticks.
once() {
    n=$1
    shift
    [ "$(getprop persist.yupp.${n}_default)" = 1 ] && return
    "$@" && setprop persist.yupp.${n}_default 1
}
# The codec, on every boot: Radxa's audio HAL looks for the DAC switches under
# another driver's names and gives up, which leaves them off and the volumes at
# their minimum. PCM 156 is -18 dB (0.5 dB steps), the level the Armbian image
# settled on, as the amplifier is loud; the outputs' 30 is 0 dB.
tinymix -D 0 'PCM Volume' 156 156
tinymix -D 0 'Output 1 Playback Volume' 30 30
tinymix -D 0 'Output 2 Playback Volume' 30 30
tinymix -D 0 'Left Mixer Playback Switch' 1
tinymix -D 0 'Right Mixer Playback Switch' 1
# Bluetooth on: Radxa's image leaves it off, and Kiosk Satellite's Bluetooth
# proxy needs it.
once bt svc bluetooth enable
# Dark: a mirror shows black as glass; Radxa's image starts light.
once dark cmd uimode night yes
# Android 11 here keeps the choice (ui_night_mode) but boots light anyway, so
# put a dark choice back in force on every boot.
[ "$(settings get secure ui_night_mode)" = 2 ] && cmd uimode night yes
