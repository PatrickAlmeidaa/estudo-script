#! /bin/bash

converte_imagem(){
    cd ~/Downloads/imagens

    if [! -d png]
        then
            mkdir png
    fi

    for imagem in *.jpg
    do
        local imagem_sem_extensao = $(ls $imagem | awk -F. '{print $1}')
        convert imagem_sem_extensao.jpg imagem_sem_extensao.png
    done
}

converte_imagem 2 > erro_conversao.txt
if [$? -eq 0]; then
        echo "Conversao realizada com sucesso"
    else
        echo "Erro na conversao"
fi

