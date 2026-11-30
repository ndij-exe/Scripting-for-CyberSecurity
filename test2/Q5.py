text = ("The cat and the hat")

words = text.lower().split()
freq = {}
for w in words:
    freq[w] = freq.get(w, 0) + 1


for w, count in freq.items():
    if count > 0:
        print(w, count)

'''
the 2
cat 1
and 1
hat 1
'''


