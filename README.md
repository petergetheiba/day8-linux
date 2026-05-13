
# Day 8 - Variables & User Input

## Author
**Peter Kamanda** | Veterinarian → Data Engineer in Progress
📍 Nairobi, Kenya 
🐾 Documenting my journey daily — Linux, Git & real mistakes
🔗 GitHub: github.com/petergetheiba

## What I Learned
- Variables — storing and reading information in bash
- Special variables — $USER $HOME $PWD $? $1 $#
- Command substitution — storing command output with $()
- User input — collecting data interactively with read
- Arithmetic — computing with $(( ))
- Building a complete interactive script from scratch


## Why Variables Matter to a Data Engineer
Every data pipeline uses variables — file paths,
database names, dates, connection strings, record counts.
Instead of hardcoding the same value 20 times you store
it in a variable once and use it everywhere.

When you change the input directory you change ONE line.
The entire pipeline updates automatically.
That is the power of variables in real DE work.

## Concepts I Practiced

### Creating and Reading Variables
```bash
name="Peter"              # create variable
echo $name                # read variable
echo "${name}kg"          # variable inside text
```

### Special Built-in Variables
```bash
$USER    # current logged in user
$HOME    # home directory
$PWD     # current working directory
$?       # exit status of last command
$1 $2    # script arguments
```

### Command Substitution
```bash
today=$(date +%Y-%m-%d)           # store date
row_count=$(wc -l < file.csv)     # store line count
username=$(whoami)                 # store username
```

### User Input
```bash
read -p "Enter name: " name       # prompt and store
read -sp "Enter password: " pass  # silent input
```

### Arithmetic
```bash
echo $((5 + 3))                   # → 8
data_count=$((record_count - 1))  # subtract header
count=$((count + 1))              # increment
```

## What I Built
A complete interactive veterinary patient intake system
combining variables, user input, logging and pipeline
summary into one unified script — day8_main.sh

## System Flow

```
========================================
  Kamanda Veterinary Clinic
  Configuration variables loaded
========================================
         ↓
--- PATIENT INTAKE FORM ---
  read -p collects patient details
  one question at a time
         ↓
========================================
  PATIENT RECORD GENERATED
  variables displayed in formatted output
  Record saved to records/DATE_NAME.txt
========================================
         ↓
========================================
  PIPELINE SUMMARY
  record count, log file, directories
========================================
  Done! ✓
```
## Project Structure

```
day8-linux/
├── day8_main.sh                    # main combined script
├── records/
│   ├── 2026-05-11_simba.txt        # patient record 1
│   └── 2026-05-11_bella.txt        # patient record 2
├── logs/
│   └── pipeline_TIMESTAMP.log      # auto-generated log
├── data/                           # input directory
├── output/                         # output directory
└── README.md                       # documentation
```


## Key Insight from Today
The most important thing I learned today:

```bash
TODAY=$(date +%Y-%m-%d)
record_file="records/${TODAY}_${patient_name}.txt"
```

By combining a date variable with a patient name variable
the system automatically creates a unique filename for
every patient every day — no manual naming, no overwriting,
no duplicates. This is exactly how production data pipelines
name their output files automatically.

## The Vet Meets Data Engineering Angle
In my veterinary clinic patient records are created
manually — paper forms, handwritten notes, manual filing.
Today I automated that entire process in bash.

The script:
- Asks the right questions in the right order
- Stores every answer automatically
- Generates a formatted record
- Saves it with a unique dated filename
- Logs the entire process

What took 10 minutes of paperwork now takes 2 minutes
of typing. Scale that to 600 animals on my poultry farm
or 10,000 livestock across a county — that is the real
value of data engineering in animal health.

## Mistakes I Made & Fixed
| Mistake | What Happened | Fix |
|---|---|---|
| `name = "Peter"` spaces around = | Error: command not found | `name="Peter"` no spaces |
| `./day8_main.sh` from wrong directory | No such file or directory | Always `cd ~/day8-linux` first |
| Typed "simba" for all fields while testing | Funny but valid — script worked correctly | This was intentional breaking to test |
| Two separate scripts causing duplicate header | Clinic name appeared twice | Combined everything into one script |

## Days 3 to 8 — The Full Journey

```
Day 3 → find files
Day 4 → secure files
Day 5 → filter data
Day 6 → transform data
Day 7 → pipe and log data
Day 8 → automate with variables and scripts

## Quick Reference Card

```bash
# ─────────────────────────────────────────
# VARIABLES & USER INPUT QUICK REFERENCE
# ─────────────────────────────────────────

# CREATING VARIABLES
name="Peter"              # string variable
weight=12                 # number variable
TODAY=$(date +%Y-%m-%d)  # store command output

# READING VARIABLES
echo $name                # basic read
echo "${name}kg"          # variable inside text
echo "Hello $name"        # variable in sentence

# SPECIAL BUILT-IN VARIABLES
$USER    # current logged in user
$HOME    # home directory path
$PWD     # current working directory
$0       # name of the script
$1 $2    # arguments passed to script
$#       # number of arguments
$?       # exit status of last command (0=success)

# USER INPUT
read name                          # basic input
read -p "Enter name: " name        # with prompt
read -sp "Enter password: " pass   # silent input
read -t 10 -p "Enter: " name       # with timeout

# COMMAND SUBSTITUTION
today=$(date +%Y-%m-%d)
count=$(wc -l < file.csv)
user=$(whoami)

# ARITHMETIC
echo $((5 + 3))           # addition     → 8
echo $((10 - 4))          # subtraction  → 6
echo $((3 * 4))           # multiply     → 12
echo $((10 / 3))          # divide       → 3
echo $((10 % 3))          # remainder    → 1
count=$((count + 1))      # increment

# VARIABLE RULES
name="Peter"   # ✅ no spaces around =
name = "Peter" # ❌ spaces cause errors
$NAME          # ⚠️  different from $name — case sensitive
# ─────────────────────────────────────────
```

## My Background
Veterinarian transitioning into Data Engineering.
Currently: ALX Professional Foundations + self-learning Linux.
Running a commercial layer farm of 600 ISA Brown hens.
Documenting my journey daily on TikTok and LinkedIn.

## Resources
- [GitHub Profile](https://github.com/petergetheiba)
