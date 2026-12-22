#!/usr/bin/env bash
set -e

source ./build.env
source ./scripts/utils.sh

CACHE_DIR=${ANDROID_CACHE_DIR}
BUILD_VERSIONS=($([ ! -z "$1" ] && echo $1 || echo ${ANDROID_TEMPLATES[@]}))
AAR_OUTPUT_PATH=android/app/build/outputs/aar
RELEASE_FOLDER=.release/android
ADDON_BUILD_PATH=android/app/build/addon

echo ">> Init release folder..."
mkdir -p $RELEASE_FOLDER

# Build template for all versions (or provided version)
for version in "${BUILD_VERSIONS[@]}"; do
    ANDROID_PLUGIN_VERSION=$(get_android_plugin_version $version)
    echo ">> Building android template version: $version (Android plugin ${ANDROID_PLUGIN_VERSION})"

    echo "- Cleaning..."
    rm -rf $AAR_OUTPUT_PATH/*

    echo "- Install Android template..."
    ./scripts/android/install.sh $version

    echo "- Preparing build template..."
    # Remove other templates
    find "android/app/libs" -name "*.aar" -type f -delete
    # Copy matching godot aar template
    AAR_FILE=$(get_android_template_file_name $version)
    cp ${CACHE_DIR}/${AAR_FILE} android/app/libs/${AAR_FILE}

    echo "- Building lib..."
    cd android
    ./gradlew assembleRelease -PgodotPluginVersion=$ANDROID_PLUGIN_VERSION
    cd ..

    echo ">> Release to zip file..."
    ZIP_FILE=$(pwd)/$RELEASE_FOLDER/android-template-${version}.zip
    rm -f "$ZIP_FILE"

    if [ "$ANDROID_PLUGIN_VERSION" == "v2" ]; then
        rm -rf $ADDON_BUILD_PATH
        create_android_addon $AAR_OUTPUT_PATH/app-release.aar $ADDON_BUILD_PATH
        (cd $ADDON_BUILD_PATH && zip -r "$ZIP_FILE" addons)
    else
        mv $AAR_OUTPUT_PATH/app-release.aar $AAR_OUTPUT_PATH/${PLUGIN_NAME}-release.aar
        zip -j "$ZIP_FILE" \
            $AAR_OUTPUT_PATH/${PLUGIN_NAME}-release.aar \
            android/${GDAP_FILE}
    fi
done
