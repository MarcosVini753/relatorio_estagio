# Relatório de Estágio Supervisionado — UFAC

Relatório de estágio de **Marcos Vinícius Moraes Costa**, referente ao desenvolvimento de um sistema web para gestão e controle de uso da Sala de Informática da Biblioteca Central da Universidade Federal do Acre (UFAC), sob orientação acadêmica de **Laura Costa Sarkis**.

A organização dos capítulos segue o documento **ModelodeRelatoriodeEstagio_template.docx**, disponibilizado pela UFAC. A composição gráfica utiliza a classe **abnTeX2** e a personalização local `abntex2-UFAC.sty`.

## Arquivos

- `main.tex`: arquivo principal, com capa, folha de rosto, elementos pré-textuais, sumário e referências;
- `pre-textuais.tex`: termo de aprovação, dedicatória, agradecimentos, epígrafe, resumo, abstract, listas de figuras/quadros/tabelas e siglas;
- `capitulos/01-introducao.tex`: problema, objetivos, justificativa, metodologia e organização do estudo;
- `capitulos/02-fundamentacao.tex`: embasamento teórico e referências do projeto acadêmico;
- `capitulos/03-estagio.tex`: instituição, organização de trabalho, atividades e resultados técnicos;
- `capitulos/04-consideracoes.tex`: estrutura provisória do capítulo de conclusão;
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

## Fontes do conteúdo

- [Projeto acadêmico de estágio](https://github.com/MarcosVini753/Projeto_Estagio_UFAC)
- [Documentação e implementação do sistema (branch feature/login-cpf-matricula)](https://github.com/MarcosVini753/estagio/tree/feature/login-cpf-matricula)
- Fichas de controle e frequência do estágio supervisionado
- Modelo Word institucional de relatório de estágio

## Pendências para conclusão

1. Confirmar dados institucionais e eventual organograma oficial com a supervisão.
2. Inserir capturas de tela reais, diagramas selecionados e fontes das ilustrações.
3. Conferir evidências de testes e de validação com a biblioteca; não presumir implantação em produção.
4. Completar o capítulo de considerações finais e recomendações, os apêndices e anexos provisórios.
5. Preencher os placeholders de aprovação (data e banca), dedicatória, agradecimentos, epígrafe, resumo, abstract e palavras-chave em `pre-textuais.tex`.
6. Revisar as listas automáticas de figuras, quadros e tabelas quando houver elementos com legendas nos capítulos.

**Nota de escopo:** a versão analisada possui login local por CPF ou matrícula e senha, com autorização pelo perfil da conta. A integração institucional, o relatório semanal específico e a interface própria do Administrador não estão implementados. O commit que substituiu a seleção de perfil foi registrado em 29/09/2026 (`c13e167`). Confirmar a data de encerramento formal do estágio antes da entrega definitiva.

## Elementos antes do sumário

O arquivo `pre-textuais.tex` preserva a ordem do modelo Word: termo de aprovação, dedicatória, agradecimentos, epígrafe, resumo, abstract, listas de figuras, quadros e tabelas, além da lista de siglas. Os campos entre colchetes são **placeholders**, não informações definitivas. As listas de ilustrações são geradas pelo LaTeX conforme figuras, quadros e tabelas forem incluídos. Para um quadro, use o ambiente `quadro` com `\\caption{...}`.
