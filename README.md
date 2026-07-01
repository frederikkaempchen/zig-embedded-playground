arm-none-eabi-gdb ./zig-out/bin/blink

target extended-remote /dev/ttyACM0

monitor swdp_scan

attach 1

load

break main

continue
