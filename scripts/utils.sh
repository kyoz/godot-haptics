#!/bin/bash

get_android_template_file_name() {
    VERSION=$1

    if [ "${VERSION:0:1}" != "4" ]; then
        echo "godot-lib.${VERSION}.stable.release.aar"
    else
        echo "godot-lib.${VERSION}.stable.template_release.aar"
    fi
}

get_ios_template_file_name() {
    echo extracted_headers_godot_$1.zip
}

get_major_version() {
    VERSION=$1

    if [[ $VERSION =~ ^3\..* ]]; then
        echo $VERSION | sed -E 's/^([0-9]+)\..*$/\1.x/g'
    else
        echo "4.0"
    fi
}

get_example_path() {
    VERSION=$1

    if [[ $VERSION =~ ^3\..* ]]; then
        echo ./example/godot_3
    else
        echo ./example/godot_4
    fi
}

# Godot 4.2+ use Android plugin v2 (addons), older versions use v1 (.gdap)
get_android_plugin_version() {
    case "$1" in
        3.*|4.0|4.0.*|4.1|4.1.*) echo "v1" ;;
        *) echo "v2" ;;
    esac
}

# Create an "addons/<plugin>" folder inside $2, using the .aar file $1
create_android_addon() {
    local AAR_FILE=$1
    local ADDON_PATH=$2/addons/${PLUGIN_NAME}

    mkdir -p "$ADDON_PATH"
    cp android/addon/* "$ADDON_PATH/"
    cp "$AAR_FILE" "$ADDON_PATH/${PLUGIN_NAME}-release.aar"
}

# Some extracted headers miss this generated file. It's empty in the official
# Godot builds, so create an empty one to be able to compile.
ensure_ios_generated_headers() {
    local CLASS_DB=ios/godot/core/object/class_db.h
    local DISABLED_CLASSES=ios/godot/core/disabled_classes.gen.h

    if [ -f "$CLASS_DB" ] && grep -q "disabled_classes.gen.h" "$CLASS_DB" && [ ! -f "$DISABLED_CLASSES" ]; then
        echo "- Missing disabled_classes.gen.h, creating an empty one"
        echo "#pragma once" > "$DISABLED_CLASSES"
    fi
}
