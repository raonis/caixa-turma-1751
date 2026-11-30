# Exercícios – Aula 1: Docker, virtualização e conteinerização


## Questão 1 (nº 01) · Básico

Qual das alternativas abaixo descreve corretamente o conceito de `virtualização?`

a) Virtualização é a prática de utilizar várias máquinas físicas para emular uma única máquina virtual.  
b) A virtualização permite que múltiplos sistemas operacionais sejam executados simultaneamente em uma única máquina física, utilizando o isolamento dos recursos.  
c) A virtualização é a prática de utilizar containers para separar aplicações em ambientes independentes.  
d) Com a virtualização podemos eliminar completamente a necessidade de um sistema operacional, permitindo que softwares sejam executados diretamente no hardware.  
e) Virtualização é um mecanismo utilizado em dispositivos de rede para aumentar a velocidade da comunicação entre servidores e clientes.  


## Questão 2 (nº 02) · Básico

A virtualização, embora possua suas raízes na década 1960, só começou a ser amplamente utilizada a partir dos anos 2000. Qual foi o principal motivo para o desenvolvimento inicial dessa tecnologia, e por que ela é tão importante no cenário atual?

a) A virtualização foi desenvolvida para aumentar a capacidade de armazenamento dos computadores da época, e hoje é importante porque reduz o consumo de energia dos servidores.  
b) A virtualização foi criada para permitir que vários sistemas operacionais rodassem simultaneamente em um único computador, e atualmente é importante para melhorar a utilização de recursos e facilitar a escalabilidade em datacenters.  
c) A virtualização surgiu para permitir o compartilhamento de arquivos em rede, e hoje é utilizada principalmente para facilitar o backup, o armazenamento e a recuperação de dados.  
d) O objetivo inicial da virtualização era melhorar a comunicação entre dispositivos de hardware, e atualmente é utilizada para garantir a compatibilidade entre diferentes tipos de softwares.  
e) A virtualização foi projetada para auxiliar os computadores em sua capacidade de processamento. Atualmente, a virtualização é extremamente relevante pois consegue substituir a CPU para tarefas mais complexasa.  


## Questão 3 (nº 03) · Intermediário

Sobre a plataforma Docker, indique se as afirmações abaixo são verdadeiras (V) ou falsas (F):

Marque V (verdadeiro) ou F (falso):

1. ( ) Docker é uma plataforma de virtualização completa, capaz de emular múltiplos sistemas operacionais ao mesmo tempo.  
2. ( ) Os containers do Docker compartilham o kernel do sistema operacional do host, tornando-os mais leves e rápidos do que máquinas virtuais.  
3. ( ) Cada container Docker roda isoladamente, mas pode acessar os recursos do sistema host diretamente, como CPU, memória e armazenamento.  
4. ( ) Um dos principais benefícios do Docker é que ele permite a criação de ambientes isolados, que garantem que uma aplicação tenha as mesmas dependências em qualquer ambiente onde for executada.  
5. ( ) Diferente de uma máquina virtual, um container Docker requer seu próprio sistema operacional completo para ser executado.  


## Questão 4 (nº 04) · Intermediário

Imagine que uma equipe de desenvolvimento está criando uma aplicação web que usa um banco de dados PostgreSQL e um servidor web Nginx. Cada desenvolvedor da equipe trabalha em sistemas operacionais diferentes: alguns usam Windows, outros Linux e outros macOS. Para evitar problemas de compatibilidade e garantir que todos os desenvolvedores possam testar a aplicação nas mesmas condições, a equipe decide utilizar o Docker para criar um ambiente padronizado. Portanto, criam um container para o Nginx, outro para o PostgreSQL, e um terceiro para a aplicação.

Sobre o cenário acima, considere a seguinte afirmação e assinale Verdadeiro ou Falso:

Marque V (verdadeiro) ou F (falso):

1. ( ) Com o uso do Docker, todos os desenvolvedores poderão rodar a aplicação com as mesmas versões de dependências e de bibliotecas, independentemente do sistema operacional que utilizam em suas máquinas.  


## Questão 5 (nº 05) · Básico

Qual dos comandos abaixo é utilizado para listar todos os containers Docker, tanto os que estão em execução quanto os que estão parados?

a) `docker run`  
b) `docker ps`  
c) `docker stop`  
d) `docker ps -a`  
e) `docker rm`  


## Questão 6 (nº 06) · Intermediário

Qual das alternativas abaixo **não** representa uma boa prática no uso de Docker?

a) Criar containers pequenos e com uma única responsabilidade, seguindo o princípio de "uma aplicação por container".  
b) Utilizar imagens oficiais ou verificadas no Docker Hub para garantir a segurança e a confiabilidade.  
c) Executar aplicações diretamente como `root `dentro dos containers, para evitar problemas de permissão.  
d) Limitar os recursos de CPU e memória para os containers, para evitar que eles sobrecarreguem o sistema host.  
e) Manter as imagens Docker o mais enxutas possível, removendo pacotes e dependências desnecessárias.  

