#!/bin/bash -e

trap 'echo -e "\nbuild.sh interrupted"; exit 1' SIGINT

echo Building the Android
pushd aosptree
. build/envsetup.sh
lunch tesla_android_rpi4-userdebug
# MITSU_BUILD_JOBS_12_BEGIN
make -j"${BUILD_JOBS:-12}" images -k || make -j"${BUILD_JOBS:-12}" images
make -j"${BUILD_JOBS:-12}" sdcard
make -j"${BUILD_JOBS:-12}" otapackage
# MITSU_BUILD_JOBS_12_END
popd

