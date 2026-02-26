# If not running interactively, don't do anything (leave this at the top of this file)
[[ $- != *i* ]] && return

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source ~/.local/share/omarchy/default/bash/rc

PASS='PUTYOURPASSWORDFORTHEWIFI'

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'

alias phone='emulator -avd pixel_dev -gpu host &'
alias oakar="nmcli con del Oakar 2>/dev/null || true && \
nmcli device wifi connect 'Oakar' password '31415926pi' name 'Oakar' && \
nmcli con mod Oakar connection.autoconnect yes"
alias kmutt="nmcli con mod Oakar connection.autoconnect no && \
nmcli con del KMUTT-Secure 2>/dev/null || true && \
nmcli con add type wifi ifname wlan0 con-name KMUTT-Secure ssid KMUTT-Secure \
-- wifi-sec.key-mgmt wpa-eap 802-1x.eap peap 802-1x.phase1-peapver 0 \
802-1x.phase2-auth mschapv2 802-1x.identity '67130500829' \
802-1x.password \"$PASS\" 802-1x.system-ca-certs no && \
nmcli con up KMUTT-Secure"

alias sit="nmcli con mod Oakar connection.autoconnect no && \
nmcli con del SIT-Secure 2>/dev/null || true && \
nmcli con add type wifi ifname wlan0 con-name SIT-Secure ssid SIT-Secure \
-- wifi-sec.key-mgmt wpa-eap 802-1x.eap peap 802-1x.phase1-peapver 0 \
802-1x.phase2-auth mschapv2 802-1x.identity '67130500829' \
802-1x.password \"$PASS\" 802-1x.system-ca-certs no && \
nmcli con up SIT-Secure"

alias eduroam="nmcli con mod Oakar connection.autoconnect no && \
nmcli con del eduroam 2>/dev/null || true && \
nmcli con add type wifi ifname wlan0 con-name eduroam ssid eduroam \
-- wifi-sec.key-mgmt wpa-eap 802-1x.eap peap 802-1x.phase1-peapver 0 \
802-1x.phase2-auth mschapv2 802-1x.identity 'oakar.oo01@kmutt.ac.th' \
802-1x.password \"$PASS\" 802-1x.system-ca-certs no && \
nmcli con up eduroam"

alias wifi="kmutt || eduroam || sit"

getbestwifi() {
    # Check dependencies
    if ! command -v bc >/dev/null 2>&1; then
        echo "❌ bc is not installed. Please install it first."
        return 1
    fi

    if ! command -v speedtest-cli >/dev/null 2>&1; then
        echo "❌ speedtest-cli is not installed. Please install it first."
        return 1
    fi

    local networks=("kmutt" "eduroam" "sit")
    local best_speed=0
    local best_net=""
    local tmp_file=$(mktemp)

    echo "--- Starting WiFi Speed Optimization ---"

    for net in "${networks[@]}"; do
        echo "Testing $net..."
        
        if eval "$net"; then
            speed=$(speedtest-cli --simple | grep "Download" | awk '{print $2}')
            
            if [[ -n "$speed" ]]; then
                echo "Speed for $net: $speed Mbit/s"
                
                if (( $(echo "$speed > $best_speed" | bc -l) )); then
                    best_speed=$speed
                    best_net=$net
                fi
            else
                echo "Could not retrieve speed for $net."
            fi
        else
            echo "Failed to connect to $net."
        fi
        echo "----------------------------------------"
    done

    if [[ -n "$best_net" ]]; then
        echo "🏆 Best network found: $best_net ($best_speed Mbit/s)"
        echo "Switching back to $best_net..."
        eval "$best_net"
    else
        echo "❌ No reliable connection found."
    fi
    
    rm -f "$tmp_file"
}

alias getbest="getbestwifi"

# Flutter
export PATH="$PATH:/opt/flutter/bin"

# Android SDK
export ANDROID_AVD_HOME="$HOME/.config/.android/avd"
export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator"

# Fix for "cmdline-tools component is missing"
export CHROME_EXECUTABLE="/usr/bin/google-chrome-stable" # If you use Chrome

export JAVA_HOME=/usr/lib/jvm/java-17-openjdk
