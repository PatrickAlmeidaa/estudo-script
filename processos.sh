
#!/bin/bash

if [ ! -d log ]; then
    mkdir log
fi

processos_memoria(){
# Pega os 10 maiores processos em uso de memória (ignorando o cabeçalho)
processos=$(ps -eo pid --sort=-size | awk 'NR>1 {print $1}' | head -n 10)

for pid in $processos; do
    nome=$(ps -p $pid -o comm=)
    tamanho=$(ps -p $pid -o size=)
    tamanho_mb=$(echo "scale=2; $tamanho/1024"|bc)

    echo -n "$(date +%F,%H:%M:%S),$nome,$tamanho_mb MB" >> log/processos.log
    echo "" >> log/processos.log
done
}

processos_memoria

if [ $? -eq 0 ]; then
    echo "sucesso"
else
    echo "erro"
fi