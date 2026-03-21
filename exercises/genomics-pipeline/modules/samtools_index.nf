#!/usr/bin/env nextflow

/*
 * Generate BAM index file
 */
process SAMTOOLS_INDEX {

    container 'community.wave.seqera.io/library/samtools:1.20--b5dfbd93de237464'

    input:
    path bam_file

    output:
    tuple path("example.bam"), path("example.bam.bai")
    """
    samtools index "${bam_file}.bam"
    """
}