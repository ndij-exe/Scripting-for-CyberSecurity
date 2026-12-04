def three_sum(nums):
    for i in range(len(nums)):
        for j in range(i + 1, len(nums)):
            for k in range(j + 1, len(nums)):
                if nums[i] + nums[j] + nums[k] == 0:
                    return [i, j, k]

print(three_sum([-1,0,1,2,-1,-4]))
print(three_sum([-4,-2,-2,-2,0,1,2,2,2,3,3,4,4,6,6]))
