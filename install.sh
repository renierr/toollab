#!/usr/bin/env bash
set -euo pipefail

APP_NAME="ToolLab-linux"
EXE_NAME="tool_lab"
SRC="dist/$APP_NAME"
DEST="$HOME/.local/share/$APP_NAME"
BIN_DIR="$HOME/.local/bin"
BIN="$BIN_DIR/toollab"
DESKTOP="$HOME/.local/share/applications/toollab.desktop"
HUB_DESKTOP="$HOME/.local/share/applications/toollab-file-hub.desktop"
ICON_DIR="$HOME/.local/share/icons/hicolor/256x256/apps"

VERSION=""
if [ -f "pubspec.yaml" ]; then
  VERSION=$(grep '^version: ' pubspec.yaml | sed 's/version: //g' | tr -d '\r')
fi

WRITE_INFO='\033[1;36m'
WRITE_OK='\033[1;32m'
WRITE_WARN='\033[1;33m'
WRITE_ERR='\033[1;31m'
NC='\033[0m'

echo_info() { echo -e "${WRITE_INFO}INFO:${NC} $1"; }
echo_ok()   { echo -e "${WRITE_OK}OK:${NC}   $1"; }
echo_warn() { echo -e "${WRITE_WARN}WARN:${NC} $1"; }
echo_err()  { echo -e "${WRITE_ERR}ERR:${NC}  $1"; }

# MSYS2/Cygwin/Git Bash: this installer lays out a Linux install under $HOME,
# which there is the MSYS home, not the Windows profile. Hand over to the
# Windows installer instead of writing a useless tree.
case "$(uname -s)" in
  MINGW*|MSYS*|CYGWIN*)
    SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
    PS_SCRIPT="$SCRIPT_DIR/install.ps1"
    if [ ! -f "$PS_SCRIPT" ]; then
      echo_err "Windows detected, but install.ps1 is missing next to this script."
      exit 1
    fi
    PS_EXE=$(command -v pwsh.exe || command -v powershell.exe || true)
    if [ -z "$PS_EXE" ]; then
      echo_err "Windows detected. Run install.bat instead (PowerShell not on PATH)."
      exit 1
    fi
    if command -v cygpath >/dev/null 2>&1; then
      PS_SCRIPT=$(cygpath -w "$PS_SCRIPT")
    fi
    declare -a PS_ARGS=()
    if [ "${1:-}" = "--uninstall" ] || [ "${1:-}" = "-u" ]; then
      PS_ARGS+=("-Uninstall")
    fi
    echo_warn "Windows detected — running install.ps1 instead of the Linux installer."
    exec "$PS_EXE" -NoProfile -ExecutionPolicy Bypass -File "$PS_SCRIPT" "${PS_ARGS[@]}"
    ;;
esac

stop_app() {
  local pid
  pid=$(pgrep -x "$EXE_NAME" 2>/dev/null || true)
  if [ -n "$pid" ]; then
    echo_info "Stopping running $APP_NAME..."
    kill "$pid" 2>/dev/null || true
    sleep 1
  fi
}

install_files() {
  stop_app
  echo_info "Copying files to $DEST..."
  rm -rf "$DEST"
  cp -r "$SRC" "$DEST"
  echo_ok "Files copied ($(find "$DEST" -type f | wc -l) files)"
}

install_symlink() {
  mkdir -p "$BIN_DIR"
  ln -sf "$DEST/$EXE_NAME" "$BIN"
  echo_ok "Symlink created: $BIN -> $DEST/$EXE_NAME"
}

install_desktop_file() {
  mkdir -p "$HOME/.local/share/applications"

  local icon_path="$DEST/data/flutter_assets/assets/logo/logo.png"

  cat > "$DESKTOP" << EOF
[Desktop Entry]
Name=ToolLab
Comment=Tool Collection App
Exec=$DEST/$EXE_NAME %F
Icon=$icon_path
Terminal=false
Type=Application
Categories=Utility;
MimeType=application/pdf;text/plain;text/markdown;application/vnd.sqlite3;application/x-sqlite3;image/png;image/jpeg;image/webp;image/bmp;image/gif;image/tiff;image/x-icon;image/x-tga;image/x-portable-pixmap;image/x-portable-graymap;image/x-portable-bitmap;image/x-portable-anymap;audio/x-mod;audio/x-xm;audio/x-it;audio/x-s3m;audio/wav;audio/mpeg;audio/ogg;audio/flac;audio/aac;audio/mp4;audio/opus;audio/x-ms-wma;audio/aiff;audio/amr;audio/x-matroska;
StartupWMClass=tool_lab
EOF
  echo_ok "Desktop file created: $DESKTOP"

  # Offered under "Open with" for these types; never made their default.
  cat > "$HUB_DESKTOP" << EOF
[Desktop Entry]
Name=ToolLab File Hub
Comment=Open any file in ToolLab
Exec=$DEST/$EXE_NAME --tool=file-hub %F
Icon=$icon_path
Terminal=false
Type=Application
Categories=Utility;
MimeType=application/octet-stream;message/rfc822;text/calendar;text/vcard;text/x-vcard;application/x-x509-ca-cert;application/x-pem-file;application/pkix-cert;application/gpx+xml;text/csv;text/tab-separated-values;application/json;application/xml;text/xml;text/html;application/zip;application/x-tar;application/gzip;application/x-compressed-tar;application/x-bzip2;application/x-xz;application/x-7z-compressed;application/vnd.rar;application/pdf;text/plain;text/markdown;application/vnd.sqlite3;application/x-sqlite3;image/png;image/jpeg;image/webp;image/bmp;image/gif;image/tiff;image/svg+xml;image/avif;image/heic;audio/mpeg;audio/ogg;audio/flac;audio/wav;audio/aac;audio/mp4;audio/opus;video/mp4;video/webm;video/x-matroska;video/quicktime;video/x-msvideo;application/msword;application/vnd.openxmlformats-officedocument.wordprocessingml.document;application/vnd.ms-excel;application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;application/vnd.android.package-archive;
StartupWMClass=tool_lab
EOF
  echo_ok "Desktop file created: $HUB_DESKTOP"
}

