TEMPLATE_FILE = 'data/task2/template.fa'
PRIMERS_FILE = 'data/task2/primers.txt'
COMPLEMENT = {'A': 'T', 'T': 'A', 'C': 'G', 'G': 'C'}


with open(TEMPLATE_FILE, 'r') as f:
    template = ''.join(line.strip() for line in f if not line.startswith('>'))

with open(PRIMERS_FILE, 'r') as f:
    forward_primer, reverse_primer = (line.strip() for line in f)

reverse_complement = ''.join(COMPLEMENT[base] for base in reversed(reverse_primer))
forward_pos = template.find(forward_primer)
reverse_pos = template.find(reverse_complement, forward_pos + len(forward_primer))

if 0 <= forward_pos < reverse_pos:
    amplicon = template[forward_pos : reverse_pos + len(reverse_complement)]
    print(f'{len(amplicon)} {amplicon}')
else:
    print('no product')
