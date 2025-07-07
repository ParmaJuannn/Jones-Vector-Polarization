! Building a 3D Vector Class for Fortran
module vectorclass
    implicit none
! Build Vector Class
    type vector
        real :: x
        real :: y
        real :: z
    contains
        procedure, pass :: norm
        procedure, pass :: print
        procedure, pass :: add
        procedure, pass :: sub
        procedure, pass :: smult
        procedure, pass :: dot
        procedure, pass :: cross
! ...  
    end type

        type matrix
        real :: ...

    contains
        procedure, pass :: ...

! ...  
    end type


contains




! Vector Functions
    ! Norm    
    real function norm(dvec)
        implicit none
        class(vector), intent(in) :: dvec
        norm = sqrt(dvec%x**2 + dvec%y**2 + dvec%z**2)
        return
    end function norm

    ! Print 
    subroutine print(dvec)
       implicit none
        class(vector), intent(in) :: dvec
        write(*,*) '(',dvec%x,',',dvec%y,',',dvec%z,')'
        return
    end subroutine print

    ! Vector Addition
    function add(dvec,va) result(addout)
        implicit none
        class(vector), intent(in) :: dvec, va
        type(vector) :: addout
        addout%x = dvec%x + va%x
        addout%y = dvec%y + va%y
        addout%z = dvec%z + va%z
        return
    end function add

    ! Vector Subtraction
    function sub(dvec,va) result(subout)
        implicit none
        class(vector), intent(in) :: dvec, va
        type(vector) :: subout
        subout%x = dvec%x - va%x
        subout%y = dvec%y - va%y
        subout%z = dvec%z - va%z
        return
    end function sub

    ! Scalar Multiplication    
    function smult(dvec,a) result(smultout)
        implicit none
        type(vector) :: smultout
        class(vector), intent(in) :: dvec
        real, intent(in) :: a   ! Scalar
        smultout%x = dvec%x * a
        smultout%y = dvec%y * a
        smultout%z = dvec%z * a
        return
    end function smult

    ! Vector Dot Product
    real function dot(dvec, va) result(vdotout) 
        implicit none
        class(vector), intent(in) :: dvec, va
        vdotout = (dvec%x * va%x) + (dvec%y * va%y) + (dvec%z * va%z)   
        return
    end function dot

    ! Vector Cross Product
    ! Only works in 3 or 7*(w/o Jacobian Identity) Dimentions
        function cross(dvec,va) result(vcrossout)
        implicit none
        class(vector), intent(in) :: dvec, va
        type(vector) :: vcrossout
        vcrossout%x = (dvec%y * va%z) - (dvec%z * va%y)
        vcrossout%y = (dvec%z * va%x) - (dvec%x * va%z)
        vcrossout%z = (dvec%x * va%y) - (dvec%y * va%x)
        return
    end function cross

end module VectorClass