install_icon_resource() {
  if [ -f "$DEST/data/flutter_assets/assets/logo/logo.png" ]; then
    mkdir -p "$ICON_DIR"
    cp "$DEST/data/flutter_assets/assets/logo/logo.png" "$ICON_DIR/toollab.png"
    xdg-icon-resource install --size 256 "$ICON_DIR/toollab.png" "toollab" 2>/dev/null || true
    echo_ok "Icon resource registered"
  fi
}

register_file_associations() {
  local -a mime_types=(
    "application/pdf"
    "text/plain"
    "text/markdown"
    "application/vnd.sqlite3"
    "application/x-sqlite3"
    "image/png"
    "image/jpeg"
    "image/webp"
    "image/bmp"
    "image/gif"
    "image/tiff"
    "image/x-icon"
    "image/x-tga"
    "image/x-portable-pixmap"
    "image/x-portable-graymap"
    "image/x-portable-bitmap"
    "image/x-portable-anymap"
    "audio/x-mod"
    "audio/x-xm"
    "audio/x-it"
    "audio/x-s3m"
    "audio/wav"
    "audio/mpeg"
    "audio/ogg"
    "audio/flac"
    "audio/aac"
    "audio/mp4"
    "audio/opus"
    "audio/x-ms-wma"
    "audio/aiff"
    "audio/amr"
    "audio/x-matroska"
  )

  for mime in "${mime_types[@]}"; do
    xdg-mime default toollab.desktop "$mime" 2>/dev/null || true
    echo_ok "Registered $mime -> toollab.desktop"
  done
}

update_mime_database() {
  local mime_dir="$HOME/.local/share/mime"
  if [ -d "$mime_dir" ]; then
    update-mime-database "$mime_dir" 2>/dev/null || true
  fi
  update-desktop-database "$HOME/.local/share/applications/" 2>/dev/null || true
  echo_ok "MIME and desktop databases updated"
}

uninstall_all() {
  echo_info "Starting uninstall..."

  stop_app

  local -a mime_types=(
    "application/pdf"
    "text/plain"
    "text/markdown"
    "application/vnd.sqlite3"
    "application/x-sqlite3"
    "image/png"
    "image/jpeg"
    "image/webp"
    "image/bmp"
    "image/gif"
    "image/tiff"
    "image/x-icon"
    "image/x-tga"
    "image/x-portable-pixmap"
    "image/x-portable-graymap"
    "image/x-portable-bitmap"
    "image/x-portable-anymap"
    "audio/x-mod"
    "audio/x-xm"
    "audio/x-it"
    "audio/x-s3m"
    "audio/wav"
    "audio/mpeg"
    "audio/ogg"
    "audio/flac"
    "audio/aac"
    "audio/mp4"
    "audio/opus"
    "audio/x-ms-wma"
    "audio/aiff"
    "audio/amr"
    "audio/x-matroska"
  )
  for mime in "${mime_types[@]}"; do
    xdg-mime default "" "$mime" 2>/dev/null || true
  done
  echo_ok "File associations removed"

  if [ -f "$DESKTOP" ]; then
    rm -f "$DESKTOP"
    echo_ok "Removed desktop file"
  fi
  rm -f "$HUB_DESKTOP"

  if [ -f "$BIN" ]; then
    rm -f "$BIN"
    echo_ok "Removed symlink: $BIN"
  fi

  if [ -d "$ICON_DIR" ]; then
    rm -f "$ICON_DIR/toollab.png"
    xdg-icon-resource uninstall --size 256 "toollab" 2>/dev/null || true
    echo_ok "Removed icon resource"
  fi

  if [ -d "$DEST" ]; then
    rm -rf "$DEST"
    echo_ok "Removed $DEST"
  fi

  update-desktop-database "$HOME/.local/share/applications/" 2>/dev/null || true
  update-mime-database "$HOME/.local/share/mime/" 2>/dev/null || true
  echo_ok "MIME and desktop databases updated"

  echo_ok "Uninstall complete"
}

install_all() {
  if [ ! -d "$SRC" ]; then
    echo_err "Source not found: $SRC. Run 'flutter build linux' first."
    exit 1
  fi
  if [ ! -f "$SRC/$EXE_NAME" ]; then
    echo_err "$EXE_NAME not found in $SRC"
    exit 1
  fi

  install_files
  install_symlink
  install_desktop_file
  install_icon_resource
  register_file_associations
  update_mime_database

  echo_ok "$APP_NAME installed to $DEST"
  echo_info "Launch with 'toollab' or from your app launcher"
  echo_info "Run '$0 --uninstall' to remove"
}

# --- Entry point ---
if [ -n "$VERSION" ]; then
  echo_info "Starting installer for $APP_NAME (v$VERSION)..."
else
  echo_info "Starting installer for $APP_NAME..."
fi

if [ "${1:-}" = "--uninstall" ] || [ "${1:-}" = "-u" ]; then
  uninstall_all
  exit 0
fi

if [ -d "$DEST" ]; then
  echo_info "$APP_NAME is already installed at $DEST"
  read -r -p "Reinstall/update? [Y/n] " answer
  if [ "$answer" != "" ] && [[ "$answer" =~ ^[Nn] ]]; then
    echo_info "Update cancelled"
    exit 0
  fi
fi

install_all
