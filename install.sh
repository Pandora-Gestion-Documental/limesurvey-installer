#!/bin/bash
# LimeSurvey CE Installer for GNU/Linux

usage="LimeSurvey CE installer for GNU/Linux

Usage: $(basename "$0") [-h]  [-v n]

Where:
	-h	Display this help text
	-v	Set the version to install (LTS, Unstable or Dev). Default (recommended): LTS."

version=LTS

while getopts ':hv:' option; do
	case "$option" in
		h)
			echo "$usage"
			exit;;
		v)
			version=$OPTARG;;
		:)
			printf "\033[1;31mmissing argument for -%s\033[0m\n" "$OPTARG" >&2
			echo "$usage" >&2
			exit 1;;
		\?)
			printf "\033[1;31millegal option: -%s\033[0m\n" "$OPTARG" >&2
			echo "$usage" >&2
			exit 1;;
	esac
done

shift $((OPTIND - 1))

case $version in
	LTS)
		printf "Installing LimeSurvey CE LTS...\n"
		chmod +x ./os/system.sh
		/bin/bash ./os/system.sh 'https://download.limesurvey.org/lts-releases/limesurvey3.25.8+210118.zip';;
	Unstable)
		printf "Installing LimeSurvey CE Unstable Release...\n"
		chmod +x ./os/system.sh
		/bin/bash ./os/system.sh 'https://download.limesurvey.org/latest-stable-release/limesurvey4.3.34+210119.zip';;
	Dev)
		printf "LimeSurvey CE Development Release...\n"
		chmod +x ./os/system.sh
		/bin/bash ./os/system.sh 'https://download.limesurvey.org/unstable-releases/limesurvey4.4.0-RC4+210120.zip';;
	*)
		echo "\033[1;31mPlease enter a valid version (LTS, Unstable or Dev).\033[0m\n";;
esac
