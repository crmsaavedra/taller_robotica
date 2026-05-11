import os

for i in range(1, 7):
    filename = f'pistas_ras/pista{i}.html'
    if not os.path.exists(filename): continue
    with open(filename, 'r', encoding='utf-8') as f:
        content = f.read()
        start = content.find('<svg')
        end = content.find('</svg>') + 6
        if start != -1 and end != -1:
            svg_content = content[start:end]
            with open(f'pistas_ras/pista{i}.svg', 'w', encoding='utf-8') as out:
                out.write(svg_content)
print("Extracted all SVGs")
