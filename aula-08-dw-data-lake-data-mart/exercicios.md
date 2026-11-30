# Exercícios – Aula 8: Data Warehouse, Data Lake e Data Mart


## Questão 1 (nº 25) · Intermediário

Considere o processo de criação de um `Data Warehouse` para uma grande empresa que coleta e processa dados de várias fontes, como sistemas de vendas, marketing, e-commerce e logística. A empresa deseja utilizar o Data Warehouse para consolidar, analisar e gerar dashboards e estudos sobre as operações de negócios, com foco em melhorar a tomada de decisões estratégicas. Com base nisso, analise as seguintes afirmações e identifique a **`incorreta`**:

a) O `ETL` (`Extract, Transform, Load`) é uma etapa essencial na criação de um Data Warehouse, responsável por extrair dados de diferentes fontes, transformá-los em um formato adequado e carregá-los no Data Warehouse.  
b) Em um Data Warehouse, os dados são organizados frequentemente utilizando um modelo multidimensional e analítico (`OLAP`), que facilita a realização de análises rápidas sobre grandes volumes de dados e suporta consultas mais complexas e assertivas.  
c) Uma característica **fundamental** de um Data Warehouse é o armazenamento de dados transacionais (`OLTP`) em tempo real, para garantir que as operações de negócios sejam processadas de maneira eficiente e com baixa latência.  
d) O Data Warehouse é otimizado para a leitura de grandes volumes de dados, e é amplamente utilizado por analistas e cientistas de dados para análise histórica, criação de dashboards e modelos de aprendizado de máquina.  
e) O Data Warehouse deve ser projetado com ênfase na integridade e consistência dos dados, uma vez que ele consolida informações de várias fontes de dados que podem ter diferentes estruturas e formatos.  


## Questão 2 (nº 26) · Básico

Sobre as diferenças entre `OLAP` (*Online Analytical Processing*) e `OLTP` (*Online Transaction Processing*), assinale a alternativa correta:

a) `OLAP` é otimizado para o processamento de transações operacionais em *tempo real*, como compras e registros de clientes, enquanto que `OLTP` é usado para consultas complexas e análises de grandes volumes de dados históricos.  
b) `OLTP` é normalmente utilizado para a geração de dashboards analíticos focados em análises históricas, enquanto `OLAP` é utilizado para o processamento de dados para serviços em tempo real.  
c) `OLAP` diz respeito a sistemas otimizados para consultas complexas em grandes volumes de dados, geralmente compostos por múltiplas dimensões. Já `OLTP` refere-se a sistemas otimizados para o contexto transacional, sendo ideal para um grande número de operações.  
d) `OLAP` exige alta integridade e consistência dos dados em tempo real, enquanto `OLTP` concentra-se em análises mais estratégicas que envolvem grandes volumes de dados históricos.  
e) `OLTP` utiliza modelagens de dados multidimensionais para facilitar a análise, enquanto `OLAP` usa bancos de dados relacionais altamente normalizados para otimizar transações operacionais.  


## Questão 3 (nº 27) · Básico

Sobre o conceito de **`Data Marts`**, assinale a alternativa correta:

a) Um `Data Mart` é sempre mais complexo e maior que um Data Warehouse, pois centraliza todas as informações de uma empresa em apenas uma estrutura.  
b) `Data Marts` são projetados para atender às necessidades específicas de um departamento ou área de negócio, oferecendo dados otimizados para consultas rápidas dentro desses contextos.  
c) `Data Marts` costumam armazenar menos dados que os Data Warehouses e podem ser usados tanto para dados operacionais quanto para análise de dados históricos, dependendo da necessidade da área de negócios.  
d) O uso de `Data Marts` é ideal quando se deseja armazenar grandes volumes de dados estruturados e não estruturados vindos de múltiplas fontes.  
e) `Data Marts` necessitam de uma integração direta com sistemas transacionais para processar transações de forma eficiente.  


## Questão 4 (nº 28) · Básico

Leia com atenção as descrições abaixo e escolha a alternativa que melhor explica as diferenças entre `Data Lakes` e `Data Warehouses`.

a) Data Warehouses são projetados para armazenar dados brutos e não estruturados, enquanto Data Lakes lidam apenas com dados já estruturados e prontos para análise.  
b) Um Data Lake é sempre menor em capacidade de armazenamento do que um Data Warehouse, devido à estrutura simplificada dos dados que costuma armazenar.  
c) Data Warehouses são ideais para análises históricas, pois são comumente projetados para armazenar grandes quantidades de dados. Já os Data Lakes, por possuírem muitas fontes de dados, armazenam dados de intervalos menores, sendo ideais para análises mais pontuais e recentes.  
d) Processos de ETL apenas são possíveis em ambientes com Data Warehouses. Data Lakes não suportam transformações de dados.  
e) Data Lakes são ideais para armazenar grandes volumes de dados não estruturados, enquanto Data Warehouses são otimizados para dados estruturados, que são organizados e prontos para consulta e análise.  


## Questão 5 (nº 29) · Básico

Imagine o cenário no qual uma grande empresa de e-commerce está lidando com diferentes necessidades de armazenamento e análise de dados:

1. Eles precisam armazenar grandes volumes de dados brutos, como logs de navegação e interações de usuários no site, para futuras análises, sem se preocupar em processá-los imediatamente. Esses dados podem incluir imagens, vídeos e textos não estruturados.
2. Outro departamento da empresa quer relatórios rápidos e eficientes sobre as vendas realizadas, acessando apenas os dados já organizados e filtrados, para ajudar na tomada de decisões gerenciais.
3. Em uma outra área da empresa, existe o time que trabalha com dados altamente estruturados e requer processamento transacional em tempo real, como as transações de compras feitas pelos clientes no site.
4. Por fim, a equipe de marketing precisa acessar um conjunto menor e específico de dados organizados, relacionados apenas ao comportamento dos clientes em promoções.

Com base nesses cenários, qual seria a tecnologia de armazenamento mais adequada para cada caso?

`Cenário 1` -> ________

`Cenário 2` -> ________

`Cenário 3` -> ________

`Cenário 4` -> ________

Opções: `Data Lake` · `Data Warehouse` · `Banco de Dados` · `Data Mart` · `Planilhas Gsheets/Excel` · `Arquivos de Texto` · `Dashboards Gráficos`



## Questão 6 (nº 30) · Intermediário

Em um Data Lake, as camadas desempenham papéis críticos na organização e no gerenciamento dos dados armazenados. Considere as descrições abaixo sobre as camadas `raw`, `curated`, `trusted/refined` e `sandbox`. Assinale a alternativa correta:

a) A camada `raw` é responsável apenas pelo armazenamento de dados brutos em formato não estruturado e não permite a realização de nenhuma análise ou transformação direta, o que limita sua utilidade.  
b) A camada `curated` oferece dados que foram transformados e validados, e que estão prontos para uso em análises complexas, permitindo a geração de relatórios com dados em tempo real.  
c) A camada `trusted` ou `refined` é projetada para armazenar dados críticos que foram verificados e aprovados, frequentemente alimentando dashboards de negócios, enquanto a camada `sandbox` é usada para experimentação e desenvolvimento de testes, onde dados podem ser manipulados sem restrições.  
d) A camada `curated` é dedicada exclusivamente a dados históricos e não pode conter dados em tempo real, que são armazenados apenas na camada raw.  
e) A camada `sandbox` costuma ser uma extensão da camada `curated`, onde os dados são utilizados para treinamento de modelos de machine learning.  

