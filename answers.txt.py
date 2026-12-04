'''Q1
command:
def square(numbers):
    return [n * n for n in numbers ]

print(square([1, -2, 3, 4]))
print(square([-2, 8, 6]))
print(square([]))

answer:
[1, 4, 9, 16]
[4, 64, 36]
[]
'''


'''
Q2

command:
def common_items(items, items2):
    return sorted(set(items)), sorted(set(items2))

print(common_items([3, 1, 2, 3], [2, 3, 4]))
print(common_items(["ssh", "ftp"], ["http", "ssh"]))
print(common_items([1], []))



answers:
([1, 2, 3], [2, 3, 4])
(['ftp', 'ssh'], ['http', 'ssh'])
([1], [])
'''



'''
Q3

command:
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

answers:
None
True
None
True
None
True
None
'''

'''
q5
command:
def longest_word(text):
    words = text.split()
    longest = ""
    for w in words:
        if len(w) > len(longest):
         return print(longest, words, w)

print(longest_word("scan the network quickly"))
print(longest_word("cat dog"))               
print(longest_word(""))

answers:
 ['scan', 'the', 'network', 'quickly'] scan
None
 ['cat', 'dog'] cat
None
None
'''


'''
q6
command:
def three_sum(nums):
    for i in range(len(nums)):
        for j in range(i + 1, len(nums)):
            for k in range(j + 1, len(nums)):
                if nums[i] + nums[j] + nums[k] == 0:
                    return [i, j, k]

print(three_sum([-1,0,1,2,-1,-4]))
print(three_sum([-4,-2,-2,-2,0,1,2,2,2,3,3,4,4,6,6]))

answers:
[0, 1, 2]
[0, 1, 13]
'''