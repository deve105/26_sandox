rule all:
    input:
        "{prefix}_modified.tsv"

rule hello_world:
    output:
        "{prefix}_hello.txt"
    shell:
        "echo 'Hello, World!' > {output:q}"


rule goodbye_world:
    input:
        "{prefix}_hello.txt"
    output:
        goodbye="{prefix}_goodbye.txt",
        database="{prefix}_database.csv"
    shell:
        """
        cat {input:q} > {output.goodbye:q}
        echo 'Goodbye, World!' >> {output.goodbye:q}
        printf '%s\\n' 'message' '"Goodbye, World!"' > {output.database:q}
        """


rule read_database:
    input:
        "{prefix}_database.csv"
    output:
        "{prefix}_modified.tsv"
    run:
        import pandas as pd

        df = pd.read_csv(input[0])
        if df.empty:
            raise ValueError(f"Database contains no data rows: {input[0]}")

        df.iloc[0, 0] = 1
        df.to_csv(output[0], sep="\t", index=False)