# Consultas SQL e NoSQL | EBAC QA

O exercício 1 lista os registros e o exercício 2 conta as linhas ou documentos de cada busca. A numeração é a mesma nos dois arquivos de cada pasta.

[Relatório de validação das 14 consultas no MySQL e no MongoDB](Validacao-SQL-NoSQL.md)

## SQL · MySQL e Sakila

[Consultas](SQL/exercicio_1.sql) · [Contagens](SQL/exercicio_2.sql) · [Exemplos da EBAC](https://github.com/EBAC-QE/ebac-sample-queries)

Com o banco [Sakila](https://github.com/sakiladb/mysql) carregado no MySQL, execute os arquivos no MySQL Workbench. Ambos selecionam o banco com `USE sakila`.

| Item | Resultado | Registros |
| --- | --- | ---: |
| 1 | Filmes com suas categorias | 1.000 |
| 2 | Atores e quantidade de filmes por ator | 200 |
| 3 | Atores e quantidade de filmes com mais de 120 minutos por ator | 200 |

Os dois últimos itens retornam 200 atores porque todos participaram de pelo menos um filme com mais de duas horas. O filtro muda a quantidade de filmes de cada ator e a ordem da lista. Gina Degeneres lidera a lista geral com 42 filmes. Matthew Carrey lidera a terceira com 22.

## NoSQL · MongoDB

[Consultas](NoSQL/exercicio_1.nosql) · [Contagens](NoSQL/exercicio_2.nosql) · [books.json da EBAC](https://github.com/EBAC-QE/arquivos-exemplos/blob/main/books.json)

Importe o arquivo `books.json` na coleção `books`. Selecione o banco que contém a coleção e execute cada comando separadamente no `mongosh` ou no shell do MongoDB Compass.

| Item | Filtro | Documentos |
| --- | --- | ---: |
| 1 | Status diferente de `PUBLISH` e menos de 300 páginas | 64 |
| 2 | MongoDB e SQL Server no mesmo título | 0 |
| 3 | ISBN iniciado por 18 | 47 |
| 4 | Java ou Mobile como palavra inteira na descrição, sem diferenciar maiúsculas de minúsculas | 111 |

No item 2, nenhum dos 431 documentos contém os dois termos no título. Para comparar, a busca por **pelo menos um** dos termos retorna 10 documentos.

```javascript
db.books.find({ title: /MongoDB|SQL Server/i }, { _id: 0, title: 1 });
db.books.countDocuments({ title: /MongoDB|SQL Server/i });
```

No item 4, os limites de palavra (`\b`) evitam que uma descrição com apenas “JavaScript” ou “JavaServer” seja incluída como resultado de “Java”.
