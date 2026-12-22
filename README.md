# Asterfusion Data Technologies YANG Repository

This repository contains the YANG models published by Asterfusion Data Technologies.

# YANG Directory Copier

A simple bash script to copy YANG model directories for a **single specified vendor or standard type** (e.g., `asternos`, `openconfig`. Currently, only `asternos` is supported.) into a unified `yang/` output directory.

---

## Usage

```bash
./copy_yang.sh <type>
```
## Example
```bash
./copy_yang.sh asternos

All YANG files for 'asternos' has been copyed to ./yang/
```