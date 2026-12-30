# AB-CC-Project_Group-15_Article-6

# Reproducing the RNA-seq analysis of Kuroda et al. (2019)

**Article 6 — Group 15 — MSc Applied Bioinformatics, King's College London**

> Kuroda K, Hammer SK, Watanabe Y, Montaño López J, Fink GR, Stephanopoulos G,
> Ueda M, Avalos JL. **Critical Roles of the Pentose Phosphate Pathway and GLN3 in
> Isobutanol-Specific Tolerance in Yeast.** *Cell Systems* 9(6):534–547.e5 (2019).
> [doi:10.1016/j.cels.2019.10.006](https://doi.org/10.1016/j.cels.2019.10.006)

Kuroda *et al.* showed that deleting *GLN3* makes *Saccharomyces cerevisiae*
specifically more tolerant of branched-chain alcohols, because external isobutanol
is otherwise misread as a nitrogen-starvation signal and the cell stops dividing.
Most of the paper is bench work that cannot be repeated from public data; the
RNA-seq can be, and it is the part that carries the mechanistic claim. That is what
this project reproduces, working from the deposited reads towards the paper's
reported set of differentially expressed genes.

## Repository structure

| Folder | Contents |
|---|---|
| `Article_6_and_Supplementary/` | The paper and its supplementary files (mmc1–mmc5) |
| `Team_Briefing/` | Our briefing document on the article |
| `BioRender_Figures/` | Workflow diagrams: the article's design and our replication plan |
| `Working_Environment_&_Containers/` | Project layout on the HPC, permissions, and the Singularity images |
| `Downloading the raw reads_reference genome and annotation/` | Data retrieval, experiment metadata, sample sheet, and the choice of reference genome and annotation |
| `Quality control and alignment/` | FastQC, MultiQC and the TopHat alignment, with the MultiQC report |
| `Scripts/` | The Slurm batch scripts run on the HPC |

Each analysis folder holds a Quarto document (`AB&CC Group Project_Code.qmd`)
recording that stage of the pipeline — every command we ran, with the reasoning
next to it, so the whole protocol can be read from top to bottom and repeated by
someone who was not there when we ran it. Together they form one continuous
protocol, split by section. Quantification and differential expression are still to come.

The sequencing reads themselves are not stored here. They are public, and the
download and verification steps are documented with the rest of the pipeline.

## Why it is written this way

The point of the exercise is not only to arrive at the same gene list. It is to
record what reproducing a published analysis actually requires — including several
processing steps that were applied to these data and left out of the publication.
Where we had to make a decision the paper does not specify, the decision and the
reasoning behind it are written down.

