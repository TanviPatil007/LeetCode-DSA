class Solution {
    public boolean isPrime(int n){
        //boolean flag=true;
        //if(n%2==0) return false;
        for(int i=3;i*i<=n;i=i+2){
            if(n%i==0){
                return false;
            }
        }
        return true;
        
    }
    public int countPrimes(int n) {
        int cnt=0;
        if(n<2){
            return 0;
        }
        for(int i=1;i<n;i++){
            if(i==1){
                continue;
            }
            else if(i==2||i==3){
                cnt++;
            }
            else if(i%2==0){
                continue;
            }
            else if(isPrime(i)){
                cnt++;
            }
        }
        
        return cnt;
    }
}