
try:
    with open('build_verbose.log', 'r', encoding='utf-8', errors='ignore') as f:
        content = f.read()
        idx = content.find("What went wrong:")
        if idx != -1:
            print("FOUND ERROR DETAILS:")
            print(content[idx:idx+500])
        else:
            print("Could not find 'What went wrong:'. Dumping FAILURE section.")
            idx = content.find("FAILURE:")
            if idx != -1:
                print(content[idx:idx+500])
except Exception as e:
    print(f"Error: {e}")
