# Powershell: Script para forzar Intro continuo en Notepad++
# Publicado en El Blog de Negu (2024-12-25): https://www.maquinasvirtuales.eu/powershell-script-para-forzar-intro-continuo-en-notepad/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

# EL BLOG DE NEGU - POWERSHELL by RAUL UNZUE
# Script para enviar la tecla "Enter" de forma continua en la ventana activa

# Configuración del intervalo entre pulsaciones (en milisegundos)
$interval = 500

Write-Host "Coloca el cursor en el archivo de texto en Notepad++ y presiona Ctrl+C para detener el script."

# Función para enviar la tecla Enter
Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;

public class Keyboard {
    [DllImport("user32.dll", SetLastError = true)]
    public static extern void keybd_event(byte bVk, byte bScan, uint dwFlags, uint dwExtraInfo);

    public const int KEYEVENTF_KEYDOWN = 0x0000; // Presionar tecla
    public const int KEYEVENTF_KEYUP = 0x0002;   // Soltar tecla
    public const byte VK_RETURN = 0x0D;         // Código de tecla Enter
}
"@

# Bucle para enviar Enter continuamente
try {
    while ($true) {
        # Enviar la tecla Enter (presionar y soltar)
        [Keyboard]::keybd_event([Keyboard]::VK_RETURN, 0, [Keyboard]::KEYEVENTF_KEYDOWN, 0)
        [Keyboard]::keybd_event([Keyboard]::VK_RETURN, 0, [Keyboard]::KEYEVENTF_KEYUP, 0)
        
        # Esperar el intervalo antes de la próxima pulsación
        Start-Sleep -Milliseconds $interval
    }
} catch {
    Write-Host "El script se detuvo." -ForegroundColor Yellow
}
