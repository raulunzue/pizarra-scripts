# Powershell: Comparar dos Shares, Ficheros o Carpetas
# Publicado en El Blog de Negu (2021-01-09): https://www.maquinasvirtuales.eu/powershell-comparar-dos-shares-ficheros-o-carpetas/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

# RAUL UNZUE - EL BLOG DE NEGU
# Hay un límite a tamaño de rutas de 260 caracteres
# Se puede modificar en la siguiente clave de registro:
# `HKLM\SYSTEM\CurrentControlSet\Control\FileSystem LongPathsEnabled (Type: REG_DWORD)`
# Hay que cambiar el valor de 1 a 0

# REVISAMOS EL ORIGEN
$fso = Get-ChildItem -Recurse -path "M:"
$fso > c:\Users\elblogdenegu\Desktop\datos-origen.txt
# EXTRAEMOS EL TAMAÑO DE LOS FICHEROS ENCONTRADOS
$totalSizeo = ($fso | Measure-Object -Sum Length).Sum / 1GB > c:\Users\elblogdenegu\Desktop\tamano-origen.txt

# REVISAMOS EL DESTINO
$fsd = Get-ChildItem -Recurse -path "N:"
$fsd > c:\Users\elblogdenegu\Desktop\datos-destino.txt
# EXTRAEMOS EL TAMAÑO DE LOS FICHEROS ENCONTRADOS
$totalSized = ($fsd | Measure-Object -Sum Length).Sum / 1GB > c:\Users\elblogdenegu\Desktop\tamano-destino.txt

# COMPARAMOS Y EXTRAEMOS EL RESULTADO
Compare-Object -ReferenceObject $fso -DifferenceObject $fsd -Property Length,Name -IncludeEqual > c:\Users\elblogdenegu\Desktop\comparativa.txt
