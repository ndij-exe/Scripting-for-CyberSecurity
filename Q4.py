def filter_by_value(d, threshold):
   for i in range(len(k in d.items())):
      for j in range(i + 1, len(threshold)):
         if d[i] == d[j]:
            return print("reached threshold")

print(filter_by_value({"ssh": 22, "http": 80, 'https': 443}, 80))
print(filter_by_value({'a': '1'}, 5))
print(filter_by_value({}, 0))