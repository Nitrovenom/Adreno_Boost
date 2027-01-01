#!/system/bin/sh
sleep 120

write() {
if [[ -e $1 ]] && [[ $(cat $1) != $2 ]]
then
echo $2 > $1
fi
}

sync
echo 3 > /proc/sys/vm/drop_caches
am kill-all

write /sys/class/kgsl/kgsl-3d0/force_clk_on 1

write /sys/class/kgsl/kgsl-3d0/force_bus_on 1

write /sys/class/kgsl/kgsl-3d0/force_rail_on 1

write /sys/class/kgsl/kgsl-3d0/bus_split 0

write /sys/class/kgsl/kgsl-3d0/throttling 0

write /sys/class/kgsl/kgsl-3d0/idle_timer 0

write /sys/class/kgsl/kgsl-3d0/force_no_nap 1
