#!/bin/sh

# COUNT_STEP=65535/30
COUNT_STEP=2184

# BL_STEP=90/30
BL_STEP=3

STATE=1
BL_BE=$(cat /sys/class/backlight/backlight/brightness)

if [ ! -e /dev/iio\:device0 ]; then
    exit 1
fi

while [ 1 ]; do
    BL_PWR=$(cat /sys/class/backlight/backlight/bl_power)

    if [ $BL_PWR -eq 4 ]; then
        STATE=0
        sleep 3
    elif [ $STATE -eq 0 ]; then
        BL_BE=$(cat /sys/class/backlight/backlight/brightness)
        i2cset -f -y 2 0x51 0x00 0x0100 w
        sleep 0.5
        ALS_RAW=$(cat /sys/bus/iio/devices/iio\:device0/in_illuminance_raw)
        let BL_AF=10+ALS_RAW/COUNT_STEP*BL_STEP

        while [ $BL_AF != $BL_BE ]; do
            if [ $BL_AF -lt $BL_BE ]; then
                let BL_BE-=1
            else
                let BL_BE+=1
            fi
            echo $BL_BE > /sys/class/backlight/backlight/brightness
            sleep 0.05
        done
        STATE=1
    else
        i2cset -f -y 2 0x51 0x00 0x0100 w
        sleep 0.5
        ALS_RAW=$(cat /sys/bus/iio/devices/iio\:device0/in_illuminance_raw)
        let BL_AF=10+ALS_RAW/COUNT_STEP*BL_STEP

        RET=$(($BL_AF-$BL_BE))

        if [ $RET -eq 0 ] || [ $RET -eq $BL_STEP ] || [ $RET -eq "-$BL_STEP" ]; then
            continue
        else
            while [ $BL_AF != $BL_BE ]; do
                if [ $BL_AF -lt $BL_BE ]; then
                    let BL_BE-=1
                else
                    let BL_BE+=1
                fi

                echo $BL_BE > /sys/class/backlight/backlight/brightness

                sleep 0.05
            done
        fi

        sleep 3
    fi
done

exit 0
