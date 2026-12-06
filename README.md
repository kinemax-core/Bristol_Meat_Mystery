# Bristol_Meat_Mystery
A working pipeline for detection of infectious pathogen in food outlets in Bristol as the reason behind the foodborne disease outbreak in Bristol.

## File map
```text
.
├── Bristol_Meat_Mystery.Rproj
├── .gitignore
├── README.md
├── results
│   ├── aligned_sequences.fasta
│   ├── blast_results.csv
│   ├── blast_results.json
│   ├── Cluster_rep_AA
│   │   ├── Cluster_1_outlet_01_seq016-blastp.txt
│   │   ├── Cluster_2_outlet_06_seq023-blastp.txt
│   │   ├── Cluster_3_outlet_08_seq003-blastp.txt
│   │   └── Cluster_4_outlet_08_seq093-blastp.txt
│   ├── cluster_representatives.fasta
│   ├── cluster_representatives_nucleo.fasta
│   ├── iTOL_phylotree.svg
│   ├── MSA
│   │   ├── IQTREE_results
│   │   │   ├── rpoB_ml.bionj
│   │   │   ├── rpoB_ml.ckp.gz
│   │   │   ├── rpoB_ml.contree
│   │   │   ├── rpoB_ml.iqtree
│   │   │   ├── rpoB_ml.log
│   │   │   ├── rpoB_ml.mldist
│   │   │   ├── rpoB_ml.model.gz
│   │   │   ├── rpoB_ml.splits.nex
│   │   │   └── rpoB_ml.treefile
│   │   ├── msa_rpoB.fasta
│   │   ├── msa_rpoB_trimmed.fasta
│   │   ├── sequences_for_msa.txt
│   │   └── trim_summary.html
│   ├── ORFs-not_protein
│   │   ├── Cl1_O1_S16_orf.txt
│   │   ├── Cl2_O6_S23_orf.txt
│   │   ├── Cl3_O8_S3.txt
│   │   └── Cl4_O8_S93.txt
│   └── ORFs_python
│       ├── Cluster_1_outlet_01_seq016_best_orf.txt
│       ├── Cluster_2_outlet_06_seq023_best_orf.txt
│       ├── Cluster_3_outlet_08_seq003_best_orf.txt
│       └── Cluster_4_outlet_08_seq093_best_orf.txt
├── scripts
│   ├── BLAST_analysis.ipynb
│   ├── Bristol_Meat_Mystery_files
│   │   └── figure-latex
│   │       ├── figure_1_pcoa-1.pdf
│   │       ├── unnamed-chunk-11-1.pdf
│   │       ├── unnamed-chunk-4-1.pdf
│   │       ├── unnamed-chunk-5-1.pdf
│   │       ├── unnamed-chunk-6-1.pdf
│   │       └── unnamed-chunk-9-1.pdf
│   ├── Bristol_Meat_Mystery.html
│   ├── Bristol_Meat_Mystery.Rmd
│   └── data_prep.sh
└── working_directory
|   ├── _seq001.fasta
│   ├── _seq002.fasta
│   ├── _seq003.fasta
│   ├── ...
│   └── _seq100.fasta
```
## Workflow
1. Sequences preparation and Distance Clustering (Bash and R):
   - prepare and label food-outlet sources sequences files via scripts/data_prep.sh and load in scripts/Bristol_Meat_Mystery.Rmd.
   - Align sequences (DECIPHER::AlignSeqs), convert to DNAbin, and compute pairwise nucleotide distances (ape::dist.dna, model=TN93).
   - Explore substitution models (phangorn), compute PCoA (cmdscale), and run k-means with silhouette (k=4, silhouette = 0.929), export plot to scripts/Bristol_Meat_Mystery_files/figure-latex/.
   - Select cluster medoids.
   
2. ORF Prediction and BLASTP (Biopython):
   - Run scripts/BLAST_analysis.ipynb using path (../results/) and loop over SeqRecord values by .values().
   - Predict ORFs, translate top candidates, and query NCBI BLASTP to identify bacterial rpoB hits.
   
3. Phylogenetic Tree
   - Align translated cluster medoids, reference sequences and E. coli outgroup (NP_418414.1) in MAFFT.
   - Trim alignments with trimAl -automated1, use maximum likelihood tree in IQ-TREE and view result tree in iTOL.

## Key takeaway
- Cluster 1( Cluster_1_outlet_01_seq016) clustered closely with Staphylococus (S. aureus) with near zero branch length in rpoB phylogeny tree. Hence it is a key suspect for further toxin screening and investigation.

## Libraries and Tools Used
### R Packages
- 'here' (project-path)
- 'DECIPHER' (AlignSeqs  - sequences alignment)
- 'ape' (as.DNAbin, dist.dna - pairwise genetic distance)
- 'phangorn' (substitution model exploration)
- 'cluster' (silhouette - cluster examination)
- Base R (cmdscale for PCoA, kmeans)

### Python Libraries
- Biopython ('Bio.SeqIO', 'Bio.Seq')
- pathlib ('Path'  - file path handling)
- pandas (tabular outputs)
- json (JSON - result reading)
- time (runtime tracking)

### Command-Line and External Tools
- Bash (scripts/data_prep.sh)
- NCBI BLAST/BLASTP
- MAFFT
- trimAl (trimAl -automated1)
- IQ-TREE
- iTOL

## Reproducing the Results
1. Clone repository and pull changes
   ```bash
   git clone https://github.com/kinemax-core/Bristol_Meat_Mystery.git
   cd Bristol_Meat_Mystery
   git pull origin main
   ```

2. Run scripts/data_prep.sh in Bash to prep the outlet sequences.
   - open Bristol_Meat_Mystery.Rmd in RStudio and run.
3. Run scripts/BLAST_analysis.ipynb in VS Code, executing all cells.
4. Run MSA alignment fasta file using MAFFT. Then trim the msa with trimAl -automated1 and build the maximum likelihood tree in IQ-TREE.
5. Visualize tree in iTOL.

## Prompts used in AI
- how is real world outbreak analysis done and what softwares are used?
- how to sync github repository in R and how to bring the files and send changes? is there a library for this purpose?
- what is PCoA, k-means and silhouette analysis? why is it done on my data sequences?
- what libraries do i need to do the PCoA, kmeans, silhouette in R?
- what is %>% in R
- whats the problem with file pathing in python? what libraries do i need?
- give me ORF prediction template used in Bioinformatics? guide me each step with explanation
- how to do faster blast search
- whats is megablast
- is multiple sequence alignment better in R or using MAFFT
- give me bacterial taxa map for outgroup selection
- whats the software for phylogenetic tree construction or do I do it in R?
- how to remove scrap folders in GitHub
