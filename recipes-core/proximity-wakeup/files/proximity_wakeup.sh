#!/bin/sh

PROXIMITY=$(find /sys/bus/iio/devices/iio\:device0)

if [ -z $PROXIMITY ]; then
    exit 0
fi

while [ 1 ]; do
    BL_PWR=$(cat /sys/class/backlight/backlight/bl_power)
    LVDS_EN=$(cat /sys/class/drm/card*-LVDS-*/enabled)
    PS_EN=$(cat /sys/bus/iio/devices/iio\:device0/events/in_proximity_thresh_rising_en)
    
    if [ $BL_PWR -eq 4 ] && [ "$LVDS_EN" == "disabled" ] && [ $PS_EN -eq 1 ]; then
        SENSOR_IRQ_BE=$(cat /proc/interrupts | grep -i vcnl4000 | awk '{print $2}')

        while [ 1 ]; do
            SENSOR_IRQ_AF=$(cat /proc/interrupts | grep -i vcnl4000 | awk '{print $2}')

            if [ $SENSOR_IRQ_AF -gt $SENSOR_IRQ_BE ]; then
               /usr/bin/simulate_key
               break
            fi
        
            sleep 1
        done
    fi

    sleep 1
done
