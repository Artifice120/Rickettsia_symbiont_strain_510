#!bin/bash/

genomes=$(ls -lh rick_refs/ | awk '{ print $9 }' | grep .fna | awk '{ print "rick_refs/"$1 }')

source /nas/longleaf/home/jotorr/micromamba/etc/profile.d/mamba.sh

micromamba activate prokka

array=( $genomes )

for entry in "${array[@]}" ; do

        lc=$( awk -F '/' '{print $2}' <<< $entry | awk -F '.' '{print $1}')
        echo "$entry"
        prokka --cpus 20 --kingdom Bacteria --genus Rickettsia --outdir prokka_rickky/${lc} --locustag $lc $entry
        echo "$lc loaded"
done
