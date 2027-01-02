# topGO

Use topGO in R to analyze Gene Ontology terms and draw graphs from gene mappings and scores.

topGO is developed by the [topGO project](https://bioconductor.org/packages/topGO/). [TAFFISH](https://taffish.com) maintains this package and its container images.

> If you find TAFFISH useful in your research, please [cite our paper](https://doi.org/10.1093/bioinformatics/btag825).

**TAFFISH Tool** · `topgo` · `2.66.0-r1`

📖 **Usage guide** — See how to install and use this version on [TAFFISH Hub](https://taffish.github.io/en/apps/topgo/2.66.0-r1/).\
📦 **Container images** — Available on [Docker Hub](https://hub.docker.com/r/taffish/topgo) and [GHCR](https://github.com/taffish/topgo/pkgs/container/topgo).

**[Installation](#installation) · [Quick Start](#quick-start) · [Usage](#usage) · [Inputs and Outputs](#inputs-and-outputs) · [Technical Details](#technical-details) · [Citation](#license-and-citation)**

## What's Included

**R 4.6.2 and Bioconductor 3.24** include topGO 2.66.0 and GO.db 3.24.0. Choose `Rscript` before a script path or use `R` for the console. Load the package with `library(topGO)`. The capitalization matters.

| Purpose | Packages and versions |
| --- | --- |
| Ontology and annotation | `topGO 2.66.0` · `GO.db 3.24.0` · `AnnotationDbi 1.75.2` |
| Graphs and sparse matrices | `graph 1.92.0` · `Rgraphviz 2.58.0` · `SparseM 1.84-2` · `Matrix 1.7-6` |
| Supporting libraries | `Biobase 2.74.0` · `BiocGenerics 0.60.0` · `BiocManager 1.30.27` |

Supply your own gene annotations. Organism-specific annotation packages are separate. The overview in the upstream help still lists 1.0. Check `packageVersion("topGO")` for the installed version.

**Other installed R packages**

- **A–C** — `askpass 1.2.1`, `base 4.6.2`, `base64enc 0.1-6`, `BiocBaseUtils 1.16.0`, `BiocVersion 3.24.0`, `Biostrings 2.82.0`, `bit 4.6.0`, `bit64 4.8.6`, `blob 1.3.0`, `boot 1.3-32`, `brew 1.0-10`, `brio 1.1.5`, `bslib 0.12.0`, `cachem 1.1.0`, `callr 3.8.0`, `class 7.3-24`, `cli 3.6.6`, `clipr 0.8.1`, `cluster 2.1.8.3`, `codetools 0.2-20`, `commonmark 2.0.0`, `compiler 4.6.2`, `cpp11 0.5.5`, `crayon 1.5.3`, `credentials 2.0.3`, `curl 8.2.0`.
- **D–H** — `datasets 4.6.2`, `DBI 1.3.0`, `desc 1.4.3`, `devtools 2.5.2`, `diffobj 0.3.10`, `digest 0.6.39`, `docopt 0.7.2`, `downlit 0.4.5`, `ellipsis 0.3.3`, `evaluate 1.0.5`, `fansi 1.0.7`, `fastmap 1.2.0`, `fontawesome 0.5.3`, `foreign 0.8-92`, `fs 2.1.0`, `generics 0.1.4`, `gert 2.5.0`, `gh 1.6.1`, `gitcreds 0.1.2`, `glue 1.8.1`, `graphics 4.6.2`, `grDevices 4.6.2`, `grid 4.6.2`, `highr 0.12`, `htmltools 0.5.9`, `htmlwidgets 1.6.4`, `httpuv 1.6.17`, `httr 1.4.9`, `httr2 1.3.0`.
- **I–P** — `ini 0.3.1`, `IRanges 2.48.0`, `jquerylib 0.1.4`, `jsonlite 2.0.0`, `KEGGREST 1.54.0`, `KernSmooth 2.23-27`, `knitr 1.52`, `later 1.4.8`, `lattice 0.23-1`, `lifecycle 1.0.5`, `littler 0.3.24`, `magrittr 2.0.5`, `MASS 7.3-66`, `matrixStats 1.5.0`, `memoise 2.0.1`, `methods 4.6.2`, `mgcv 1.9-5`, `mime 0.13`, `miniUI 0.1.2`, `nlme 3.1-172`, `nnet 7.3-21`, `openssl 2.6.0`, `otel 0.3.0`, `pak 0.11.2`, `parallel 4.6.2`, `pillar 1.11.1`, `pkgbuild 1.4.8`, `pkgconfig 2.0.3`, `pkgdown 2.2.1`, `pkgload 1.5.3`, `png 0.1-9`, `praise 1.0.0`, `preprocessCore 1.76.0`, `prettyunits 1.2.0`, `processx 3.10.0`, `profvis 0.4.0`, `promises 1.5.0`, `ps 1.9.3`, `purrr 1.2.2`.
- **Q–S** — `R6 2.6.1`, `ragg 1.5.2`, `rappdirs 0.3.4`, `rcmdcheck 1.4.0`, `Rcpp 1.1.2`, `rdtools 0.1.0`, `rlang 1.3.0`, `rmarkdown 2.32`, `roxygen2 8.1.1`, `rpart 4.1.27`, `rprojroot 2.1.1`, `RSQLite 3.53.3`, `rstudioapi 0.19.0`, `rversions 3.0.0`, `S4Vectors 0.52.0`, `sass 0.5.0`, `Seqinfo 1.4.0`, `sessioninfo 1.2.4`, `shiny 1.15.0`, `sourcetools 0.1.7-2`, `spatial 7.3-19`, `splines 4.6.2`, `stats 4.6.2`, `stats4 4.6.2`, `stringi 1.8.9`, `survival 3.8-13`, `sys 3.4.3`, `systemfonts 1.3.4`.
- **T–Z** — `tcltk 4.6.2`, `testthat 3.3.2`, `textshaping 1.1.0`, `tibble 3.3.1`, `tinytex 0.61`, `tools 4.6.2`, `urlchecker 2.0.0`, `usethis 3.2.2`, `utf8 1.2.6`, `utils 4.6.2`, `vctrs 0.7.3`, `waldo 0.6.2`, `watcher 0.2.2`, `whisker 0.4.1`, `withr 3.0.3`, `xfun 0.62`, `xml2 1.6.0`, `xopen 1.0.1`, `xtable 1.8-8`, `XVector 0.54.0`, `yaml 2.3.12`, `zip 3.0.2`.

## Installation

New to TAFFISH? [Install TAFFISH](https://github.com/taffish/taffish-docs/blob/main/en/quick-start.en.md#install-taffish) and prepare a supported container backend first.

Container platforms: `linux/amd64`, `linux/arm64`.

```sh
taf update
taf install topgo 2.66.0-r1
```

## Quick Start

Copy the graph example below into `plot.R` in a new writable directory. It uses synthetic scores and needs no external dataset.

```sh
taf-topgo-v2.66.0-r1 Rscript --vanilla plot.R
```

Open `example.pdf` and check for five boxed terms and their ancestors, eight nodes in total. This example tests rendering only.

## Usage

Use `Rscript --vanilla` before the script name and `readMappings` in R to load a local gene-to-GO mapping.

### Install and run

Run `taf update` and
`taf install topgo 2.66.0-r1`. For a local checkout use `taf install --from .`
with the matching local image or SIF. A first image download needs network
access. Once cached, the local mapping and graph examples work offline.

```sh
taf-topgo --help
taf-topgo --version
taf-topgo -- --help
taf-topgo -- --version
taf-topgo --vanilla -e "'library(topGO); print(whichAlgorithms())'"
printf '%s\n' 'print(packageVersion("topGO"))' | taf-topgo Rscript --vanilla -
taf-topgo --compile Rscript --vanilla plot.R
taf-topgo Rscript --vanilla plot.R
```

The first two options address the wrapper. After `--` they address Rscript.
A leading option selects Rscript. A leading command name selects an executable,
even after `--`. Put `Rscript` before a filename. For a path with spaces use
`taf-topgo Rscript --vanilla '"my plot.R"'`. TAFFISH 0.13.0 joins arguments as
shell text, so a single layer of shell quoting can lose argument boundaries
or leave an expression for the shell to interpret. Use trusted input, retain
the inner quotes shown here, inspect `--compile` and put complex R code in a
script. Arguments following that script reach `commandArgs(trailingOnly=TRUE)`.

#### Script paths and workspace files

Even with correct shell quoting, R 4.6.2 decodes `~+~`, `~n~` and `~t~` as a
space, newline and tab, respectively. This affects script paths passed to
Rscript or `R -f` and the text of `-e` expressions. R can evaluate different
code or fail to find the script. In a local check, asking for
`sibling~+~test.R` ran `sibling test.R` and returned status 0. The ordinary
trailing arguments kept the literal sequences.
Check the entire script path, including directory names. Use a verified copy
whose path contains none of these sequences. To keep them literal in code,
put the code in that script or pass it on standard input as shown above.

In R and Rscript, `--no-echo` implies `--no-save`. After `--vanilla`,
`--save --no-echo` skips the workspace save at exit, while
`--no-echo --save` can create or replace `.RData` in the working directory.
Use a fresh directory. To skip automatic saving, put `--no-save` last among
the R options, before the script or `-e`.

### A first graph

Save the following as `plot.R` in a new writable directory. The identifiers
and scores are artificial. The example exercises rendering only.

```r
library(topGO)
ids <- paste0("GO:", c("0001503","0003008","0007049",
                      "0007154","0007155","0007163"))
m <- setNames(as.list(ids), paste0("item", seq_along(ids)))
x <- setNames(factor(c(1,0,1,0,0,1)), names(m))
g <- new("topGOdata", ontology="BP", allGenes=x,
         annotationFun=annFUN.gene2GO, gene2GO=m)
p <- setNames(rep(0.8, length(usedGO(g))), usedGO(g))
p[ids] <- c(0.07,0.01,0.11,0.02,0.06,0.09)
stopifnot(!file.exists("example.pdf"))
pdf("example.pdf", width=11, height=8)
z <- showSigOfNodes(g, p, firstSigNodes=5)
dev.off()
```

The script writes `example.pdf`. With `firstSigNodes=5` the five smallest
scores select the boxes. Their ancestors bring this drawing to eight nodes.
The full object contains nine. Use `numNodes(graph(g))` for the full count
and `numNodes(z$dag)` for the drawing. A PDF device works without a desktop.

For your own local mapping, `readMappings("mapping.tsv")` reads a headerless
file with one identifier, a tab and comma-separated GO identifiers per row.
Use the same identifiers for the names of the input factor or score vector.
Choose BP, CC or MF explicitly. Supply one positive finite named value per
used GO term to draw a score graph. Keep the requested count within range.
Let the script control output paths. Working files written in the mounted
current directory persist on the host. Use separate copies or read-only
mounts for inputs. Run only trusted code, as TAFFISH can also mount your home.

R graphics devices can replace files on open. Opening a PDF before a failed
operation, for example requesting no nodes with `firstSigNodes=NULL` and no
wanted nodes, can leave a file with no plot. Use new destinations and check
the return status, page count and labels before replacing previous results.
R uses temporary scratch space. No separate download helper or persistent
database cache is needed for these local operations.

### Capabilities

| Task | Native interface | Scope |
| --- | --- | --- |
| Run an R program | Rscript file, `-e`, or `-` for standard input | R 4.6.2. Explicit noninteractive R is also available. |
| Build a local graph | `topGOdata`, `annFUN.gene2GO`, `readMappings` | Local mappings and the packaged GO.db tree. |
| Inspect scores | `runTest`, `score`, `GenTable` | The default algorithm and classic Fisher calls on synthetic inputs. Check `whichAlgorithms()` and `whichTests()` for the native choices. Their combinations have restrictions. |
| Draw a hierarchy | `showSigOfNodes`, `GOplot`, Rgraphviz | Headless BP, CC and MF PDF output. Rgraphviz uses its bundled Graphviz library. |
| Additional annotations or methods | `annFUN.org`, `annFUN.db`, `getPvalues`, global tests | Additional organism or chip libraries, multtest or globaltest may be required. Check `requireNamespace()` and install compatible, licensed packages in an appropriate R library before use. |

The package includes upstream examples. The installation does not provision
the optional datasets and libraries for all vignettes. Scripts choose whether
to use external files or services. Review their data access separately.
No RStudio session, display server or web service is started by this command.

`help("topGO")` includes an old version 1.0 in its overview. Read
`packageVersion("topGO")` for the installed release and use the
[manual](https://bioconductor.org/packages/3.24/bioc/vignettes/topGO/inst/doc/topGO_manual.html).
During package loading, the R dependency stack can report that the optional
`otelsdk` package is absent. The graph path needs no telemetry collector.
Check the process status and the graph itself.

### TAFFISH help

```sh
taf-topgo-v2.66.0-r1 --help
```

See [this release on TAFFISH Hub](https://taffish.github.io/en/apps/topgo/2.66.0-r1/) for the original help and, where available, structured guides, parameters and command previews.

## Inputs and Outputs

A local mapping file has no header. Each line contains one identifier, a tab and comma-separated GO IDs. Use a fresh PDF path: R can replace a file as soon as it opens and leave it blank if plotting fails.

## Technical Details

Release: [v2.66.0-r1](https://github.com/taffish/topgo/tree/v2.66.0-r1) · [Package manifest](https://github.com/taffish/topgo/blob/65613054cb66c253a2c0ea60084dacf8c298e662/taffish.toml) · Image: `ghcr.io/taffish/topgo:2.66.0-r1`

<details>
<summary>Package overview</summary>

`taf-topgo` runs R scripts with [topGO 2.66.0](https://bioconductor.org/packages/3.24/bioc/html/topGO.html),
the GO.db 3.24.0 ontology and Rgraphviz 2.58.0. The packaging version is
**2.66.0-r1**. This standalone command uses the original R API and file formats.

</details>

<details>
<summary>Choosing a backend</summary>

Set `TAFFISH_CONTAINER_BACKEND` to `docker`, `podman` or `apptainer`.
For example, use `TAFFISH_CONTAINER_BACKEND=podman taf-topgo -- --version`.
Have the corresponding image or SIF available before disconnecting.
Running `taf-topgo` without arguments asks Rscript to run without input.
It prints usage and returns status 1. Use `taf-topgo --help` for an overview.

| Native Linux image | Backends checked with a local mapping | Approximate Docker image size |
| --- | --- | --- |
| amd64 | Docker, Podman, Apptainer with a read-only SIF | 5.28 GB |
| arm64 | Docker and Podman | 5.19 GB |

These are logical image sizes. Allow extra space for the container store,
conversions, scratch files and outputs. The amd64 SIF was about 1.80 GB.
Local tests used seven artificial identifiers and separate BP, CC and MF
score lists. They compared the full graphs and the five lowest scores with
the PDF labels, ancestors and edges in each drawing. Larger mappings can
require substantially more memory and a larger plotting device. The example
is a software check and gives no estimate of performance on real datasets.

</details>

## License and Citation

TAFFISH packaging: `Apache-2.0`.

Upstream license information: LGPL.

### Reproducibility and attribution

The versioned image is `ghcr.io/taffish/topgo:2.66.0-r1`. The build uses the
official Bioconductor 3.24 image with R 4.6.2. It takes only required R
dependencies from the published TAFFISH bioconductor-rnaseq 3.24-r1 image
on the same base. No RNA-seq helper installation or companion App is needed.
Both indexes are pinned in [the Dockerfile](docker/Dockerfile), together with
SHA-256 checks for graph 1.92.0, Rgraphviz 2.58.0, GO.db 3.24.0, SparseM
1.84-2 and the [original topGO archive](https://bioconductor.org/packages/3.24/bioc/src/contrib/topGO_2.66.0.tar.gz).
The topGO archive SHA-256 is
`b0f45fa09350306bcc2566129dac31e997f79123f5ff8df38df363b03ee521ce`.
Its Bioconductor source commit is `2fa3352db18ff02d462ac2865e46b9520b5e94cc`.
The archives remain in `/opt/topgo/sources`. See `/opt/topgo/packages.tsv`,
`/opt/topgo/system.tsv` and [NOTICE](docker/NOTICE) for inventories and credit.

The wrapper uses [Apache-2.0](LICENSE). Unmodified topGO is LGPL. Cite
[Alexa and Rahnenführer, topGO](https://doi.org/10.18129/B9.bioc.topGO).
GO.db and graph are Artistic-2.0, SparseM is GPL (>= 2) and Rgraphviz is EPL.
Other components retain their licenses. Use R's `citation()` for each package.

[Gene Ontology](https://geneontology.org/) data © 1999–2026 Gene Ontology
Consortium are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode),
including its warranty disclaimer. The unmodified
[GO.db package](https://bioconductor.org/packages/3.24/data/annotation/html/GO.db.html)
records GO source date 2026-10-19. Follow the
[GO citation policy](https://geneontology.org/docs/go-citation-policy/).

### Citing TAFFISH

Han K et al. [TAFFISH: shell-native command-level reproducibility for bioinformatics](https://doi.org/10.1093/bioinformatics/btag825). *Bioinformatics*. 2026;42(12):btag825.
