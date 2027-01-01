from pathlib import Path
import duckdb

KOK = Path(__file__).resolve().parent.parent
DB = KOK / "nova.duckdb"

CIKTILAR = {
    "fct_model_ozellikleri": KOK / "exports" / "model_features.csv",
    "fct_nova_indirim_kar": KOK / "exports" / "nova_indirim_kar.csv",
    "indirim_kar_analizi": KOK / "indirim_kar_analizi.csv",
}

con = duckdb.connect(str(DB), read_only=True)

for tablo, hedef in CIKTILAR.items():
    hedef.parent.mkdir(exist_ok=True)

    df = con.execute(f'SELECT * FROM main."{tablo}"').df()

    df.to_csv(hedef, index=False)

    print(f"{tablo}: {len(df)} satır -> {hedef.relative_to(KOK)}")

con.close()
