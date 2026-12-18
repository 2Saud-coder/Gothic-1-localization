#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <replacement_L> <replacement_E>"
    exit 1
fi

replacement_L="$1"
replacement_E="$2"
new_file_name="GothicLocalized_$replacement_L.ini"
overrides=""

if [ "$replacement_E" = "utf8" ]; then
    overrides="[OVERRIDES_SP]
FONT.StaticEncoding = 65001"
    if [ "$replacement_L" = "ar" ]; then
        overrides="$overrides
FONT.Scale = 1.25"
    fi
fi

mkdir -p release/release/System
cat > "release/release/System/$new_file_name" <<EOF
[INFO]
Title=Gothic Localized ($replacement_L)
Version=1.08k_mod
Authors=Various authors
WebPage=https://weblate.cokoliv.eu/languages/$replacement_L/gothic-1/
Description=!<symlink>GothicLocalized.rtf
Icon=0

[FILES]
vdf=G1_base.mod  G1_fonts_$replacement_E.mod  G1_$replacement_L.mod
game=Content\Gothic
fightai=Content\Fight
menu=System\Menu
camera=System\Camera
music=System\Music
soundeffects=System\SFX
particleseffects=System\ParticleFX
visualeffects=System\VisualFX
outputunits=Content\Cutscene\OU

[SETTINGS]
player=PC_HERO
world=World.zen

[OPTIONS]
show_info=0
force_subtitles=0
force_parameters=

[OVERRIDES]
INTERNAL.extendedMenu=1

$overrides

[ZPARSE_EXTENDER]
LoadScript =
MergeMode = true
CompileDat = false
CompileOU = false
NativeWhile = false
MessagesLevel = 1
StringsIndexingMode = -1
TestStack = 0
EarlyParsing = true
EOF
