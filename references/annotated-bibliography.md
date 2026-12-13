# Annotated bibliography and resource registry

This is a starter bibliography, not an exhaustive catalogue. Check the current version, issuing body, and applicability before using any item as a project requirement.

## Minimum information and domain standards

### MINSEQE
Brazma A, Ball C, Bumgarner R, et al. *MINSEQE: Minimum Information about a high-throughput Nucleotide SeQuencing Experiment — a proposal for standards in functional genomic data reporting.* Version 1.0, June 2012. DOI: https://doi.org/10.5281/zenodo.5706412

**Status and use:** The Zenodo record explicitly labels this resource as a proposal. It describes five key elements for interpreting and reproducing high-throughput sequencing experiments. Treat it as a published proposal for standards; do not silently relabel it an accredited formal standard.

### MIABi
Tan TW, Tong JC, Khan AM, de Silva M, Lim KS, Ranganathan S. *Advancing standards for bioinformatics activities: persistence, reproducibility, disambiguation and Minimum Information About a Bioinformatics investigation (MIABi).* BMC Genomics. 2010;11(Suppl 4):S27. DOI: https://doi.org/10.1186/1471-2164-11-S4-S27

**Status and use:** Peer-reviewed perspective describing bioinformatics activities and the proposed MIABi framework. It is not an accredited universal standard. The title and DOI above are the corrected bibliographic record.

### MIxS
Genomic Standards Consortium. *Minimum Information about any (X) Sequence (MIxS).* Official site: https://www.gensc.org/pages/standards-intro.html ; specification repository: https://github.com/GenomicsStandardsConsortium/mixs

**Status and use:** A family of community standards/checklists for contextual metadata about sequenced samples. Select the checklist relevant to the sample and sequencing context and verify the current release.

## Data stewardship and reproducibility

### FAIR Principles
Wilkinson MD, Dumontier M, Aalbersberg IJJ, et al. *The FAIR Guiding Principles for scientific data management and stewardship.* Scientific Data. 2016;3:160018. DOI: https://doi.org/10.1038/sdata.2016.18

**Status and use:** Foundational guiding principles for Findability, Accessibility, Interoperability, and Reusability. FAIR does not imply that every dataset must be openly downloadable.

### RO-Crate
Research Object Crate community. *RO-Crate Specification.* https://www.researchobject.org/ro-crate/specification/1.1/introduction.html

**Status and use:** A structured approach for packaging research data and contextual metadata using JSON-LD. Consider it where a portable research object is useful; it does not by itself guarantee reproducibility.

## Modality-specific methodological literature

### Bulk RNA-seq
Conesa A, Madrigal P, Tarazona S, et al. *A survey of best practices for RNA-seq data analysis.* Genome Biology. 2016;17:13. DOI: https://doi.org/10.1186/s13059-016-0881-8

**Status and use:** Broad review of experimental design, QC, alignment, quantification, differential analysis, and functional interpretation. It emphasizes that no single pipeline fits every RNA-seq application.

### Single-cell RNA-seq
Luecken MD, Theis FJ. *Current best practices in single-cell RNA-seq analysis: a tutorial.* Molecular Systems Biology. 2019;15(6):e8746. DOI: https://doi.org/10.15252/msb.20188746

**Status and use:** Methodological tutorial covering preprocessing, QC, normalization, correction, feature selection, dimensionality reduction, and downstream analysis. Check newer literature for evolving methods.

### Clinical prediction models
Collins GS, Moons KGM, Dhiman P, et al. *TRIPOD+AI statement: updated guidance for reporting clinical prediction models that use regression or machine learning methods.* BMJ. 2024;385:e078378. DOI: https://doi.org/10.1136/bmj-2023-078378

**Status and use:** Reporting guideline for clinical prediction model studies. It is not a development recipe or quality appraisal tool. Check current extensions and companion risk-of-bias tools.

## Discovery resources

### FAIRsharing
https://fairsharing.org/

**Use:** Discover data/metadata standards, databases, repositories, and policies. FAIRsharing is a registry/discovery resource, not itself a universal standard.

### EQUATOR Network
https://www.equator-network.org/  
Reporting guideline library: https://www.equator-network.org/reporting-guidelines/

**Use:** Discover reporting guidelines appropriate to a study type. EQUATOR is a resource and network, not one universal checklist.

### ENCODE RNA-seq standards
Official portal: https://www.encodeproject.org/data-standards/rna-seq/long-rnas/

**Use:** Consult the exact current assay-specific standard. Do not combine thresholds from different ENCODE document revisions or apply them outside their stated scope.

## Citation practice

When using any resource:
1. cite the primary document, not only a registry that links to it;
2. record version and date accessed;
3. quote no numerical threshold without verifying its exact source and scope;
4. distinguish a reporting guideline from a methodological standard or quality appraisal;
5. record the exact resource used in the project standards register.
