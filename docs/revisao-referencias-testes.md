# Revisão de referências e evidências — 10/12/2026

## Bibliografia

A conferência verificou existência, autoria, título, edição, ano quando explicitamente disponível e pertinência das fontes; não equivale a leitura integral dos livros ou normas de acesso restrito.

| Chave | Fonte de conferência | Resultado |
|---|---|---|
| sommerville2016 | [Pearson, ISBN 9781292096148](https://www.pearson.com/en-gb/subject-catalog/p/software-engineering-global-edition/P200000005464/9781292096148) | Edição global 10, publicação indicada em 2016. |
| barbosaSilva2010 | [Catálogo PUC-Rio](https://www.inf.puc-rio.br/~inf1403/docs/FichaDBD.pdf) e [acervo UDESC](https://pergamumweb.udesc.br/acervo/108953) | Autoria, título, Elsevier, 2010, ISBN confirmados. |
| silberschatz2020 | [Editora McGraw-Hill](https://www.mheducation.com/highered/product/Database-System-Concepts-Silberschatz.html?viewOption=student) e [site dos autores](https://www.db-book.com/) | ISBN 9780078022159, 7ª edição, lançada em 2019, copyright 2020. Usado o ano editorial 2020 e o nome Abraham Silberschatz. |
| emag2014 | [Portal oficial](https://emag.governoeletronico.gov.br/) | Versão 3.1, abril de 2014; URL oficial direta. |
| wcag22_2024 | [W3C](https://www.w3.org/TR/2024/REC-WCAG22-20241212/) | Versão de 12/12/2024, republicação com erratas. |
| ufacBiblioteca | [UFAC](https://www2.ufac.br/biblioteca/sobre) | Registro indexado publicado em 27/03/2019 confirma histórico; abertura direta indisponível na consulta. |
| brasilLGPD2018 | [Planalto](https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709compilado.htm), [Senado](https://legis.senado.gov.br/norma/27457334) | Lei, data e publicação no DOU confirmadas; princípios do art. 6. |
| djangoDocs, drfDocs, htmxDocs, alpineDocs, tailwindDocs, postgresql17 | URLs oficiais do BibTeX, consultadas em 10/12/2026 | Conteúdo pertinente; datas de publicação individuais não identificadas. Não converter data de acesso em ano de publicação. Conferir renderização de referências sem data no estilo ABNT. |
| ufacOrganograma2023 | [Portal da Transparência](https://www.ufac.br/transparencia/sobre/institucional/CapturadeTela20230209as10.14.24.png/view) | Página institucional localizada; data indicada no registro original. |
| iso29148_2018 | [ISO](https://www.iso.org/standard/72089.html) | Título e edição confirmados no catálogo; não se pressupõe consulta integral à norma. |
| omgUml2017 | [OMG](https://www.omg.org/spec/UML/2.5.1) | Versão 2.5.1, dezembro de 2017. |
| chaconStraub2014 | [Apress/Springer](https://link.springer.com/book/10.1007/978-1-4842-0076-6), [Git](https://git-scm.com/book/en/v2) | Nova fonte para controle de versões. |
| fowlerCI2024 | [Martin Fowler](https://martinfowler.com/articles/continuousIntegration.html) | Nova fonte para integração contínua, versão de 18/01/2024. |
| postgresql17Ranges | [PostgreSQL](https://www.postgresql.org/docs/17/rangetypes.html) | Nova fonte sobre intervalos e restrições de exclusão. |

## Integração contínua e testes

- [Execução do sistema](https://github.com/MarcosVini753/estagio/actions/runs/48250518276), commit `37c35df0eb92c88041ffc81fbf4b56c3fe2384ab`: todos os três jobs aprovados em 09/12/2026. Log: `Ran 331 tests`, `OK (skipped=1)`; job de navegador: `Ran 1 test`, sucesso. O teste de navegador usa condição RUN_FRONTEND_E2E e é executado separadamente.
- [Execução do relatório](https://github.com/MarcosVini753/relatorio_estagio/actions/runs/48246799623): renderização de diagramas aprovada. Não é uma compilação PDF. Não houve necessidade de alterar o código da aplicação ou desativar testes.
- Casos selecionados no [commit avaliado](https://github.com/MarcosVini753/estagio/tree/37c35df0eb92c88041ffc81fbf4b56c3fe2384ab/backend/apps):
  - operations/tests/test_reservation_concurrency.py: test_concurrent_attempts_do_not_confirm_two_conflicting_reservations.
  - operations/tests/test_usage_sessions_api.py: test_switch_preserves_session_and_increments_allocation_sequence; test_finish_closes_current_allocation_and_rejects_duplicate.
  - access/tests/test_auth_api.py: test_login_accepts_masked_or_unmasked_cpf_and_matricula.
  - reports/test_monthly.py: test_monthly_report_aggregates_operational_data.
  - reports/test_reports.py: test_monitor_cannot_read_or_export_reports; test_each_report_exports_csv_with_a_predictable_filename; test_xlsx_and_pdf_are_real_documents.
- Os resultados descritos combinam as asserções dos testes com a aprovação agregada da suíte; não constituem uma nova execução individual nem uma avaliação com usuários.
- Pendente: compilar o relatório atualizado, conferir PDF e referências renderizadas, confirmar período formal de estágio, eventual validação institucional e exemplos visuais de exportações.
