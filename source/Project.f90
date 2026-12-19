program walkers
    use mtmod !using the module for the random number generator
    implicit none

    !Defining all the variables
    integer :: x, y, N, M, t, start
    real :: r, p_h, p_c
    integer :: state, placed
    integer i,j
    integer, allocatable :: a(:,:)

    !Defining N=side of the grid and M=amount of walkers
    N = 8
    M = 6
    allocate(a(3,M))
    a = 0

    !Calling the randomly generated seed (with a random number)
    call sgrnd(5647564)

    !1=healthy, 2=sick, 3=immune
    placed = 0
    !Change start to three to get some immmune walkers at the beginning
    start=2

    !Do-loop for placing the walkers (random integer)
    do i=1,M

        state = igrnd(1, start) 
        placed = placed + 1
        !Randomizing the coordinates 
        x = igrnd(1,N)
        y = igrnd(1,N)

        !Defining the places of things in the array
        a(1,i) = x
        a(2,i) = y
        a(3,i) = state

    end do

    print *, M
    print *, "Step 0"
    call print_arr(a, 3, M)

    do t=1,8 !timesteps
        do i=1,M
            r = grnd()
            if (0 <= r .and. r < 0.2) then
                a(1,i)=mod(a(1,i)+1,N) + 1  !mod-function for if the walker goes off the grid
            else if (0.2 <= r .and. r < 0.4) then
                a(1,i)=mod(a(1,i)-1,N) + 1
            else if (0.4 <= r .and. r < 0.6) then
                a(2,i)=mod(a(2,i)+1,N) + 1
            else if (0.6 <= r .and. r < 0.8) then
                a(2,i)=mod(a(2,i)-1,N) + 1
            end if 
        end do

        !p_h=probability to heal = 0.2
        !p_c=probability to get sick = 0.4

        p_h=0.1
        p_c=0.9 !the probability is always p_c-p_h

        
        do i=1,M
            r = grnd()
            !healing
            if (a(3,i) == 2) then
                if (0 <= r .and. r < p_h) then
                    a(3,i)=3
                end if
            else if (a(3,i) == 1) then
                do j = 1,M
                    if(i/=j .and. a(3,j) == 2) then
                        if (a(1,i) == a(1,j) .and. a(2,i) == a(2,j)) then
                            if (p_h <= r .and. r < p_c) then
                                a(3,i)=2
                            end if
                        end if
                    end if
                end do
            end if
        end do     


        !print* , ""
        print *, M
        print *, "Step", t
        call print_arr(a, 3, M)
    end do
        

end program walkers


subroutine print_arr(arr, c, r)
    implicit none
    integer, intent(in) :: c, r, arr(c, r)
    integer :: i
    !print *, "          x           y           state"
    do i=1,r
        print *, arr(3,i), arr(1,i), arr(2,i), 0
    end do

end subroutine print_arr