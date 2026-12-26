'''
snakemake \
    --jobs 1 \
    --default-resources mem_mb=1000 \
    --cluster 'sbatch \
        --partition p2 \
        --cpus-per-task={threads} \
        --mem={resources.mem_mb}MB \
        --time=1-0:0:0
        --output logs/{rule}.{wildcards}.o
        --error logs/{rule}.{wildcards}.e' \
    output/2.txt
'''

numbers = range(1, 11)

rule all:
    input:
        expand("output/{num}.txt", num=numbers)

rule generate_numbers:
    output:
        "output/{num}.txt"
    run:
        with open(output[0], "w") as f:
            f.write(str(wildcards.num))
            f.write("\n")