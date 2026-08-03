import re
d = open('math-docs/examples/hyperbolic-geometry-revision.pdf', 'rb').read()
pages = len(re.findall(rb'/Type\s*/Page(?!s)', d))
print(f'Size: {len(d)/1024:.1f} KB, Pages: {pages}')
