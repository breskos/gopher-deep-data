#!/bin/sh
# Downloads the files that this repository is not allowed to contain, checks
# them and puts them where gopher-deep expects them.
#
#   ./fetch.sh photos     images/few-photos: 47 MB of photos, 47 MB of weights
#   ./fetch.sh activity   sensors/activity: 61 MB
#   ./fetch.sh cifar10    images/cifar10: 162 MB
#
# Read the README of the folder first: it names the source and the license.
set -eu
cd "$(dirname "$0")"

checksum() {
	if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d' ' -f1
}

# verify file checksum
verify() {
	if [ "$(checksum "$1")" != "$2" ]; then
		echo "$1: wrong checksum, the source has changed or the download is damaged" >&2
		exit 1
	fi
}

# get url file: an earlier download is used again
get() {
	[ -f "$2" ] && return
	echo "loading $1"
	curl -fL --proto '=https' -o "$2.part.tmp" "$1"
	mv "$2.part.tmp" "$2"
}

photos() {
	cd images/few-photos
	get https://download.pytorch.org/tutorial/hymenoptera_data.zip photos.tmp.zip
	verify photos.tmp.zip fbc41b31d544714d18dd1230b1e2b455e1557766e13e67f9f5a7a23af7c02209
	get https://huggingface.co/timm/resnet18.tv_in1k/resolve/main/model.safetensors model.tmp
	verify model.tmp 694f673df6520a3158624e8a89af086f59923ee4cd7436fe5bc3bc71d295ad81
	unzip -qo photos.tmp.zip 'hymenoptera_data/*' -d unpacked.tmp
	rm -f unpacked.tmp/hymenoptera_data/train/ants/imageNotFound.gif # not a photo
	rm -rf train val
	mv unpacked.tmp/hymenoptera_data/train unpacked.tmp/hymenoptera_data/val .
	mv model.tmp model.safetensors
	rm -rf unpacked.tmp photos.tmp.zip
}

activity() {
	cd sensors/activity
	get 'https://archive.ics.uci.edu/static/public/240/human+activity+recognition+using+smartphones.zip' activity.tmp.zip
	unzip -qo activity.tmp.zip 'UCI HAR Dataset.zip' -d unpacked.tmp
	verify 'unpacked.tmp/UCI HAR Dataset.zip' 2045e435c955214b38145fb5fa00776c72814f01b203fec405152dac7d5bfeb0
	unzip -qo 'unpacked.tmp/UCI HAR Dataset.zip' 'UCI HAR Dataset/*' -d .
	rm -rf unpacked.tmp activity.tmp.zip
}

cifar10() {
	cd images/cifar10
	get https://www.cs.toronto.edu/~kriz/cifar-10-binary.tar.gz cifar10.tmp.tar.gz
	verify cifar10.tmp.tar.gz c4a38c50a1bc5f3a1c5537f2155ab9d68f9f25eb1ed8d9ddda3db29a59bca1dd
	tar -xzf cifar10.tmp.tar.gz --strip-components 1
	rm -f readme.html cifar10.tmp.tar.gz
}

case "${1:-}" in
photos | activity | cifar10) "$1" ;;
*)
	echo "usage: ./fetch.sh photos | activity | cifar10" >&2
	exit 2
	;;
esac
echo "done"
