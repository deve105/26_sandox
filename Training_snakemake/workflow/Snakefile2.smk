configfile: "config.yaml"

rule all:
    input:
        "{prefix}_filtered.csv"

rule filter_data:
    input:
        "datatest.csv"
    output:
        "{prefix}_filtered.csv"
    params:
        pvalue=config['Thresholds']['pvalue']
    run:
        import pandas as pd
        data = pd.read_csv(input[0])
        data = data.loc[data['pvalue'] < params.pvalue, :]
        data.to_csv(output[0], index=False)