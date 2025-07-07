! Test Program :D
program Test
    use vectorclass
    implicit none

        type(vector) :: VecA = vector(-1.0,3.0,4.0)
        type(vector) :: VecB = vector(2.0,0.0,0.25)
        type(vector) :: VecOut, VecPut

        real :: C = 3.0, D = -2.0
        real :: Out

        VecOut = VecA%cross(VecB)

        call VecA%print()
        call VecB%print()
        call VecOut%print()

    stop 0
end program Test