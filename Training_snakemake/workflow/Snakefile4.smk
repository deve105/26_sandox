configfile: 'config4.yaml'

input_list = [f'{sample}.txt' for sample in config['samples']]

rule all:
    input: input_list
    output: 'all_outputs.txt'
    shell: 'cat {input} > {output}'

rule analyse:
    output: '{sample}.txt'
    shell: 'echo {wildcards.sample} > {output}'
