# AIOps con Ollama: Detección de ataques en tiempo real
# Publicado en El Blog de Negu (2026-04-06): https://www.maquinasvirtuales.eu/aiops-con-ollama-deteccion-de-ataques-en-tiempo-real/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

$dockerfile = @'
FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    openssh-server \
    rsyslog \
    sudo \
    coreutils \
    && rm -rf /var/lib/apt/lists/*

# Deshabilitar lectura del kernel log (no disponible en Docker)
RUN sed -i '/imkmsg/s/^/#/' /etc/rsyslog.conf

RUN mkdir -p /var/run/sshd /var/log

RUN useradd -m -s /bin/bash victima && echo "victima:password123" | chpasswd

RUN sed -i 's/#LogLevel INFO/LogLevel VERBOSE/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config && \
    sed -i 's/PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config

RUN ssh-keygen -A

RUN touch /var/log/auth.log && chmod 666 /var/log/auth.log

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 22
CMD ["/entrypoint.sh"]
'@
