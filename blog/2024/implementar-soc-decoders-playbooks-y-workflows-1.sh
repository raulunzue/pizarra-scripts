#!/bin/bash
# Implementar SOC: Decoders, Playbooks y Workflows
# Publicado en El Blog de Negu (2024-05-16): https://www.maquinasvirtuales.eu/implementar-soc-decoders-playbooks-y-workflows/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

# Path al archivo de log donde Wazuh escribe alertas
LOG_FILE="/var/ossec/logs/alerts/alerts.json"

# Lee el log y busca una IP sospechosa
tail -Fn0 $LOG_FILE | while read line ; do
    echo "$line" | grep "Actividad sospechosa" &> /dev/null
    if [ $? = 0 ]
    then
        IP_SUSPICIOUS=$(echo $line | jq '.srcip')
        ansible-playbook /path/to/ansible/playbook.yml --extra-vars "ip_to_block=$IP_SUSPICIOUS"
    fi
done
