
I used gfortran as a compiler
use "make" to compile the source file
use ./a.out when wanting to see the array of the walkers’ information
use .a/out > data.xyz when wanting to see the walkers visually

When wanting to change the size of the grid, change N. 
  I used N=8, N=5
When wanting to change the amount of walkersm change M
  I used M=6 and M=15
When wanting to make some walker vaccinated change start=2 to start=3
When wanting to change the probability of getting sick, change p_c. 
  NOTE: the actual probability is p_c-p_h because of the way I decided to randomize the probability
  I used p_c=0.5 and p_c=0.9 (probabilities 40% and 80%)
When wanting to change the amount of timesteps change t 
  I used t=8 and t=25
