#!/bin/bash
# Implementar SOC: Decoders, Playbooks y Workflows
# Publicado en El Blog de Negu (2024-05-16): https://www.maquinasvirtuales.eu/implementar-soc-decoders-playbooks-y-workflows/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.


# IP address to block
IP_TO_BLOCK=$1

# Execute Ansible playbook
ansible-playbook /path/to/your/playbook.yml --extra-vars "ip_to_block=$IP_TO_BLOCK"

# Send email notification
echo "La IP $IP_TO_BLOCK ha sido bloqueada por múltiples intentos fallidos de SSH." | mail -s "Alerta de Seguridad: IP Bloqueada" admin@example.com
