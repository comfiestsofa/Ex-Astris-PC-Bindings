#!/usr/bin/env bash

# Convert script directory to Windows forward slash path
repo_dir="$(cygpath -m "$PWD")"

# Export for envsubst
export repo_dir

# Load templates and expand variables
gamepadConfig=$(envsubst < "data/MuMuPlayer/gamepadConfig.template.json")
keymapConfig=$(envsubst < "data/MuMuPlayer/keymapConfig.template.json")

# com.gryphline.exastris.gp is Global, com.hypergryph.exastris is China
for exaType in "com.gryphline.exastris.gp" "com.hypergryph.exastris"; do
	# "YXEXA-12.0" is the enhanced Ex Astris MuMuPlayer (EXA-MuMuPlayer)
	for mumuType in "YXEXA-12.0" "MuMuPlayerGlobal" "MuMuPlayerGlobal-12.0" "MuMuPlayer" "MuMuPlayer-12.0"; do
		echo "Writing configuration for $exaType to MuMuPlayer: $mumuType"

		mkdir -p "$APPDATA/Netease/$mumuType/data/gamepadConfig"
		mkdir -p "$APPDATA/Netease/$mumuType/data/keymapConfig"

		echo "$gamepadConfig" > "$APPDATA/Netease/$mumuType/data/gamepadConfig/$exaType.json"
		echo "$keymapConfig" > "$APPDATA/Netease/$mumuType/data/keymapConfig/$exaType.json"

		# echo "Removing unused profiles..."
		# rm -fv "$APPDATA/Netease/$mumuType/data/keymapConfig/$exaType-"*".json"
	done
done

read -n 1 -s -r -p "Press any key to continue..."
echo
exit
