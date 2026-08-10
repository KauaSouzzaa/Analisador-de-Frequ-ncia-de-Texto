# Relatório do Projeto Final

## Identificação

* Nome: Kauã Souza Morais
* Matrícula: 25.1.4036
* Disciplina: Programação Funcional
* Projeto: Analisador de Frequência de Texto
* Data de entrega: 22 de julho de 2026


# Descrição geral

O objetivo deste projeto foi desenvolver uma aplicação em Haskell capaz de realizar a análise de frequência de palavras presentes em arquivos de texto. A aplicação recebe como entrada o caminho de um arquivo por meio da linha de comando, realiza sua leitura, processa o conteúdo e produz um relatório contendo estatísticas do texto e um ranking das palavras mais frequentes.

Durante o processamento, o texto passa por uma etapa de normalização, responsável por converter todas as letras para minúsculas, eliminar sinais de pontuação e separar corretamente as palavras. Dessa forma, diferenças de capitalização e pontuação não influenciam na contagem das ocorrências.

Além das funcionalidades obrigatórias propostas no projeto, foram implementadas funcionalidades adicionais que tornam a ferramenta mais flexível, como a definição da quantidade de palavras exibidas no ranking, a possibilidade de ignorar determinadas palavras durante a análise e a geração de relatórios em arquivos de texto simples ou em formato Markdown.

O desenvolvimento teve como principal objetivo aplicar os conceitos estudados durante a disciplina de Programação Funcional, utilizando funções puras, composição de funções, listas, funções de alta ordem, tipos algébricos e separação entre lógica de processamento e entrada/saída.


# Organização do código

O projeto foi organizado em módulos independentes, cada um responsável por uma parte específica da aplicação.

## `TextAnalysis.Types`

Define os tipos compartilhados entre os módulos do projeto. O tipo `TextStats` armazena as estatísticas do texto e `FrequencyTable` representa a tabela de frequências das palavras.

## `TextAnalysis.Normalize`

Responsável pela normalização do texto, convertendo letras para minúsculas, removendo sinais de pontuação e separando o conteúdo em palavras normalizadas.

## `TextAnalysis.Statistics`

Implementa a função `basicStats`, responsável pelo cálculo da quantidade de linhas, palavras, caracteres e palavras distintas do texto.

## `TextAnalysis.Frequency`

Realiza a contagem das ocorrências das palavras, ordena os resultados por frequência e retorna apenas a quantidade desejada de palavras para o ranking.

## `TextAnalysis.Report`

Gera os relatórios da aplicação, tanto em formato textual para o terminal quanto em formato Markdown para exportação.

## `Main`

Concentra toda a interação com o usuário, realizando a leitura dos argumentos da linha de comando, carregamento dos arquivos, execução do processamento e geração do relatório.

# Principais decisões de implementação

A aplicação foi desenvolvida priorizando o uso de funções puras, deixando as operações de leitura e escrita de arquivos concentradas apenas no módulo `Main`. Essa separação facilita os testes e torna o código mais organizado.

Outra decisão importante foi dividir o processamento em etapas independentes. Primeiro são calculadas as frequências das palavras, depois elas são ordenadas por frequência e, por fim, é selecionada apenas a quantidade desejada para o ranking.

Em caso de empate, as palavras são ordenadas alfabeticamente, garantindo um resultado determinístico. Além disso, foi utilizada composição de funções em diversos pontos da implementação, tornando o código mais declarativo e reduzindo variáveis intermediárias.o.


# Funcionalidades implementadas

## Funcionalidades obrigatórias

* ✔ Leitura de arquivo texto
* ✔ Normalização das palavras
* ✔ Cálculo das estatísticas básicas
* ✔ Contagem das frequências
* ✔ Ordenação das frequências
* ✔ Ranking das palavras mais frequentes
* ✔ Geração do relatório
* ✔ Tratamento básico de erros

## Funcionalidades extras

Além das funcionalidades obrigatórias, foram implementadas as seguintes extensões.

### Seleção da quantidade de palavras

A opção `--top N` permite definir quantas palavras serão exibidas no ranking.

### Ignorar palavras

A opção `--ignore ARQUIVO` permite informar um arquivo contendo palavras que não devem participar da contagem das frequências.

### Geração de relatório em arquivo

A opção `--output ARQUIVO` permite salvar o relatório em um arquivo. Quando o nome possui extensão `.md`, o relatório é gerado automaticamente em formato Markdown; caso contrário, é gerado em texto simples.

### Tratamento de argumentos

Foi implementada uma função responsável por interpretar e validar os argumentos informados na linha de comando, verificando parâmetros inválidos e combinações suportadas.


# Testes

Os testes foram executados utilizando o comando:

```bash
cabal test
```

Os testes fornecidos verificam: 

* normalização de caracteres; 
* normalização de palavras; 
* normalização de textos completos; 
* cálculo das estatísticas; 
* contagem das frequências; 
* ordenação do ranking; 
* seleção das palavras mais frequentes; 
* geração dos relatórios. 

Durante o desenvolvimento, os testes foram executados continuamente para validar cada funcionalidade implementada e garantir que alterações posteriores não introduzissem erros no comportamento esperado.

# Dificuldades encontradas

A principal dificuldade encontrada foi compreender a organização modular proposta pelo projeto e distribuir corretamente as responsabilidades entre os módulos.

Também foi necessário compreender melhor diversos conceitos da programação funcional, principalmente:

* composição de funções;
* funções de alta ordem;
* imutabilidade dos dados;
* utilização de listas para transformação de informações.

Outro desafio foi implementar corretamente o processamento dos argumentos da linha de comando, permitindo diferentes combinações entre as funcionalidades extras sem comprometer a simplicidade do programa.

A implementação da geração de diferentes formatos de relatório também exigiu uma separação clara entre processamento dos dados e apresentação das informações.

# Link do vídeo

https://youtu.be/HDRRLmSU36w
