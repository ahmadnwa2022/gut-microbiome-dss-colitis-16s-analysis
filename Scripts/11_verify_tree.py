from skbio import TreeNode
from pathlib import Path

tree = TreeNode.read("Results/Phylogenetic_Tree/tree.nwk")

fasta = Path("Results/ASV_Sequences/dna-sequences.fasta")

asv_ids = {
    line[1:].split()[0]
    for line in fasta.read_text().splitlines()
    if line.startswith(">")
}

tips = [tip.name for tip in tree.tips()]
tree_ids = set(tips)

missing = asv_ids - tree_ids
extra = tree_ids - asv_ids

print("Expected ASVs:", len(asv_ids))
print("Tree tips:", len(tips))
print("Unique tree identifiers:", len(tree_ids))
print("Missing ASVs:", len(missing))
print("Unexpected tree identifiers:", len(extra))
print("Root children:", len(tree.children))

if not missing and not extra and len(tips) == len(asv_ids):
    print("PASS: All ASVs are represented in the tree.")
else:
    print("WARNING: Tree identifiers require investigation.")
