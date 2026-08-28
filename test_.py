import pytest
import numpy as np
from typing import List


class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:
        visited = dict()
        for i, num in enumerate(nums):
            expect = target - num
            if expect in visited:
                return [visited[expect], i]
            visited[num] = i
        return []


@pytest.fixture
def s():
    return Solution()


def test_1(s):
    assert s.twoSum([1, 2, 3], 3) == [0, 1]


if __name__ == "__main__":
    pytest.main([__file__, "-s"])
