# Relatório de Estágio Supervisionado — UFAC

Relatório de estágio de **Marcos Vinícius Moraes Costa**, referente ao desenvolvimento de um sistema web para gestão e controle de uso da Sala de Informática da Biblioteca Central da Universidade Federal do Acre (UFAC), sob orientação acadêmica de **Laura Costa Sarkis**.

A organização dos capítulos segue o documento **ModelodeRelatoriodeEstagio_template.docx**, disponibilizado pela UFAC. A composição gráfica utiliza a classe **abnTeX2** e a personalização local `abntex2-UFAC.sty`.

## Arquivos

- `main.tex`: arquivo principal, com capa, folha de rosto, elementos pré-textuais, sumário e referências;
- `pre-textuais.tex`: termo de aprovação, dedicatória, agradecimentos, epígrafe, resumo, abstract, listas de figuras/quadros/tabelas e siglas;
- `capitulos/01-introducao.tex`: problema, objetivos, justificativa, metodologia e organização do estudo;
- `capitulos/02-fundamentacao.tex`: embasamento teórico e referências do projeto acadêmico;
- `capitulos/03-estagio.tex`: instituição, organização de trabalho, atividades e resultados técnicos;
- `capitulos/04-consideracoes.tex`: considerações finais e recomendações;
- `capitulos/apendice-requisitos.tex` e `capitulos/apendice-guia.tex`: requisitos complementares e guia resumido de utilização;
- `referencias_estagio.bib`: obras efetivamente citadas;
- `abntex2-UFAC.sty` e `figuras/exefig.eps`: personalização visual original da UFAC.

O exemplo do estágio de outra organização e seus arquivos compilados antigos foram retirados deste repositório. A manutenção do estilo UFAC não representa aproveitamento daquele conteúdo.

## Compilação

