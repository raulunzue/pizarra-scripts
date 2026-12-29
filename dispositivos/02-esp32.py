# ESP32: tu primer proyecto con WiFi
# Entrada: https://www.maquinasvirtuales.eu/pizarra/dispositivos/02-esp32.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.

import network, time
wlan = network.WLAN(network.STA_IF)
wlan.active(True)
wlan.connect("TU_SSID", "TU_CLAVE")
for _ in range(20):          # espera hasta 20 s
    if wlan.isconnected():
        break
    time.sleep(1)
print(wlan.isconnected(), wlan.ifconfig())
