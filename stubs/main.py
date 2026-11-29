def readinput(name):
    try:
        with open(name, 'r') as f:
            return f.read()
    except Exception as e:
        return ''
def autorun(code):
    try:
        exec(code, {})
        sys.exit(0)
    except Exception as e:
        print(f"Error: {e}")
        exit(1);
res = main(sys.argv[1:], 'py')
if res != '':
    with open(outfile, 'w') as f:
        f.write(res)
