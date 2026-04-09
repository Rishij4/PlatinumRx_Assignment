# 02 Remove_Duplicates
def remove_duplicates(s):
    res=""
    for c in s:
        if c not in res:
            res+=c
    return res

print(remove_duplicates("programming"))
