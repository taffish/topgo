suppressPackageStartupMessages(library(topGO))
stopifnot(packageVersion("topGO") == "2.66.0", packageVersion("GO.db") == "3.24.0",
          packageVersion("Rgraphviz") == "2.58.0", length(help("topGO", package="topGO")) > 0)
ids <- paste0("GO:", c("0001503", "0003008", "0007049", "0007154", "0007155", "0007163"))
map <- setNames(as.list(ids), paste0("item", seq_along(ids)))
flag <- setNames(factor(c(1, 0, 1, 0, 0, 1)), names(map))
obj <- new("topGOdata", ontology="BP", allGenes=flag, annot=annFUN.gene2GO, gene2GO=map)
result <- runTest(obj, algorithm="classic", statistic="fisher")
p <- score(result)
stopifnot(length(p) > 5, all(is.finite(p)), all(p >= 0 & p <= 1))
p[] <- 0.8
p[ids] <- c(0.07, 0.01, 0.11, 0.02, 0.06, 0.09)
path <- tempfile(fileext=".pdf")
pdf(path, width=11, height=8)
out <- showSigOfNodes(obj, p, firstSigNodes=5)
dev.off()
stopifnot(setequal(nodes(out$dag), c(ids[-3], "GO:0008150", "GO:0032501", "GO:0009987")),
          numEdges(out$dag) == 7, file.size(path) > 1000)
cat("topGO 2.66.0 offline PDF OK\n")
