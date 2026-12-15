#!/bin/bash
# Winkel-app op de Raspberry Pi: houdt de app van Arsene altijd open.
# De app zelf ziet nieuwe input van de partner binnen ~20 s en start dan pas Claude.
# Gebruik (op de Pi, in Terminal):  bash installeer.sh
set -euo pipefail
URL="https://claude.ai/artifact/QEbgcMoBRFDyp3j1aFsKwW"
BIN="$HOME/.local/bin/winkel-app.sh"
BROWSER=$(command -v chromium || command -v chromium-browser || true)
[ -n "$BROWSER" ] || { sudo apt-get update && sudo apt-get install -y chromium; BROWSER=$(command -v chromium); }

mkdir -p "$HOME/.local/bin" "$HOME/.config/autostart"

# Startscript: herstart de browser als die ooit sluit of crasht.
cat > "$BIN" <<SCRIPT
#!/bin/bash
while true; do
  "$BROWSER" --app="$URL" --user-data-dir="\$HOME/.winkel-chromium" \\
    --noerrdialogs --disable-session-crashed-bubble \\
    --disable-background-timer-throttling --disable-renderer-backgrounding \\
    --disable-backgrounding-occluded-windows
  sleep 10
done
SCRIPT
chmod +x "$BIN"

# Automatisch starten na aanmelden op het bureaublad.
cat > "$HOME/.config/autostart/winkel-app.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Winkel-app
Exec=$BIN
DESK

# Elke nacht om 4u de browser verversen (het startscript opent hem meteen opnieuw).
( crontab -l 2>/dev/null | grep -v winkel-chromium || true; echo "0 4 * * * pkill -f winkel-chromium" ) | crontab -

echo "Klaar. Herstart de Pi (sudo reboot); daarna opent de Winkel-app vanzelf."
