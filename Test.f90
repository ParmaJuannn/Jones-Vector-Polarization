! Test Program :D
program Test
    use VectorClass
    implicit none

        type(vector) :: VecA = vector(-1.0,3.0,4.0)
       ! type(vector) :: VecB = vector(2.0,0.0,0.25)
        type(vector) :: VecOut

       ! call VecOut%vprint()
       ! write(*,*) "A + B = ", VecOut%add(VecA,VecB)

        VecOut = VecA
        call VecOut%print()

    stop 0
end program Test