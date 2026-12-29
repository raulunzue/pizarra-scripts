#!/usr/bin/env bash
# Wazuh: SIEM y XDR libre para vigilar tus equipos
# Entrada: https://www.maquinasvirtuales.eu/pizarra/ciberseguridad/24-wazuh.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Instalación del agente de Wazuh en sistemas basados en Debian/Ubuntu
curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --dearmor | sudo tee /usr/share/keyrings/wazuh.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" | sudo tee /etc/apt/sources.list.d/wazuh.list
sudo apt-get update
sudo WAZUH_MANAGER="192.0.2.10" apt-get install wazuh-agent   # la IP de TU manager
sudo systemctl daemon-reload
sudo systemctl enable --now wazuh-agent
