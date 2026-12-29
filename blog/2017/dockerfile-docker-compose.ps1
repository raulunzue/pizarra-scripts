# Dockerfile y Docker Compose
# Publicado en El Blog de Negu (2017-09-16): https://www.maquinasvirtuales.eu/dockerfile-docker-compose/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

FROM microsoft/iis

RUN mkdir C:\site

RUN powershell -NoProfile -Command \

    Import-module IISAdministration; \

    New-IISSite -Name "Site" -PhysicalPath C:\site -BindingInformation "*:8000:"

EXPOSE 8000
