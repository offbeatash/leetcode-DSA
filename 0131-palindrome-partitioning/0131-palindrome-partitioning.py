class Solution:
    def partition(self, s: str) -> list[list[str]]:
        result = []
        path = []

        def isPalindrome(sub):
            return sub == sub[::-1]

        def backtrack(start):
            if start == len(s):
                result.append(path[:])
                return 
            
            for end in range(start,len(s)):
                sub = s[start:end + 1]

                if isPalindrome(sub):
                    path.append(sub)

                    backtrack(end+1)

                    path.pop()

        backtrack(0)
        return result