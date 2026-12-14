# ViralGraph Stress Scenarios

Repositório executável para comparar duas composições de backend sob cenários de carga que simulam viralização em redes sociais.

- `backends/laravel-sync`: Laravel, PHP-FPM e MySQL, com persistência síncrona.
- `backends/hyperf-async`: Hyperf/Swoole, RabbitMQ e Neo4j, com processamento orientado a eventos.
- `code/dataset`: gerador determinístico da massa sintética.
- `code/k6`: cenários e testes do k6.
- `scripts`: preparação, restauração e execução das baterias.

Este repositório não contém frontend, artigo acadêmico, PDFs, resultados coletados, infraestrutura Azure ou painéis de observabilidade.

## Requisitos

- Docker Engine com Docker Compose;
- k6 2.3.0 ou compatível;
- Python 3.11 ou superior;
- Bash, `jq`, `bc`, `gzip` e `tar`.

Instale as dependências PHP com Composer antes da primeira execução, se as imagens não forem construídas pelo Docker:

```bash
composer install --working-dir backends/laravel-sync
composer install --working-dir backends/hyperf-async
```

## Preparar a massa e os snapshots

A preparação cria dados sintéticos determinísticos com seed 42 e snapshots independentes para MySQL e Neo4j. Os snapshots e resultados ficam em caminhos ignorados pelo Git.

```bash
make dataset
make snapshot-sync
make snapshot-async
```

## Executar cenários

Cada alvo restaura o snapshot limpo antes da carga.

```bash
# Busca de perfil, somente leitura
make baseline-smoke-sync
make baseline-smoke-async

# Viralização orgânica, sem celebridades
make organic-sync
make organic-async

# Pico de viralização com ações de celebridades
make viral-peak-sync
make viral-peak-async
```

Use `MODE=tcc` para as durações de coleta estendida:

```bash
MODE=tcc make viral-peak-async
```

Para executar a bateria de repetições estatísticas:

```bash
MODE=smoke REPS=3 bash scripts/run_tcc_suite.sh
```

## Testes locais

```bash
python3 -m unittest discover -s code/k6/tests -v
```

## Documentação operacional

- [Cenários de teste](code/docs/cenarios.md)
- [Viralização](code/docs/viralizacao.md)
- [Busca de perfil](code/docs/baseline-user-lookup.md)
- [Contrato HTTP](code/docs/contrato-api.md)
