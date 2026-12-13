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
Research Object Crate community. *RO-Crate Specification, version 1.3.* Official specification: https://www.researchobject.org/ro-crate/specification. Version-specific record: https://doi.org/10.5281/zenodo.20720080

**Status and use:** Version 1.3 is identified by the official specification site as the current long-term release. Version 1.1 is retained here as a historical reference for projects that used it. RO-Crate is a structured approach for packaging research data and contextual metadata using JSON-LD; it does not by itself guarantee reproducibility.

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

## Additional modality and reporting references (added for v0.1.1)

### STREAMS guidelines
Kelliher JM, Mirzayi C, Bordenstein SR, et al. *STREAMS guidelines: standards for technical reporting in environmental and host-associated microbiome studies.* Nature Microbiology. 2025;10:3059–3068. Published 1 December 2025. DOI: https://doi.org/10.1038/s41564-025-02186-2

**Status and scope:** Consensus Statement containing 67 reporting items for environmental (terrestrial, aquatic, atmospheric and engineered), synthetic, and non-human host-associated microbiome studies. The authors describe STREAMS as a reflective framework; its items are not strict requirements and not every item applies to every study. It should not be generalized to human host-associated microbiome studies without a separate applicable source.

### Low-biomass microbiome contamination guidance
Fierer N, Leung PM, Lappan R, et al. *Guidelines for preventing and reporting contamination in low-biomass microbiome studies.* Nature Microbiology. 2025;10:1570–1580. DOI: https://doi.org/10.1038/s41564-025-02035-2

**Status and scope:** Consensus Statement published in 2025. It addresses contamination and cross-contamination in low-biomass microbiome studies. Apply according to sample biomass, study design, and the original guidance; do not convert it into one universal contamination-removal algorithm or threshold.

### Single-cell analysis across modalities
Heumos L, Schaar AC, Lance C, et al. *Best practices for single-cell analysis across modalities.* Nature Reviews Genetics. 2023;24:550–572. DOI: https://doi.org/10.1038/s41576-023-00586-w

**Status and scope:** Peer-reviewed expert recommendation and methodological review across single-cell modalities. It is not a formal universal standard or a fixed pipeline. Select methods according to assay, tissue, design, and research question.

### Mass-spectrometry-based metabolomics
Alseekh S, Aharoni A, Brotman Y, et al. *Mass spectrometry-based metabolomics: a guide for annotation, quantification and best reporting practices.* Nature Methods. 2021;18:747–756. DOI: https://doi.org/10.1038/s41592-021-01197-1

**Status and scope:** Methodological perspective and reporting guidance for mass-spectrometry-based metabolomics. Do not automatically generalize it to NMR or other measurement platforms.

### GA4GH Variation Representation Specification (VRS)
Global Alliance for Genomics and Health (GA4GH). *Variation Representation Specification (VRS), version 2.1.0.* Official release documentation: https://vrs.ga4gh.org/en/2.1/releases/index.html

**Status and scope:** Version 2.1.0 is the stable release identified in the official release documentation checked for this update. Later ballot/pre-release builds must not be cited as stable releases. VRS model classes and features have distinct maturity levels; record the maturity of the specific class implemented. VRS supports computational representation and exchange of variation; it does not replace variant calling, normalization, annotation, clinical interpretation, or experimental validation.

### Multi-omics integration methods
Baião AR, Cai Z, Poulos RC, Robinson PJ, Reddel RR, Zhong Q, Vinga S, Gonçalves E. *A technical review of multi-omics data integration methods: from classical statistical to deep generative approaches.* Briefings in Bioinformatics. 2025;26(4):bbaf355. Published 2 July 2025. DOI: https://doi.org/10.1093/bib/bbaf355

**Status and scope:** Peer-reviewed methodological review of multi-omics integration, including statistical and deep generative approaches. It is not a universal benchmark or a recommendation to use deep learning in every integration task.

## Citation practice

When using any resource:
1. cite the primary document, not only a registry that links to it;
2. record version and date accessed;
3. quote no numerical threshold without verifying its exact source and scope;
4. distinguish a reporting guideline from a methodological standard or quality appraisal;
5. record the exact resource used in the project standards register.
