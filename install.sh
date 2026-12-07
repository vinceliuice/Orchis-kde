#!/bin/bash
set -euo pipefail

SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_UID=0

# Destination directory
if [ "${EUID:-$(id -u)}" -eq "$ROOT_UID" ]; then
  AURORAE_DIR="/usr/share/aurorae/themes"
  SCHEMES_DIR="/usr/share/color-schemes"
  PLASMA_DIR="/usr/share/plasma/desktoptheme"
  LOOKFEEL_DIR="/usr/share/plasma/look-and-feel"
  KVANTUM_DIR="/usr/share/Kvantum"
  WALLPAPER_DIR="/usr/share/wallpapers"
else
  AURORAE_DIR="${HOME}/.local/share/aurorae/themes"
  SCHEMES_DIR="${HOME}/.local/share/color-schemes"
  PLASMA_DIR="${HOME}/.local/share/plasma/desktoptheme"
  LOOKFEEL_DIR="${HOME}/.local/share/plasma/look-and-feel"
  KVANTUM_DIR="${HOME}/.config/Kvantum"
  WALLPAPER_DIR="${HOME}/.local/share/wallpapers"
fi

THEME_NAME=Orchis

mkdir -p "${AURORAE_DIR}" "${SCHEMES_DIR}" "${PLASMA_DIR}" "${LOOKFEEL_DIR}" "${KVANTUM_DIR}" "${WALLPAPER_DIR}"

install() {
  local name="${1}"

  rm -rf "${AURORAE_DIR}/${name}"*
  rm -rf "${PLASMA_DIR}/${name}" "${PLASMA_DIR}/${name}-dark"
  rm -f "${SCHEMES_DIR}/${name}.colors" "${SCHEMES_DIR}/${name}Dark.colors"
  rm -rf "${LOOKFEEL_DIR}/com.github.vinceliuice.${name}" "${LOOKFEEL_DIR}/com.github.vinceliuice.${name}-dark"
  rm -rf "${KVANTUM_DIR}/${name}" "${KVANTUM_DIR}/${name}-solid"
  rm -rf "${WALLPAPER_DIR}/${name}"

  cp -r "${SRC_DIR}/aurorae/"*                                                       "${AURORAE_DIR}/"
  cp "${SRC_DIR}/color-schemes/"*.colors                                             "${SCHEMES_DIR}/"
  cp -r "${SRC_DIR}/Kvantum/"*                                                       "${KVANTUM_DIR}/"
  cp -r "${SRC_DIR}/plasma/desktoptheme/${name}"                                     "${PLASMA_DIR}/"
  cp -r "${SRC_DIR}/plasma/desktoptheme/${name}-dark"                                "${PLASMA_DIR}/"
  cp -r "${SRC_DIR}/plasma/desktoptheme/icons"                                       "${PLASMA_DIR}/${name}/"
  cp -r "${SRC_DIR}/plasma/desktoptheme/icons"                                       "${PLASMA_DIR}/${name}-dark/"
  cp "${SRC_DIR}/color-schemes/${name}.colors"                                       "${PLASMA_DIR}/${name}/colors"
  cp "${SRC_DIR}/color-schemes/${name}Dark.colors"                                   "${PLASMA_DIR}/${name}-dark/colors"
  cp -r "${SRC_DIR}/plasma/look-and-feel/"*                                          "${LOOKFEEL_DIR}/"
  cp -r "${SRC_DIR}/wallpaper/"*                                                     "${WALLPAPER_DIR}/"

  if [ "${EUID:-$(id -u)}" -ne "$ROOT_UID" ]; then
    rm -f "${XDG_CACHE_HOME:-${HOME}/.cache}/plasma_theme_${name}"*.kcache \
          "${XDG_CACHE_HOME:-${HOME}/.cache}/plasma-svgelements-${name}"*
  fi
}

echo "Installing '${THEME_NAME} kde themes'..."

install "${name:-${THEME_NAME}}"

echo "Install finished..."
