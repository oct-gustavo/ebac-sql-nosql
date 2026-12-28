# Validação das consultas SQL e NoSQL

**14 de 14 consultas aprovadas** em 28/12/2026. Os resultados conferem com o README da [versão testada na branch `main`](https://github.com/oct-gustavo/ebac-sql-nosql/tree/b3f7460f518f64177fa5b898c245c987b618f74f).

Cada linha das tabelas compara a quantidade de resultados retornados no exercício 1 com o valor informado pelo contador do exercício 2. Os testes usaram os clientes `mysql` e `mongosh` em dois servidores isolados no Docker.

## MySQL 8.4.13 · Sakila

Foram carregados o esquema e os dados do [Sakila](https://github.com/sakiladb/mysql/tree/159ed9a5617a1005bfa747e2427f5e394284a7a9). O servidor executou as consultas com `ONLY_FULL_GROUP_BY` ativo.

| Item | Busca | Linhas | Contador |
| --- | --- | ---: | ---: |
| 1 | Filmes e categorias | 1.000 | 1.000 |
| 2 | Todos os atores | 200 | 200 |
| 3 | Atores em filmes com mais de 120 minutos | 200 | 200 |

A conferência das 5.462 participações confirmou as quantidades por ator e a ordenação decrescente das duas listas. Todos os atores participaram de pelo menos um filme com mais de 120 minutos. O filtro excluiu as 52 participações nos nove filmes de exatamente 120 minutos.

Gina Degeneres ficou em primeiro lugar na lista geral com 42 filmes. Matthew Carrey liderou a lista filtrada com 22.

## MongoDB 9.0.8 · Coleção books

A importação do [arquivo da EBAC](https://github.com/EBAC-QE/arquivos-exemplos/blob/main/books.json) carregou 431 documentos sem erros. A verificação comparou os campos e valores retornados com os registros originais.

| Item | Busca | Documentos | Contador |
| --- | --- | ---: | ---: |
| 1 | Status diferente de PUBLISH e menos de 300 páginas | 64 | 64 |
| 2 | MongoDB e SQL Server no mesmo título | 0 | 0 |
| 3 | ISBN iniciado por 18 | 47 | 47 |
| 4 | Java ou Mobile como palavra inteira na descrição, ignorando maiúsculas e minúsculas | 111 | 111 |

O zero no item 2 corresponde aos dados da coleção. As duas consultas adicionais do README também foram executadas. Ao aceitar qualquer um dos termos no título, a listagem e o contador retornaram 10 documentos.
