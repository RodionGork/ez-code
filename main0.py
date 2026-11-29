import sys
from generated.ez_code import to_ast, ast_to_str

if len(sys.argv) < 2:
    print("specify input file and optionally output file...")
    sys.exit(1)

lang = 'py'
output = ''
if len(sys.argv) > 2:
    output, lang = sys.argv[2].split('.')


with open(sys.argv[1], 'r') as f:
    code = f.read()
ast = to_ast(code)
result = ast_to_str(ast, lang, 2, 1)

if output == '':
    print(result, end='')
else:
    with open(output + '.' + lang, 'w') as f:
        f.write(result)
