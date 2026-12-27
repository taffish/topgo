taf-topgo 2.66.0-r1
Run topGO 2.66.0 scripts with Rscript, GO.db 3.24.0 and Rgraphviz 2.58.0.

Usage:
  taf-topgo --help
  taf-topgo --version
  taf-topgo --compile Rscript --vanilla plot.R
  taf-topgo -- --help
  taf-topgo -- --version
  taf-topgo --vanilla -e "'library(topGO); print(whichAlgorithms())'"
  taf-topgo Rscript --vanilla plot.R
  printf '%s\n' 'print(packageVersion("topGO"))' | taf-topgo Rscript --vanilla -

-h and -v show wrapper help and version. --compile prints shell without
running it. Use -- for Rscript help or version. A leading option selects
Rscript by default. A leading command name selects a container program.
Name Rscript before the script path. Arguments after the script are
available via commandArgs(trailingOnly=TRUE). TAFFISH 0.13.0 joins words as
shell text. Keep the inner quotes for an expression or a path with spaces,
as in taf-topgo Rscript --vanilla '"my plot.R"'. Prefer a script for complex
code. Use only trusted commands, paths and scripts. Check --compile first.

Even with quoting, R 4.6.2 decodes ~+~, ~n~ and ~t~ as a space, newline
and tab, respectively, in Rscript and R -f script paths and -e expressions.
R can evaluate different code, fail to find a script or run the wrong one
with exit status 0. Check the whole path. Use a verified copy with none of these
sequences in its path. Put literal code in that script or use standard input.

In R and Rscript, --no-echo implies --no-save. After --vanilla, the order
--save --no-echo skips saving the workspace at exit. The reverse order
--no-echo --save can create or replace .RData. Use a fresh directory. To
skip automatic saving, put --no-save last among the R options.

Offline PDF example
  In a new writable directory save this as plot.R and run the command above.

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

The example uses synthetic identifiers and scores. Five boxes mark the
lowest scores. Their ancestors also appear, giving eight nodes in this PDF.
For local input, readMappings("mapping.tsv") reads a headerless file with
one ID, a tab and comma-separated GO IDs per row. Use BP, CC or MF, supply
one finite positive named score per used GO term and choose a count within
range. No species database, network or desktop is needed for this path.

R devices can replace files as soon as they open. An error can leave an
incomplete or blank PDF. Use a fresh directory, check the exit status and
open the finished file before replacing a prior result. The current directory
is mounted. Keep input copies separate and use a writable output path.

Select a backend with its local image or cache ready
  TAFFISH_CONTAINER_BACKEND=docker taf-topgo -- --version
  TAFFISH_CONTAINER_BACKEND=podman taf-topgo -- --version
  TAFFISH_CONTAINER_BACKEND=apptainer taf-topgo -- --version

Some dependencies can report a missing optional otelsdk package on load.
Check the exit status, packageVersion("topGO") and actual output. The old
help("topGO") overview lists 1.0. Use packageVersion() for this installation.

Optional chip, organism, globaltest or multtest functions need additional
R packages. Check requireNamespace() before using them. See the manual at
https://bioconductor.org/packages/3.24/bioc/vignettes/topGO/inst/doc/topGO_manual.html
