def common_items(items, items2):
    return sorted(set(items)), sorted(set(items2))

print(common_items([3, 1, 2, 3], [2, 3, 4]))
print(common_items(["ssh", "ftp"], ["http", "ssh"]))
print(common_items([1], []))