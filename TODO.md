---
# vim: set spell spelllang=pt_br sw=4:
---

# TODO

- Usar o mesmo esquema de cores do sgleam playground (e visual studio)?

- Colocar aviso que o arquivo deve ser visualizado como PDF

- Remover os últimos arquivo .rkt

- Colocar o nome do arquivo com a solução nos exercícios (nomear cada exercício?)

- Colocar seções nos slides

- Apresentar a receita de projeto de forma diferente (https://course.ccs.neu.edu/cs5010sp15/recipe.html)

- Agregar todas as referências em um arquivo e fazer citações

- Evitar copiar e colar. Tentar usar \only

- Revisar os exemplos de todas as funções recursivas dos capítulos de recursão estrutural (06 a 10): os exemplos devem incluir a entrada da chamada recursiva de algum caso geral (resto da lista, `n - 1`, subárvores, restos no processamento simultâneo, subproblema gerado na recursão generativa)

- Adicionar um capítulo sobre "padrões de projeto"

    - tente criar funções total

    - aplicação parcial

    - continuação

    - encadeamento de continuação (and_then)

- Ler/buscar inspiração para enfatizar o projeto pela saída (um caso por forma de resposta, com a sua condição, possivelmente composta), em vez da árvore de decisões aninhadas (ver TODO no capítulo 04). O HtDP não explora isso (o `cond` segue os dados de entrada, §4.6). Referências (citadas de memória, conferir):

    - Gries, *The Science of Programming* (1981): desenvolvimento de comandos alternativos a partir da pós-condição; escolhe uma resposta e deriva a guarda em que ela é correta (exemplo do `max`)

    - Dijkstra, *A Discipline of Programming* (1976): comandos com guardas

    - Jackson, *Principles of Program Design* (1975), Jackson Structured Programming: estrutura do programa a partir das estruturas da entrada e da saída (*structure clash*)

    - Warnier, *Logical Construction of Programs*, e Orr (método Warnier-Orr): projeto orientado pela saída

    - Tabelas de decisão: cada resultado associado à combinação de condições que o produz

    - Fowler, *Refactoring*: *Consolidate Conditional Expression* e *Replace Nested Conditional with Guard Clauses*

Adicionar material sobre lambda calculo https://www.ics.uci.edu/~lopes/teaching/inf212W12/readings/lambda-calculus-handout.pdf


# Vantagens e desvantagens baseado no vídeo Richard Feldman 

Aspectos subjetivos

- simples
- elegante
- facilidade em raciocinar sobre

Aspectos concretos

Desempenho
    - cache (memorização)
    - pré-computação
    - paralelização

Desenvolvimento
    - teste
    - revisão
    - depuração

Ecossistema
    - Estilo programação funcional
    - Linguagem de programação funcional
