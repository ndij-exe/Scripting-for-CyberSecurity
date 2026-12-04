def longest_word(text):
    words = text.split()
    longest = ""
    for w in words:
        if len(w) > len(longest):
         return print(longest, words, w)

print(longest_word("scan the network quickly"))
print(longest_word("cat dog"))               
print(longest_word(""))