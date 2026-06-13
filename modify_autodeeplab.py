import re

with open('/scratch/ajin/Autodeeplab/modified/auto_deeplab.py', 'r') as f:
    content = f.read()

# Modify __init__ signature
content = content.replace(
    'def __init__(self, num_classes, num_layers, criterion=None, filter_multiplier=8, block_multiplier=5, step=5, cell=cell_level_search.Cell):',
    'def __init__(self, num_classes, num_layers, criterion=None, filter_multiplier=8, block_multiplier=5, step=5, cell=cell_level_search.Cell, lora_rank=0):\n        self.lora_rank = lora_rank'
)

# Modify cell instantiations. They look like:
# self._filter_multiplier)
# self._filter_multiplier * 2)
# self._filter_multiplier * 4)
# self._filter_multiplier * 8)
# but only when they are the last argument to `cell(`.
# We can just replace those specific strings.
replacements = {
    'self._filter_multiplier)': 'self._filter_multiplier, lora_rank=self.lora_rank)',
    'self._filter_multiplier * 2)': 'self._filter_multiplier * 2, lora_rank=self.lora_rank)',
    'self._filter_multiplier * 4)': 'self._filter_multiplier * 4, lora_rank=self.lora_rank)',
    'self._filter_multiplier * 8)': 'self._filter_multiplier * 8, lora_rank=self.lora_rank)'
}

for old, new in replacements.items():
    content = content.replace(old, new)

with open('/scratch/ajin/Autodeeplab/modified/auto_deeplab.py', 'w') as f:
    f.write(content)
