#!/bin/bash
set -e

source ./build.env
source ./scripts/utils.sh

CACHE_DIR=${ANDROID_CACHE_DIR}
BUILD_VERSION=$([ ! -z "$1" ] && echo $1 || echo ${DEFAULT_ANDROID_TEMPLATE})
AAR_OUTPUT_PATH=android/app/build/outputs/aar
ANDROID_PLUGIN_VERSION=$(get_android_plugin_version $BUILD_VERSION)

echo ">> Install Android template..."
./scripts/android/install.sh $BUILD_VERSION

echo ">> Cleaning..."
rm -rf $AAR_OUTPUT_PATH/*

echo ">> Preparing build template..."
# Remove other templates
find "android/app/libs" -name "*.aar" -type f -delete
# Copy matching godot aar template
AAR_FILE=$(get_android_template_file_name $BUILD_VERSION)
cp ${CACHE_DIR}/${AAR_FILE} android/app/libs/${AAR_FILE}

echo ">> Building lib (Android plugin ${ANDROID_PLUGIN_VERSION})..."
cd android
./gradlew assembleRelease -PgodotPluginVersion=$ANDROID_PLUGIN_VERSION
cd ..

# Copy to example if possible (for faster development)
EXAMPLE_PATH=$(get_example_path $BUILD_VERSION)

if [ "$ANDROID_PLUGIN_VERSION" == "v2" ]
then
    echo ">> Copy plugin to example"

    create_android_addon $AAR_OUTPUT_PATH/app-release.aar $EXAMPLE_PATH
elif [ -d $EXAMPLE_PATH/android/plugins ]
then
    echo ">> Copy plugin to example"

    cp $AAR_OUTPUT_PATH/app-release.aar $EXAMPLE_PATH/android/plugins/${PLUGIN_NAME}-release.aar
    cp android/${GDAP_FILE} $EXAMPLE_PATH/android/plugins/
fi
