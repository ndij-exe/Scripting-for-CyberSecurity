def is_anagram(item1, item2):
    cleaned1 = item1.lower().replace(" ", "")
    cleaned2 = item2.lower().replace(" ", "")
    if sorted(set(cleaned1)) == sorted(set(cleaned2)):
        print("True")
    else:
        print("False")

print(is_anagram("Listen","Silent"))
print(is_anagram("Dormitory", "Dirty Room"))
print(is_anagram("python", "typhoon"))
print(is_anagram("", ""))
    