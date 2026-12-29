# Powershell extraer usuarios Directorio Activo TXT
# Publicado en El Blog de Negu (2020-03-31): https://www.maquinasvirtuales.eu/powershell-extraer-usuarios-directorio-activo-txt/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

ForEach ($usuario in (Get-Content "C:\Users\elblogdenegu\Desktop\usuarios.txt"))

    {

        $resultado= Get-ADUser -Identity $usuario -Properties * | Select-Object -ExpandProperty DisplayName

        $resultado | Out-File C:\Users\elblogdenegu\Desktop\usuarios-nombres.txt -Append

    }
