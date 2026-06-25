import pandas as pd
from sqlalchemy import create_engine

PASSWORD = "12345678"

CSV_PATH = '/Users/adhammisallam/Downloads/archive/accepted_2007_to_2018q4.csv/accepted_2007_to_2018q4.csv'

# Only read the columns we need — much faster than loading all 150+
COLS = ['id','loan_amnt','grade','sub_grade','purpose',
        'int_rate','dti','annual_inc','addr_state','loan_status','issue_d']

print("Reading CSV...")
df = pd.read_csv(CSV_PATH, usecols=COLS, dtype=str)
print(f"Read {len(df):,} rows")

# Filter to closed loans only
keep = ['Fully Paid','Charged Off','Default','Late (31-120 days)']
df = df[df['loan_status'].isin(keep)]
print(f"After filter: {len(df):,} rows")

print("Uploading to MySQL...")
engine = create_engine(f'mysql+pymysql://root:{PASSWORD}@localhost/credit_risk')
df.to_sql('loans', engine, if_exists='replace', index=False, chunksize=10000)
print("Done!")