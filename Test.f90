! Test Program :D
program Test
    use classes
    implicit none

        type(vector) :: VecA = vector((1.0,1.0), (2.0,2.0), (3.0, 3.0))
        type(vector) :: VecB = vector((1.0,1.0), (0.5,0.5), (-1.0, -1.0))
        type(vector) :: OutVec 

        real :: Out

        Out = VecA%vnorm()
        call VecA%vprint()

        write(*,*) Out

    stop 0
end program Test
