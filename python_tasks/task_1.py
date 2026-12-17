CDS_FILE = 'data/task1/cds.fa'
CODON_TABLE_FILE = 'data/task1/codon_table.txt'
CODON_LENGTH = 3


codon_table = {}
with open(CODON_TABLE_FILE, 'r') as f:
    for line in f:
        line = line.strip()
        if line:
            codon, acid = line.split()
            codon_table[codon] = acid

with open(CDS_FILE, 'r') as f:
    sequence = ''.join(line.strip() for line in f if not line.startswith('>'))

codons = [sequence[i : i+CODON_LENGTH] for i in range(0, len(sequence), CODON_LENGTH)]

codon_count = {k: 0 for k in codon_table}
for codon in codons:
    codon_count[codon] += 1

acid_to_codons = {}
for codon, acid in codon_table.items():
    if acid != '*':
        acid_to_codons.setdefault(acid, []).append(codon)

best_codon = {}
for acid, acid_codons in acid_to_codons.items():
    best = None
    for codon in sorted(acid_codons):
        if best is None or codon_count[codon] > codon_count[best]:
            best = codon
    best_codon[acid] = best

for acid, codon in sorted(best_codon.items()):
    print(f'{acid} {codon} {codon_count[codon]}')
