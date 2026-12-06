params.samplesheet = "samplesheet.csv"
params.genome      = "data/genome.fasta"
params.outdir      = "results"
params.min_mapq    = 20

process FASTQC {
    container 'community.wave.seqera.io/library/fastqc:0.13.0--b342db7b694c9af4'
    publishDir "${params.outdir}/fastqc", mode: 'copy'

    input:
    tuple val(sample), path(read1), path(read2)

    output:
    path "*_fastqc.{zip,html}"

    script:
    """
    fastqc ${read1} ${read2}
    """
}

process MULTIQC {
    container 'community.wave.seqera.io/library/multiqc:1.35--c17fb751507e9dfc'
    publishDir "${params.outdir}/multiqc", mode: 'copy'

    input:
    path fastqc_files

    output:
    path "multiqc_report.html"
    path "multiqc_data"

    script:
    """
    multiqc .
    """
}

process BWA_INDEX {
    container 'community.wave.seqera.io/library/bwa-mem2_htslib_samtools:db98f81f55b64113'
    publishDir "${params.outdir}", mode: 'copy'

    input:
    path fasta

    output:
    path "bwa_index"

    script:
    """
    mkdir bwa_index
    bwa-mem2 index -p bwa_index/genome ${fasta}
    """
}

process BWA_MEM {
    container 'community.wave.seqera.io/library/bwa-mem2_htslib_samtools:db98f81f55b64113'
    publishDir "${params.outdir}/bam", mode: 'copy'

    input:
    tuple val(sample), path(read1), path(read2)
    path index

    output:
    tuple val(sample), path("${sample}.bam")

    script:
    """
    bwa-mem2 mem ${index}/genome ${read1} ${read2} | samtools sort -o ${sample}.bam
    """
}

process SAMTOOLS_FILTER {
    container 'community.wave.seqera.io/library/htslib_samtools:1.25--704fb80d75745bd4'
    publishDir "${params.outdir}/filtered", mode: 'copy'

    input:
    tuple val(sample), path(bam)

    output:
    tuple val(sample), path("${sample}.filtered.bam")

    script:
    """
    samtools view -b -q ${params.min_mapq} -o ${sample}.filtered.bam ${bam}
    """
}

process SAMTOOLS_INDEX {
    container 'community.wave.seqera.io/library/htslib_samtools:1.25--704fb80d75745bd4'
    publishDir "${params.outdir}/filtered", mode: 'copy'

    input:
    tuple val(sample), path(bam)

    output:
    path "${bam}.bai"

    script:
    """
    samtools index ${bam}
    """
}

workflow {
    reads_ch = channel
        .fromPath(params.samplesheet)
        .splitCsv(header: true)
        .map { row -> tuple(row.sample, file(row.fastq_1), file(row.fastq_2)) }

    FASTQC(reads_ch)
    MULTIQC(FASTQC.out.collect())

    BWA_INDEX(file(params.genome))
    BWA_MEM(reads_ch, BWA_INDEX.out)

    SAMTOOLS_FILTER(BWA_MEM.out)
    SAMTOOLS_INDEX(SAMTOOLS_FILTER.out)
}
