dict1 = ({'a': 1, 2: 'b'})
swapped1 = {v: k for k, v in dict1.items()}
print(swapped1)
'''{1: 'a', 'b': 2}'''

dict2 = ({'admin': 'S001', 'guest': 'S002'})
swapped2 = {v: k for k, v in dict2.items()}
print(swapped2)
'''{'S001': 'admin', 'S002': 'guest'}'''