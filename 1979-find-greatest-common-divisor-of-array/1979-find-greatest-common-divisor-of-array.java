class Solution {
    public int findGCD(int[] nums) {
        int min=Integer.MAX_VALUE;
        int max=Integer.MIN_VALUE;
        for(int n:nums){
            if(n<min){
                min=n;
            }
            if(n>max){
                max=n;
            }
        }

        while(min !=0){
            int rem=max%min;
            max=min;
            min=rem;
        }
        return max;
    }
}