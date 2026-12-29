# Raspberry Pi: de la caja a tu primer proyecto
# Entrada: https://www.maquinasvirtuales.eu/pizarra/dispositivos/01-raspberry-pi.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.

from gpiozero import LED
from time import sleep

led = LED(17)      # GPIO17 (pin físico 11), con resistencia en serie
while True:
    led.on()
    sleep(1)
    led.off()
    sleep(1)
