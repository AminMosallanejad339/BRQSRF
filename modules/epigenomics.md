# Modality module: Epigenomics


> **Development status:** This module is a preliminary planning scaffold for the BRQSRF public development draft. It is not a complete or empirically validated protocol. Verify current domain-specific standards, repository requirements, and primary sources before applying it.
**Examples:** ChIP-seq, ATAC-seq, bisulfite sequencing, CUT&RUN/CUT&Tag.

## Design
Define biological question, target mark/protein or chromatin feature, biological unit, controls (e.g., input, IgG, positive/negative controls as appropriate), replication, condition structure, and batch allocation.

## Data and processing
Record assay protocol, antibody/reagent metadata where relevant, reference genome, annotation, read layout, fragment-size handling, duplicate policy, alignment, peak/region calling, signal normalization, and software versions.

## QC
Use assay-specific QC, such as library complexity, enrichment, fragment-size distribution, signal/background, TSS enrichment, insert-size periodicity, conversion efficiency, or control performance as relevant. Do not transfer a threshold from one assay to another.

## Analysis and interpretation
Define peak/region comparison, differential accessibility/binding/methylation, genomic annotation, motif or pathway analysis, and multiple-testing procedures. Distinguish enrichment association from causal regulatory function.

## Reporting
Provide complete assay and control descriptions, biological replicates, reference/annotation versions, QC evidence, processing parameters, statistical models, and limitations.
