#!/bin/bash
# Builds the Wi-Fi calling engine for the Android plugin from source. Gradle
# runs it; by hand:
#   scripts/build_android_vowifi.sh OUTPUT_DIR [arm64,arm,amd64]
# Needs Go, a JDK, the Android SDK (ANDROID_HOME) and NDK (ANDROID_NDK_HOME).
set -euo pipefail
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUTPUT="${1:?Usage: scripts/build_android_vowifi.sh OUTPUT_DIR [arm64,arm,amd64]}"
ARCHES="${2:-arm64,arm,amd64}"
MIN_SDK=24
mkdir -p "$OUTPUT"
OUTPUT="$(cd "$OUTPUT" && pwd)"
: "${ANDROID_HOME:?Set ANDROID_HOME to the Android SDK}"
: "${ANDROID_NDK_HOME:?Set ANDROID_NDK_HOME to the Android NDK}"
if [ ! -d "$ANDROID_NDK_HOME" ]; then
  "$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" "ndk;$(basename "$ANDROID_NDK_HOME")"
fi
if ! command -v go >/dev/null; then
  echo 'Go is needed to build Wi-Fi calling for Android: https://go.dev/dl/' >&2
  exit 1
fi
# gomobile takes javac from PATH.
if [ -n "${JAVA_HOME:-}" ]; then export PATH="$JAVA_HOME/bin:$PATH"; fi
export GOFLAGS=-trimpath

CORE="$PROJECT_DIR/mobilecore"
CODEC="$CORE/third_party/opencore-amr"
GSM="$CODEC/opencore/codecs_v2/audio/gsm_amr"
NB="$GSM/amr_nb"
LLVM=("$ANDROID_NDK_HOME"/toolchains/llvm/prebuilt/*/bin)

# The source list comes from the codec's own Makefile.am. Only narrowband is
# used by the current IMS media negotiation.
SOURCES=()
while IFS= read -r file; do SOURCES+=("$file"); done < <(
  sed -e '/^#/d' "$CODEC/amrnb/Makefile.am" | grep -oE '[^[:space:]]+\.cpp' |
    sed -e "s|\$(DEC_SRC_DIR)|$NB/dec/src|" -e "s|\$(ENC_SRC_DIR)|$NB/enc/src|" \
        -e "s|\$(COMMON_SRC_DIR)|$NB/common/src|" -e "s|^wrapper.cpp|$CODEC/amrnb/wrapper.cpp|"
)
TARGETS=()
for arch in ${ARCHES//,/ }; do
  case "$arch" in
    arm64) triple=aarch64-linux-android ;;
    arm) triple=armv7a-linux-androideabi ;;
    amd64) triple=x86_64-linux-android ;;
    *) echo "Unsupported Android architecture: $arch" >&2; exit 2 ;;
  esac
  TARGETS+=("android/$arch")
  objects="$CORE/build/opencore-android-$arch"
  prebuilt="$CODEC/prebuilt/android-$arch"
  rm -rf "$objects" "$prebuilt"
  mkdir -p "$objects" "$prebuilt/lib" "$prebuilt/include/opencore-amrnb"
  (
    cd "$objects"
    printf '%s\n' "${SOURCES[@]}" | xargs -P 4 -n 16 "${LLVM[0]}/$triple$MIN_SDK-clang++" \
      -c -O2 -fPIC -std=gnu++11 -Wno-register -fno-exceptions -fno-rtti \
      "-ffile-prefix-map=$PROJECT_DIR=." \
      -I"$CODEC/oscl" -I"$NB/dec/src" -I"$NB/common/include" \
      -I"$NB/dec/include" -I"$GSM/common/dec/include" -I"$NB/enc/src"
    "${LLVM[0]}/llvm-ar" rcsD "$prebuilt/lib/libopencore-amrnb.a" ./*.o
  )
  cp "$CODEC/amrnb/interf_dec.h" "$CODEC/amrnb/interf_enc.h" "$prebuilt/include/opencore-amrnb/"
done

TOOLS="$CORE/build/bin"
VERSION="$(cd "$CORE" && go list -m -f '{{.Version}}' golang.org/x/mobile)"
mkdir -p "$TOOLS"
GOBIN="$TOOLS" go install "golang.org/x/mobile/cmd/gomobile@$VERSION" "golang.org/x/mobile/cmd/gobind@$VERSION"
export PATH="$TOOLS:$PATH"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
(
  cd "$CORE"
  gomobile bind -target="$(IFS=,; echo "${TARGETS[*]}")" -androidapi "$MIN_SDK" \
    -ldflags='-s -w -buildid=' -o "$WORK/mobilecore.aar" .
)
# A library module cannot embed an AAR, so hand Gradle its parts.
rm -rf "$OUTPUT/jni" "$OUTPUT/mobilecore.jar"
(cd "$WORK" && jar xf mobilecore.aar)
mv "$WORK/classes.jar" "$OUTPUT/mobilecore.jar"
mv "$WORK/jni" "$OUTPUT/jni"
