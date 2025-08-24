#!/usr/bin/env bash
java=${1}
jar_path=${2}

options=${3}

puml_src_path=${4}
output_dir_path=${5}
output_path=${6}
save_path=${7}
image_type=${8}
include_path=${9}

$java -Dapple.awt.UIElement=true -Djava.awt.headless=true -Dplantuml.include.path="$include_path" -jar "$jar_path" $options "$puml_src_path" -t$image_type -o "$output_dir_path"
cp "$output_path" "$save_path"
