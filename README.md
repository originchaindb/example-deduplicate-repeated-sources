# Deduplicate repeated sources

**Community workshops** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3608) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#deduplicate-repeated-sources)

**Do three search hits mean three useful notes?** A workshop helper has limited space for instructions. The same note copied twice can crowd out a different item participants really need.

Picture a bag with room for two slips. Put one copy of each distinct source and instruction inside.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-deduplicate-repeated-sources.git
cd example-deduplicate-repeated-sources
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | origin | body |
| --- | --- | --- |
| A | Guide | bring a pencil |
| B | Guide | bring a pencil |
| C | Poster | bring a notebook |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.handouts` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, origin
FROM unishop.handouts
ORDER BY id;
```

Read the origin labels. A and B both come from Guide. C is from Poster.

### 2. Answer the question

```sql
SELECT DISTINCT origin, body
FROM unishop.handouts
ORDER BY origin;
```

Keep distinct pairs. Pencil and notebook now fit together. The project carries both named sources into the draft.

```json
[
  {
    "origin": "Guide",
    "body": "bring a pencil"
  },
  {
    "origin": "Poster",
    "body": "bring a notebook"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Inspect how this project handles evidence before presenting an answer. The demonstration uses only the records in your practice table.

Install local inference with `python -m pip install -r model-requirements.txt`. On first use, the project downloads pinned public ONNX weights from Hugging Face. Computation runs locally on the CPU without a model API key. The sample database receives the records and, for image search, the derived vectors. Treat generated language as a draft and compare it to the original source. See the [CLIP model](https://huggingface.co/Xenova/clip-vit-base-patch32) and [FLAN-T5 model](https://huggingface.co/Xenova/flan-t5-small) for model details.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Try two different messages from one guide. Keeping the message as part of the key protects useful differences.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
