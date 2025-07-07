! Test Program :D
program Test
    use VectorClass
    implicit none

        type(vector) :: VecA = vector(-1.0,3.0,4.0)
        type(vector) :: VecB = vector(2.0,0.0,0.25)
        type(vector) :: VecOut

        VecOut = VecA%add(VecB)
        call VecOut%print()

    stop 0
end program Test
