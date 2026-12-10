---
type: Guia
title: BrLaw no LeanDRO
description: Integração do retrato do Código Civil com uma camada de efeitos jurídicos separada.
timestamp: 2026-12-10T04:49:24-04:00
---

# BrLaw no LeanDRO

## O que entra

O Lake importa [Lean Brazilian Civil Code](https://github.com/renoirvieir4/lean-brazilian-civil-code/tree/ce16e739e439e5550ac527cfebf26cc8c0b99098) como dependência Git fixada. O pacote fornece o Código Civil compilado, referências, regras tipadas e modelos Lean. O primeiro recorte integrado importa diretamente os dispositivos gerados em `BrLaw.Code.A19` e adapta duas funções puras de `BrLaw.Logic.Succession`, com testes paramétricos próprios. Não importa o módulo de sucessão inteiro: ele traz módulos legados com avisos de depreciação no Lean 4.34. Assim, os portões estritos do LeanDRO continuam inalterados. Não incorporamos o buscador, os PDFs, o pipeline de coleta ou o projeto de reforma legislativa ao LeanDRO, nem promovemos automaticamente o catálogo de achados a erros jurídicos.

A dependência substitui copiar ou manter um fork do acervo. O primeiro build requer Git e acesso ao repositório fixado; não introduz Mathlib. O upstream fixa Lean 4.23.0; o workspace usa o toolchain já fixado pelo LeanDRO, sem rebaixá-lo.

## Licença e proveniência

- Código e documentação upstream sob MIT. O aviso dos autores e a licença integral estão em `THIRD-PARTY-BrLaw-LICENSE`; a licença do LeanDRO não foi alterada. Preserve os avisos ao redistribuir cópias substanciais.
- [Texto compilado da Lei 10.406/2002 no Planalto](https://www.planalto.gov.br/ccivil_03/leis/2002/l10406compilada.htm). A captura usada pelo upstream tem SHA-256 `c7155168530f44d559ec668650ad9c7c62bb53d0acfce41c62b83446fdee6613`. É o hash do HTML capturado pelo upstream, não do texto normalizado nem de uma consulta atual feita pelo LeanDRO. O texto oficial tem tratamento distinto do código que o organiza (Lei 9.610/1998, art. 8º, IV).
- A ponte registra revisão, artigo, unidade, palavras, estado impresso e notas da compilação. Não cria um `Temporal.Version` com datas desconhecidas e não se apresenta como fonte oficial ou release do Leizilla.

## Como o mesmo dispositivo pode dar duas respostas distintas

| Pergunta | Resposta do recorte |
| --- | --- |
| O art. 1.790 consta no retrato como não revogado/vetado? | Sim; o campo de compilação upstream é `inForce`, e a nota já remete ao RE 878.694. A ponte mantém os dois dados. |
| As duas leituras históricas do inciso IV dão sempre o mesmo quinhão? | Não. O cálculo depende de qual leitura foi escolhida; o adaptador exige nomeá-la. |
| O que vale em caso sujeito à tese do [Tema 809](https://portal.stf.jus.br/jurisprudenciaRepercussao/tema.asp?num=809)? | O regime do art. 1.829 também alcança a união estável. Isso decorre do STF, não do rótulo no retrato. |
| E se o marco da modulação estiver comprovadamente consumado ou não houver prova sobre ele? | O recorte distingue partilha fora do alcance da tese por modulação de evidência insuficiente; nunca retorna aplicação automática do art. 1.790. |

No [RE 878.694](https://portal.stf.jus.br/processos/detalhe.asp?incidente=4744004), a [modulação](https://portal.stf.jus.br/constituicao-supremo/artigo.asp?abrirArtigo=226&abrirBase=CF) distingue trânsito em julgado da partilha judicial e lavratura de escritura pública na extrajudicial. A entrada do módulo é evidência sobre o estado **no marco relevante**, não sobre o estado de hoje. Ele não fixa sozinho o marco, não resolve acordos anteriores pendentes de homologação, não apura quinhões concretos e não substitui revisão jurídica.

Ao atualizar a revisão: confira a licença e o hash da captura, compare os módulos efetivamente usados, rode `lake update` e `uv run scripts/verify.py` e revise mudanças semânticas separadamente das mudanças de compilação.
