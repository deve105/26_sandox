include: "./Snakefile1.smk"



rule filter_data:
    input:
        "{prefix}_modified.tsv"
    output:
        "{prefix}_final.tsv"
    run:
        import pandas as pd
        data = pd.read_csv(input[0], sep="\t")
        data.loc[0,1] = 1
        data.loc[0,2] = 1
        data.to_csv(output[0], index=False)