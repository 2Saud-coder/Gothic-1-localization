#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <replacement_L> <replacement_E>"
    exit 1
fi

new_file_base="GothicLocalized"
replacement_L="$1"
replacement_E="$2"
new_file_name="${new_file_base}_${replacement_L}.ini"

if [ "${replacement_E}" == "utf8" ]; then
    if [ "${replacement_L}" == "ar" ]; then
        O=

cat <<EOF | sed "s/\$L/${replacement_L}/g; s/\$E/${replacement_E}/g" > release/release/System/"$new_file_name"
[INFO]
Title=Gothic Localized (\$L)
Version=1.08k_mod
Authors=Various authors
WebPage=https://weblate.cokoliv.eu/languages/\$L/gothic-1/
Description=!<symlink>GothicLocalized.rtf
Icon=0

[FILES]
vdf=G1_base.mod  G1_fonts_\$E.mod  G1_\$L.mod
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

$O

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
[OVERRIDES_SP]\nFONT.StaticEncoding = 65001\nFONT.Scale = 1.25'
    else
        O=

cat <<EOF | sed "s/\$L/${replacement_L}/g; s/\$E/${replacement_E}/g" > release/release/System/"$new_file_name"
[INFO]
Title=Gothic Localized (\$L)
Version=1.08k_mod
Authors=Various authors
WebPage=https://weblate.cokoliv.eu/languages/\$L/gothic-1/
Description=!<symlink>GothicLocalized.rtf
Icon=0

[FILES]
vdf=G1_base.mod  G1_fonts_\$E.mod  G1_\$L.mod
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

$O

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
[OVERRIDES_SP]\nFONT.StaticEncoding = 65001'
    fi
else
    O=""
fi

cat <<EOF | sed "s/\$L/${replacement_L}/g; s/\$E/${replacement_E}/g" > release/release/System/"$new_file_name"
[INFO]
Title=Gothic Localized (\$L)
Version=1.08k_mod
Authors=Various authors
WebPage=https://weblate.cokoliv.eu/languages/\$L/gothic-1/
Description=!<symlink>GothicLocalized.rtf
Icon=0

[FILES]
vdf=G1_base.mod  G1_fonts_\$E.mod  G1_\$L.mod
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

$O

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
