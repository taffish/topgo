# The two indexes share the same Bioconductor release, OS and R 4.6.2.
# Only the required R dependency tree comes from the published TAFFISH
# 3.24-r1 snapshot (commit c1e924a5ad7292e2ac8ed1ec484fc4aa9b309c2e).
# If either index disappears, recover the exact digest or requalify the
# replacement and its package inventory on both architectures.
FROM ghcr.io/taffish/bioconductor-rnaseq:3.24-r1@sha256:6ae7ae1f39b7f97dd41fcc711c9455d5d2face7df40d0e3536a6ffb0494bac12 AS packages
USER root
RUN mkdir -m 0755 /opt/topgo-deps && Rscript --vanilla -e '\
    stopifnot(getRversion() == "4.6.2", packageVersion("AnnotationDbi") >= "1.75.2"); \
    p <- installed.packages(); \
    roots <- c("AnnotationDbi","Biobase","BiocGenerics","DBI","matrixStats"); \
    deps <- unique(c(roots, unlist(tools::package_dependencies(roots, db=p, recursive=TRUE)))); \
    extra <- deps[is.na(p[deps, "Priority"])]; \
    print(p[extra, c("Package","Version","License","LibPath")]); \
    stopifnot(all(file.copy(file.path(p[extra, "LibPath"], extra), "/opt/topgo-deps", recursive=TRUE, copy.mode=TRUE)))'

FROM bioconductor/bioconductor_docker:RELEASE_3_24@sha256:4d674c1916aecfe940d95a8135fa67f2529aa431364fb3b7ff2d23a52a8ed363
USER root
COPY --from=packages /opt/topgo-deps/ /usr/local/lib/R/site-library/

# Preserve the original sources alongside the installed packages. If a URL
# moves, restore the identical archive from the corresponding repository.
# Do not substitute the next version or weaken checksum verification.
RUN set -eu; \
    mkdir -m 0755 /opt/topgo /opt/topgo/sources; cd /opt/topgo/sources; \
    fetch() { curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 --connect-timeout 30 --max-time 300 -o "$1" "$2" && echo "$3  $1" | sha256sum -c - && chmod 0644 "$1"; }; \
    repo=https://bioconductor.org/packages/3.24; \
    cran=https://cloud.r-project.org/src/contrib; \
    sparse=SparseM_1.84-2.tar.gz; \
    fetch "$sparse" "$cran/$sparse" 2580fdbb8679e76c92b9f0c5bd9bb503c4cb6a750ef6ae96595441690ce98665 || \
      fetch "$sparse" "$cran/Archive/SparseM/$sparse" 2580fdbb8679e76c92b9f0c5bd9bb503c4cb6a750ef6ae96595441690ce98665; \
    fetch graph_1.92.0.tar.gz "$repo/bioc/src/contrib/graph_1.92.0.tar.gz" 14799892788c3e2118953758662b4675abeea9aab6b8a8b7013762508d2214d3; \
    fetch GO.db_3.24.0.tar.gz "$repo/data/annotation/src/contrib/GO.db_3.24.0.tar.gz" ef235f7cc8f29295ab85d137eef47c01dc51eefd07a5dc428d887fe55b9a53bf; \
    fetch Rgraphviz_2.58.0.tar.gz "$repo/bioc/src/contrib/Rgraphviz_2.58.0.tar.gz" 6572d91601c6a78106877986925ebb72da7925701e251a62a12a0892ff4014f2; \
    R CMD INSTALL "$sparse" graph_1.92.0.tar.gz GO.db_3.24.0.tar.gz Rgraphviz_2.58.0.tar.gz

RUN set -eu; cd /opt/topgo/sources; \
    curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 --connect-timeout 30 --max-time 300 \
      -o topGO_2.66.0.tar.gz https://bioconductor.org/packages/3.24/bioc/src/contrib/topGO_2.66.0.tar.gz; \
    echo "b0f45fa09350306bcc2566129dac31e997f79123f5ff8df38df363b03ee521ce  topGO_2.66.0.tar.gz" | sha256sum -c -; \
    chmod 0644 topGO_2.66.0.tar.gz; R CMD INSTALL topGO_2.66.0.tar.gz

COPY docker/NOTICE docker/smoke.R /opt/topgo/
# Keep the build check independent of device output and layout details.
RUN set -eu; \
    chmod 0755 /opt/topgo /opt/topgo/sources /usr/local/lib/R/site-library; \
    chmod 0644 /opt/topgo/NOTICE /opt/topgo/smoke.R; \
    Rscript --version; \
    Rscript --vanilla -e 'suppressPackageStartupMessages(library(topGO)); stopifnot(getRversion()=="4.6.2", packageVersion("topGO")=="2.66.0", packageVersion("graph")=="1.92.0", packageVersion("GO.db")=="3.24.0", packageVersion("SparseM")=="1.84-2", packageVersion("Rgraphviz")=="2.58.0", requireNamespace("Rgraphviz",quietly=TRUE), "classic" %in% whichAlgorithms(), "fisher" %in% whichTests()); p <- installed.packages(fields="Repository"); write.table(p[,c("Package","Version","License","Repository","Built")], "/opt/topgo/packages.tsv", sep="\t", row.names=FALSE)'; \
    dpkg-query -W > /opt/topgo/system.tsv; \
    chmod 0644 /opt/topgo/packages.tsv /opt/topgo/system.tsv

ENV TAFFISH_ENV=TAFFISH TAFFISH_NAME=topgo
WORKDIR /tmp
CMD ["Rscript", "--help"]
