# Trabalho — modelo LNCS (Springer)

> Modelo base retirado de: [Regular Research Track (WER-RT)](https://organizacaower.github.io/WER2026/pt/track-regular.html) > Orientações para submissão > [LNCS](https://link.springer.com/series/558/information-for-authors-and-editors) > [LaTeX2e Proceedings Template (ZIP)](https://cms-resources.apps.public.k8s.springernature.io/springer-cms/rest/v1/content/27851904/data/LaTeX2e%20Proceedings%20Template%20ZIP).

Repositório para escrever um artigo no formato **LNCS (Lecture Notes in Computer Science)**, da Springer. O documento principal é o `main.tex`; o texto é dividido em arquivos dentro de `sections/`.

## Estrutura

| Arquivo / pasta             | Função                                                                               |
| --------------------------- | ------------------------------------------------------------------------------------ |
| `main.tex`                  | Documento principal: preâmbulo, título, abstract, `\input` das seções e bibliografia |
| `authors.tex`               | Autores, afiliações, e-mails e ORCID                                                 |
| `sections/*.tex`            | Conteúdo do artigo, uma seção por arquivo                                            |
| `references.bib`            | Base de referências no formato BibTeX                                                |
| `figures/`                  | Figuras do artigo (ex.: `fig1.eps`)                                                  |
| `llncs.cls`                 | Classe LaTeX da LNCS (não editar)                                                    |
| `splncs04.bst`              | Estilo BibTeX da LNCS (não editar)                                                   |
| `llncsdoc.pdf`              | Documentação oficial da classe                                                       |
| `readme.txt`, `history.txt` | Documentação original do pacote LNCS                                                 |

## Requisitos

- Distribuição LaTeX com `pdflatex` e `bibtex` (MiKTeX, TeX Live ou MacTeX).
- `latexmk` (já vem nas distribuições acima) — recomendado.
- Editor com suporte a LaTeX (VS Code + LaTeX Workshop, TeXstudio, Overleaf etc.).

## Ambiente local recomendado

Para compilar e editar o repositório localmente:

- **[MiKTeX](https://miktex.org/)** — distribuição LaTeX para Windows que fornece `pdflatex`, `bibtex` e `latexmk`. Instala pacotes sob demanda. Durante a instalação, deixe habilitada a opção de instalar pacotes automaticamente.
- **[LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop)** — extensão do VS Code para compilar, visualizar o PDF, navegar pelo código e mostrar erros. Já usa `latexmk` por padrão, o mesmo comando descrito abaixo.
- **[LaTeX language support](https://marketplace.visualstudio.com/items?itemName=torn4dom4n.latex-support)** — realce de sintaxe, snippets e suporte à linguagem LaTeX no VS Code.

Passos:

1. Instale o MiKTeX.
2. No VS Code, instale as duas extensões (painel *Extensions* → buscar pelo nome ou abrir os links acima).
3. Abra a pasta do repositório no VS Code e edite `main.tex`.
4. Compile com `Ctrl+Alt+B` (LaTeX Workshop) ou pelo comando `latexmk -pdf main.tex` no terminal. O PDF abre na aba lateral com `Ctrl+Alt+V`.

## Pacotes necessários

Todos os pacotes abaixo vêm em uma instalação completa de TeX Live/MiKTeX. O MiKTeX instala automaticamente o que faltar; no TeX Live, use `tlmgr install <pacote>`.

Carregados diretamente em `main.tex`:

| Pacote                       | Para quê                                                        |
| ---------------------------- | --------------------------------------------------------------- |
| `llncs` (local, `llncs.cls`) | Classe do documento no formato LNCS                             |
| `fontenc` (`T1`)             | Codificação de fonte T1, exigida pela Springer                  |
| `amsmath`                    | Ambientes e comandos matemáticos; deve vir antes de `newtxmath` |
| `newtxtext`                  | Fonte Times Roman para o texto                                  |
| `newtxmath` (`varvw`)        | Fonte matemática compatível com Times                           |
| `graphicx`                   | Inclusão de figuras (`\includegraphics`)                        |

Carregados automaticamente pela classe `llncs` (não precisa declarar):

| Pacote     | Para quê                                  |
| ---------- | ----------------------------------------- |
| `article`  | Classe base                               |
| `multicol` | Listas de participantes e índice          |
| `aliascnt` | Contadores de teoremas e ambientes afins  |

Também são usados:

- **BibTeX** com o estilo `splncs04.bst` (local) para a bibliografia.
- `DescriptionTexts.txt`, gerado pela classe a partir dos comandos `\Description` das figuras.

Opcional, já comentado no preâmbulo de `main.tex`:

- `hyperref` + `color` — para URLs em azul e links clicáveis no PDF.

Exemplo para habilitar hiperlinks azuis, sem caixas ao redor. Coloque no preâmbulo de `main.tex`, depois de `graphicx` e antes de `\begin{document}` (`hyperref` deve ser um dos últimos pacotes):

```latex
\usepackage{color}
\renewcommand\UrlFont{\color{blue}\rmfamily}
\urlstyle{rm}
\usepackage[colorlinks=true,
            linkcolor=blue,
            urlcolor=blue,
            citecolor=blue]{hyperref}
```

Com isso, referências internas (`\ref`), citações (`\cite`) e URLs ficam clicáveis e em azul. Para desligar as caixas, `colorlinks=true` é essencial; para voltar ao padrão, comente o bloco.

## Compilar

Na raiz do repositório:

```bash
latexmk -pdf main.tex
```

O PDF gerado é `main.pdf`. O `latexmk` roda `pdflatex` e `bibtex` quantas vezes forem necessárias, inclusive para resolver referências cruzadas.

Sem `latexmk`, a sequência manual é:

```bash
pdflatex main.tex
bibtex main
pdflatex main.tex
pdflatex main.tex
```

Limpar arquivos auxiliares:

```bash
latexmk -C main.tex
```

> Use sempre `main.tex` como arquivo raiz. Os arquivos em `sections/` e `authors.tex` já apontam para ele pela diretiva `% !TEX root`.

## Gerar pacote para o Overleaf

O script `make-overleaf-zip.bat` monta um `overleaf.zip` limpo, só com os arquivos necessários para compilar no Overleaf:

```bat
.\make-overleaf-zip.bat
```

Incluídos: `main.tex`, `authors.tex`, `sections/`, `references.bib`, `figures/`, `llncs.cls`, `splncs04.bst` e `README.md`.

Ficam de fora os artefatos gerados (`main.aux`, `.bbl`, `.blg`, `.fls`, `.fdb_latexmk`, `.log`, `.synctex.gz`, `main.pdf`, `fig1-eps-converted-to.pdf`, `DescriptionTexts.txt`) e os arquivos do pacote LNCS não usados na compilação (`llncsdoc.pdf`, `readme.txt`, `history.txt`).

No Overleaf, use **New Project → Upload Project**, envie o zip e confirme `main.tex` como *Main document*. Rode o script de novo depois de mudanças. O `overleaf.zip` está no `.gitignore`.

Requer Windows 10 (1803+) ou mais recente, pelo `tar` nativo. Nada de Linux/macOS é necessário.

## Título, autores e abstract

Tudo fica em `main.tex`, exceto os autores:

- **Título:** linha `\title{...}`.
- **Título curto (running head):** descomente `\titlerunning{...}` se o título for longo.
- **Abstract e palavras-chave:** ambiente `abstract` e comando `\keywords{...}`.
- **Autores:** edite `authors.tex` (`\author`, `\institute`, `\authorrunning`). Remova os exemplos e preencha com os dados reais.
- **Agradecimentos e conflito de interesses:** ambiente `credits` no fim de `main.tex`.

## Adicionar uma seção

1. Crie o arquivo em `sections/`, seguindo a numeração. Exemplo: `sections/02-metodologia.tex`.

2. Comece o arquivo com a diretiva de raiz e o comando de seção:

   ```latex
   % !TEX root = ../main.tex
   \section{Metodologia}
   ```

   Use `\subsection{...}` para o segundo nível. A LNCS numera apenas dois níveis; níveis mais baixos (`\subsubsection`, `\paragraph`) ficam como títulos no corpo do texto.

3. Registre o arquivo em `main.tex`, na ordem desejada:

   ```latex
   \input{sections/01-introducao}
   \input{sections/02-metodologia}
   ```

Não inclua a extensão `.tex` no `\input`.

## Adicionar referências

1. Crie a entrada em `references.bib`. Exemplo de artigo:

   ```bibtex
   @article{sobrenome2024,
     author  = {Sobrenome, Nome and Outro, Autor},
     title   = {Título do artigo},
     journal = {Nome do Periódico},
     volume  = {10},
     number  = {2},
     pages   = {1--15},
     year    = {2024},
     doi     = {10.xxxx/xxxxx}
   }
   ```

   A chave (`sobrenome2024`) é o que você usa nas citações.

2. Cite no texto:

   ```latex
   \cite{sobrenome2024}
   \cite{ref_article1,ref_book1}
   ```

3. Recompile com `latexmk -pdf main.tex` (ou rode `bibtex main` + `pdflatex` duas vezes).

Observações:

- O estilo é `splncs04` (ordenado alfabeticamente), já configurado em `main.tex`.
- Só entram no PDF as referências efetivamente citadas.
- Remova as entradas de exemplo (`ref_article1`, `ref_lncs1`, `ref_book1`, `ref_proc1`, `ref_url1`) quando não forem mais usadas.
- Para páginas web, use `@misc` com `howpublished = {\url{...}}` e `note = {Acesso em ...}`.

## Figuras e tabelas

Figura:

```latex
\begin{figure}
    \centering
    \includegraphics[width=\textwidth]{minha-figura.eps}
    \Description{Descrição alternativa da figura.}
    \caption{Legenda da figura.}
    \label{fig:minha}
\end{figure}
```

Referencie com `Fig.~\ref{fig:minha}`. Prefira figuras vetoriais (EPS ou PDF); evite imagens rasterizadas para diagramas. Coloque os arquivos em `figures/` e passe só o nome no `\includegraphics` — o `main.tex` já define `\graphicspath{{figures/}}`.

Tabela: legenda **acima** da tabela e `\label` logo após o `\caption`. Veja o exemplo em `sections/01-introducao.tex`.

## Equações, teoremas e outros ambientes

- Equações: `\begin{equation} ... \end{equation}`.
- Ambientes prontos da classe: `theorem`, `proof`, `definition`, `lemma`, `proposition`, `corollary`, `remark`, `example`.
- Exemplos de todos eles estão em `sections/01-introducao.tex`.

## Dicas

- **Referência indefinida (`??`):** rode a compilação de novo; é normal na primeira passagem.
- **Acentos e caracteres:** salve todos os `.tex` em UTF-8.
- **Overleaf:** envie o conteúdo do repositório, defina `main.tex` como *Main document* e mantenha `llncs.cls` e `splncs04.bst` na raiz.
- **Não renomeie** `main.tex`, `llncs.cls` nem `splncs04.bst`: a classe e o estilo são referenciados por nome.
- **Não edite** `llncs.cls` e `splncs04.bst`; personalize o formato apenas pelo preâmbulo de `main.tex`.

## Formato LNCS

O texto deve seguir o padrão da Springer: no máximo quatro níveis de título, abstract de 150 à 250 palavras, legendas de tabela acima e de figura abaixo, citações entre colchetes. A documentação completa está em `llncsdoc.pdf`.
