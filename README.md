# Rickettsia_symbiont_strain_510
Rickesstia 510 meta genomic assembly from Pea Aphid hemolymph 

All Refrence Rickettsia genomes were downloaded and annotated with Prokka for consistent gene preodictions. The sequences of these predicted genes were then assigned to orthogroups with OrthoFinder to create Orthogroup aware MSA alignments as well as a starting tree in newick format with the command below. 

```
orthofinder -M msa -f /work/users/j/o/jotorr/roar/prot-tree/ -t 50
```
The starting tree and MSA file was then used to predict phlogeny with  RAXML-ng with bootstrapping and with MOOSE to select the optimal algorithm 
