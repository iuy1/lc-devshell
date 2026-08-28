#include <cstddef>
#include <map>
#include <print>
#include <ranges>
#include <vector>

using namespace std;

class Solution {
public:
  vector<int> twoSum(vector<int> &nums, int target) {
    map<int, size_t> visited;
    for (auto [i, num] : nums | ranges::views::enumerate) {
      auto expect = target - num;
      if (visited.contains(expect)) {
        return {static_cast<int>(visited[expect]), static_cast<int>(i)};
      }
      visited[num] = i;
    }
    return {};
  }
};

#include <gtest/gtest.h>

class Fix : public testing::Test, public Solution {};

TEST_F(Fix, 1) {
  vector n{1, 2, 3};
  auto r = twoSum(n, 3);
  vector e{0, 1};
  EXPECT_EQ(r, e);
  println("{}", r);
}