No Overleaf, configure **`main.tex` como arquivo principal** e selecione o compilador **pdfLaTeX**. O projeto utiliza `biblatex-abnt` com Biber para citações e referências, e `epstopdf` para o brasão em EPS. Para suporte às NBR 10520:2023 e NBR 6023:2025, prefira `biblatex-abnt` 5.0 ou superior, que exige `biblatex` 3.22+ e Biber 2.22+. Distribuições TeX Live anteriores podem produzir diferenças na normalização. No Overleaf, selecione uma versão do TeX Live que contenha esses pacotes, quando disponível; se necessário, consulte [a documentação do estilo](https://ctan.org/pkg/biblatex-abnt).

Para compilar localmente em uma instalação LaTeX compatível:

```sh
pdflatex -shell-escape main.tex
biber main
pdflatex -shell-escape main.tex
pdflatex -shell-escape main.tex
```

Alternativamente, o `latexmk` automatiza as passagens do pdfLaTeX e do Biber:

```sh
latexmk -pdf -shell-escape -halt-on-error -interaction=nonstopmode -file-line-error main.tex
```

Para verificar os diagnósticos da última compilação antes da limpeza:

```sh
grep -nEi 'warning|error|undefined|overfull|underfull|fatal' main.log
grep -nEi 'warn|error' main.blg
```

Depois de uma compilação bem-sucedida, `latexmk -c main.tex` remove arquivos auxiliares sem apagar o PDF. Use `latexmk -C main.tex` somente quando desejar também remover o PDF e reconstruí-lo.

### Compatibilidade do template

A classe abnTeX2 é baseada em `memoir`, que já fornece `\newfloat` para definir quadros. Não carregue o pacote `float`, que redefine esse comando com outra sintaxe. Para figuras que devem permanecer no ponto de inserção, utilize uma `minipage` com `\figcaption` (definida por `\newfixedcaption` em `main.tex`). A opção `-halt-on-error` interrompe a compilação diante de erros, evitando tratar um PDF parcial como resultado válido.

A classe abnTeX2 1.9.7 carrega internamente o alias de idioma `brazil`, depreciado nas versões recentes do Babel. O documento já declara `brazilian`; enquanto a classe não for atualizada, o pacote `silence` filtra exclusivamente esse aviso conhecido, sem alterar a língua, a classe instalada ou os demais diagnósticos. Se o pacote estiver ausente no TeX Live oficial, instale-o com `tlmgr install silence` (com privilégios de administrador, se necessário).

A âncora automática de página do Hyperref é desativada somente durante a emissão da capa e reativada antes da folha de rosto. Isso evita a colisão de `page.1` sem alterar o contador das folhas ou desativar os demais links e marcadores.

## Diagramas PlantUML

Com Java, Graphviz e PlantUML disponíveis, execute na raiz (Linux, WSL ou Git Bash):

```sh
# Casos de uso e atividades → figuras/diagramas/
bash scripts/render-diagramas-uml.sh /caminho/plantuml.jar

# Arquitetura e modelo de domínio → figuras/
PLANTUML_JAR=/caminho/plantuml.jar bash scripts/render-diagrams.sh
```

Os três casos de uso e o fluxo de agendamento integram a seção de modelagem. Nove fluxos estão no apêndice. O fluxo 11 fica disponível como fonte histórica. Os comandos preservam as imagens do organograma e da metodologia.

O LaTeX usa os PNGs gerados e exibe marcadores provisórios enquanto faltarem imagens. A [proveniência dos artefatos](docs/diagrams/ORIGEM.md) registra as fontes. Os documentos institucionais estão em `figuras/institucionais/` e o protótipo histórico está em `docs/prototipos/`.

## Fontes do conteúdo

- [Projeto acadêmico de estágio](https://github.com/MarcosVini753/Projeto_Estagio_UFAC)
- [Documentação e implementação do sistema (branch feature/login-cpf-matricula)](https://github.com/MarcosVini753/estagio/tree/feature/login-cpf-matricula)
- Fichas de controle e frequência do estágio supervisionado
- Modelo Word institucional de relatório de estágio

## Pendências para conclusão

1. As capturas dos protótipos e da aplicação, incluindo o relatório mensal, já foram inseridas. Acrescentar exemplo visual de exportação e dos indicadores, se disponível.
2. A [execução de integração contínua consultada](https://github.com/MarcosVini753/estagio/actions/runs/48250518276) foi aprovada: 330 testes do backend sem falhas, um cenário ignorado na suíte padrão e um teste de navegador aprovado separadamente. O relatório relaciona casos selecionados às asserções do código; os logs não fornecem resultados individuais. Avaliar eventual validação com a biblioteca.
3. Confirmar o período formal do estágio, os dados de aprovação e preencher agradecimentos; decidir sobre dedicatória e epígrafe.
4. Resumo e abstract foram revisados; revisar as conclusões após eventual validação institucional.
5. Compilar o PDF e conferir paginação, legibilidade dos diagramas, listas automáticas, referências e normalização.

**Nota de escopo:** a versão analisada possui login local por CPF ou matrícula e senha, com autorização pelo perfil da conta. A integração institucional, o relatório semanal específico e a interface própria do Administrador não estão implementados. Confirmar a data de encerramento formal do estágio antes da entrega definitiva.

## Elementos antes do sumário

O arquivo `pre-textuais.tex` preserva a ordem do modelo Word: termo de aprovação, dedicatória, agradecimentos, epígrafe, resumo, abstract, listas de figuras, quadros e tabelas, além da lista de siglas. Os campos entre colchetes são **placeholders**, não informações definitivas. As listas de ilustrações são geradas pelo LaTeX conforme figuras, quadros e tabelas forem incluídos. Para um quadro, use o ambiente `quadro` com `\\caption{...}`.

A auditoria das referências e das evidências de testes está registrada em [`docs/revisao-referencias-testes.md`](docs/revisao-referencias-testes.md).
