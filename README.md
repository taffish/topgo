# topGO

Use topGO in R to analyze Gene Ontology terms and draw graphs from gene mappings and scores.

> If you use TAFFISH in your research, please [cite the TAFFISH paper](https://doi.org/10.1093/bioinformatics/btag825).

**TAFFISH Tool** · `topgo` · `2.66.0-r1` · [Upstream](https://bioconductor.org/packages/topGO/) · [TAFFISH Hub](https://taffish.github.io/en/apps/topgo/2.66.0-r1/)

**[Installation](#installation) · [Quick Start](#quick-start) · [Usage](#usage) · [Inputs and Outputs](#inputs-and-outputs) · [Technical Details](#technical-details) · [Citation](#license-and-citation)**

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
