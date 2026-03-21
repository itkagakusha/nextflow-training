#!/usr/bin/env nextflow

/*
 * Call variants with GATK HaplotypeCaller
 */
process GATK_HAPLOTYPECALLER {

    container "community.wave.seqera.io/library/gatk4:4.5.0.0--730ee8817e436867"

    input:
    tuple path(example.bam), path(example.bam.bai)
    path reference_fasta
    path reference_index
    path reference_dict
    path intervals
    output:
    example.bam.vcf        , emit: vcf
    example.bam.vcf.idx    , emit: idx
    script:
    """
    gatk HaplotypeCaller -R example_ref.fasta -I example.bam -O example.bam.vcf -L example_interval_list.bed
    """
}