#!/usr/bin/env bash
# rebuild is done in ../installbuilddig; then copy build here and gate.
set -euo pipefail
cd "$(dirname "$0")"
: "${IBD_PASS:?set IBD_PASS}"   # passcode never committed
cp ../installbuilddig/build/index.html index.html
rm -rf gated && mkdir gated && cp index.html gated/index.html
npx --yes staticrypt@3.5.4 gated/index.html --password "$IBD_PASS" --directory gated \
  --remember 0 --short --template gate-template.html \
  --template-title "Install Build Dig" \
  --template-instructions "Enter the passcode to open the dashboard." \
  --template-button "Open page" --template-placeholder "Enter passcode" \
  --template-error "That passcode is not correct."
cp gated/index.html index.html
