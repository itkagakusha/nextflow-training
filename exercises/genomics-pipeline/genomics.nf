#!/usr/bin/env nextflow

// Module INCLUDE statements
include {GATK_HAPLOTYPECALLER} from './modules/gatk_haplotypecaller.nf'
include {SAMTOOLS_INDEX} from './modules/samtools_index.nf'
workflow {

    main:
    // Create input channel from a CSV file listing input file paths
    input_channel = channelFactory(params.input)
        .splitCsv(header: true)
        .map { row -> [file(row.bam)]  }
    // Load the file paths for the accessory files (reference and intervals)
    reference = file(params.reference)
    reference_index = file(params.reference_index)
    reference_dict = file(params.reference_dict)
    intervals = file(params.intervals)
    // Create index file for input BAM file
    SAMTOOLS_INDEX(input)
    // Call variants from the indexed BAM file
    GATK_HAPLOTYPECALLER(
      input_channel,
      reference,
      reference_index,
      reference_dict,
      intervals
)
    publish:
    indexed_bam = OutputFromSamtoolsProcess
    vcf = VcfFileFromGATKProcess
    vcf_idx = indexFileFromGATKProcess

}

output {
    indexed_bam {
        path 'bam'
}
    vcf {
        path 'vfc'
}
    vcf_idx {
        path 'vfc'
}
}