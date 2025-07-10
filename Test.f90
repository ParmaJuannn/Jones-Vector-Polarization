! Test Program :D
program Test
    use classes
    implicit none

        type(jmat) :: MatA = jmat(1.0, 2.0, 3.0, 4.0)
        type(jmat) :: JVec = jmat(0.5, 0.0, -1.0, 0.0)
        type(jmat) :: OutMat

        type(vector) :: VecA = vector(1.0, 2.0, 3.0)
        type(vector) :: VecB = vector(1.0, 0.5, -1.0)
        type(vector) :: OutVec 

        real :: Out

        OutMat = MatA%minvt()

        call MatA%mprint()
        !call JVec%mprint()
        call OutMat%mprint()



        !write(*,*) Out

    stop 0
end program Test
