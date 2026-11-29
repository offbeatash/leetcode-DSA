class Solution:
    def combinationSum(self, candidates: list[int], target: int) -> list[list[int]]:
        result = []
        current = []

        def backtrack(start, remaining):
            if remaining == 0:
                result.append(current.copy())
                return

            for i in range(start, len(candidates)):
                if candidates[i] > remaining:
                    continue
                
                current.append(candidates[i])

                backtrack(i, remaining - candidates[i])
                
                current.pop()
        
        backtrack(0, target)
        return result