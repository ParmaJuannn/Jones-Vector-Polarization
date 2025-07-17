! Fortran Classes :D
module classes
    implicit none

! Build Classes ---------------------------------------------------------------
! Complex Class - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
    ! type cpx
    !     real :: re, im     
    !     contains
    !         procedure, pass :: cnorm
    !         procedure, pass :: cprint
    !         procedure, pass :: conj
    !         procedure, pass :: cadd
    !         procedure, pass :: csub
    !         procedure, pass :: csmult
    !         procedure, pass :: cmult
    ! end type
! 3D Complex Vector Class - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
    type cvector
        complex :: x, y, z
        contains    
            procedure, pass :: cvnorm
            procedure, pass :: cvprint
            procedure, pass :: cvadd
            procedure, pass :: cvsub
            procedure, pass :: cvsmult
            procedure, pass :: cvdot
    end type
! 3D Vector Class - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
    type vector
        real :: x, y, z
        contains    
            procedure, pass :: vnorm
            procedure, pass :: vprint
            procedure, pass :: vadd
            procedure, pass :: vsub
            procedure, pass :: vsmult
            procedure, pass :: vdot
            procedure, pass :: vcross
    end type
    type InputVec
        complex :: a, b
    endtype
! ! 2x2 Matrix Class - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - 
    type jmat
        complex :: aa, ab, ba, bb
        contains
            procedure, pass :: mprint
            procedure, pass :: msmult
            procedure, pass :: mmult
            procedure, pass :: madd
            procedure, pass :: msub
            procedure, pass :: mtrans
            procedure, pass :: mtrace
            procedure, pass :: minvt
    end type

    contains
! FUNCTIONS -------------------------------------------------------------------
! ! Complex Functions - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
!     ! Complex Norm
!     real function cnorm(cdum) result(cpxout)
!         implicit none
!         type(cpx) :: cdum
!         cpxout = sqrt(cdum%re**2 + cdum%im**2)
!         return
!     end function cnorm

!     ! Print Complex Number
!     subroutine cprint(cdum)
!        implicit none
!         class(cpx), intent(in) :: cdum
!         write(*,*) '(',cdum%re,', i',cdum%im,')'
!         return
!      end subroutine cprint

!     ! Complex Conjegate
!     function conj(cdum) result(cconj)
!         implicit none
!         type(cpx), intent(in) :: cdum
!         type(cpx) :: cconj
!         cconj%re = cdum%re
!         cconj%im = -cdum%im
!         return
!     end function conj

!     ! Complex Addition
!     function cadd(cdum,ca) result(caddout)
!         implicit none
!         type(cpx), intent(in) :: cdum, ca
!         type(cpx) :: caddout
!         caddout%re = cdum%re + ca%re
!         caddout%im = cdum%im + ca%im
!         return
!     end function cadd

!     ! Complex Subtraction
!     function csub(cdum,ca) result(csubout)
!         implicit none
!         class(cpx), intent(in) :: cdum, ca
!         type(cpx) :: csubout
!         csubout%re = cdum%re - ca%re
!         csubout%im = cdum%im - ca%im
!         return
!     end function csub

!     ! Scalar Multiplication    
!     function csmult(cdum,a) result(csmultout)
!         implicit none
!         type(cpx), intent(in) :: cdum
!         real, intent(in) :: a   ! Scalar
!         type(cpx) :: csmultout
!         csmultout%re = cdum%re * a
!         csmultout%im = cdum%im * a
!         return
!     end function csmult

!     ! Complex Multiplication    
!     function cmult(cdum,ca) result(cmultout)
!         implicit none
!         type(cpx), intent(in) :: cdum, ca
!         type(cpx) :: cmultout
!         cmultout%re = (cdum%re * ca%re) - (cdum%im * ca%im)
!         cmultout%im = (cdum%re * ca%im) + (cdum%im * ca%re)
!         return
!     end function cmult

    ! Assign Complex Parts/Real Parts Multiplication    
    real function cpxmult(cdum,ca) result(valout)
        implicit none
        complex :: cpx
        complex, intent(in) :: cdum, ca
        cpx%re = cdum%re * ca%re
        cpx%im = cdum%im * ca%im
        valout = cpx%re + cpx%im
        return
    end function cpxmult
! Vector Functions - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
    ! Norm    
    real function vnorm(dvec) result(vnormout)
        implicit none
        class(vector), intent(in) :: dvec
        vnormout = sqrt(dvec%x**2 + dvec%y**2 + dvec%z**2)
        return
    end function vnorm

!     ! Print 
    subroutine vprint(dvec)
       implicit none
        class(vector), intent(in) :: dvec
        write(*,*) '(',dvec%x,',',dvec%y,',',dvec%z,')'
        return
     end subroutine vprint

    ! Vector Addition
    function vadd(dvec,va) result(addout)
        implicit none
        class(vector), intent(in) :: dvec, va
        type(vector) :: addout
        addout%x = dvec%x + va%x
        addout%y = dvec%y + va%y
        addout%z = dvec%z + va%z
        return
    end function vadd

    ! Vector Subtraction
    function vsub(dvec,va) result(subout)
        implicit none
        class(vector), intent(in) :: dvec, va
        type(vector) :: subout
        subout%x = dvec%x - va%x
        subout%y = dvec%y - va%y
        subout%z = dvec%z - va%z
        return
    end function vsub

    ! Scalar Multiplication    
    function vsmult(dvec,a) result(smultout)
        implicit none
        type(vector) :: smultout
        class(vector), intent(in) :: dvec
        real, intent(in) :: a   ! Scalar
        smultout%x = dvec%x * a
        smultout%y = dvec%y * a
        smultout%z = dvec%z * a
        return
    end function vsmult

    ! Vector Dot Product
    real function vdot(dvec, va) result(vdotout) 
        implicit none
        class(vector), intent(in) :: dvec, va
        vdotout = (dvec%x * va%x) + (dvec%y * va%y) + (dvec%z * va%z)
        return
    end function vdot

    ! Vector Cross Product
    ! Only works in 3 or 7*(w/o Jacobian Identity) Dimentions *** Kinda Doesn't Work for Complex :(
    function vcross(dvec,va) result(vcrossout)
        implicit none
        class(vector), intent(in) :: dvec, va
        type(vector) :: vcrossout
        vcrossout%x = (dvec%y * va%z) - (dvec%z * va%y)
        vcrossout%y = (dvec%z * va%x) - (dvec%x * va%z)
        vcrossout%z = (dvec%x * va%y) - (dvec%y * va%x)
        return
    end function vcross
! Complex Vector Functions - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
    ! Norm    
    real function cvnorm(dvec) result(vnormout)
        implicit none
        class(cvector), intent(in) :: dvec
        vnormout = sqrt(dvec%x%re**2 + dvec%x%im**2 +dvec%y%re**2 + dvec%y%im**2 + dvec%z%re**2 + dvec%z%im**2)
        return
    end function cvnorm

!     ! Print 
    subroutine cvprint(dvec)
       implicit none
        class(cvector), intent(in) :: dvec
        write(*,*) '(',dvec%x%re,'+ i',dvec%x%im,',',dvec%y%re,'+ i',dvec%y%im,',',dvec%z%re,'+ i',dvec%z%im,')'
        return
     end subroutine cvprint

    ! Vector Addition
    function cvadd(dvec,va) result(addout)
        implicit none
        class(cvector), intent(in) :: dvec, va
        type(cvector) :: addout
        addout%x = dvec%x + va%x
        addout%y = dvec%y + va%y
        addout%z = dvec%z + va%z
        return
    end function cvadd

    ! Vector Subtraction
    function cvsub(dvec,va) result(subout)
        implicit none
        class(cvector), intent(in) :: dvec, va
        type(cvector) :: subout
        subout%x = dvec%x - va%x
        subout%y = dvec%y - va%y
        subout%z = dvec%z - va%z
        return
    end function cvsub

    ! Scalar Multiplication    
    function cvsmult(dvec,a) result(smultout)
        implicit none
        type(cvector) :: smultout
        class(cvector), intent(in) :: dvec
        real, intent(in) :: a   ! Scalar
        smultout%x = dvec%x * a
        smultout%y = dvec%y * a
        smultout%z = dvec%z * a
        return
    end function cvsmult

    ! Vector Dot Product
    real function cvdot(dvec, va) result(vdotout) 
        implicit none
        class(cvector), intent(in) :: dvec, va
        vdotout = (dvec%x * CONJG(va%x)) + (dvec%y * CONJG(va%y)) + (dvec%z * CONJG(va%z))
        return
    end function cvdot

! ! 2x2 Matrix Functions - - - - - - - - - - - - - - - - - - - - - - - - - - - - 
!   Print
    subroutine mprint(dmat)
         implicit none
        class(jmat), intent(in) :: dmat
        write(*,*) '[(',dmat%aa%re,'+ i',dmat%aa%im,',',dmat%ab%re,'+ i',dmat%ab%im,'),('&
                      &,dmat%ba%re,'+ i',dmat%ba%im,',',dmat%bb%re,'+ i',dmat%bb%im,')]'
        return
    end subroutine mprint 

    ! Matrix Multiplication
    function mmult(dmat,jma) result(mmultout)
        class(jmat), intent(in) :: dmat, jma
        type(jmat) :: mmultout
        mmultout%aa = dmat%aa * jma%aa + dmat%ab * jma%ba
        mmultout%ab = dmat%aa * jma%ab + dmat%ab * jma%bb
        mmultout%ba = dmat%ba * jma%aa + dmat%bb * jma%ba
        mmultout%bb = dmat%ba * jma%ab + dmat%bb * jma%bb
        return
    end function mmult

    ! Scaler Multiplication
    function msmult(dmat,C) result(msmultout)
        class(jmat), intent(in) :: dmat
        real, intent(in) :: C
        type(jmat) :: msmultout
        msmultout%aa = C*dmat%aa
        msmultout%ab = C*dmat%aa
        msmultout%ba = C*dmat%ba
        msmultout%bb = C*dmat%ba
        return
    end function msmult
    
    ! Addition
    function madd(dmat,jma) result(maddout)
        class(jmat), intent(in) :: dmat, jma
        type(jmat) :: maddout
        maddout%aa = dmat%aa + jma%aa
        maddout%ab = dmat%ab + jma%ab
        maddout%ba = dmat%ba + jma%ba
        maddout%bb = dmat%bb + jma%bb 
        return
    end function madd

    ! Subtraction
    function msub(dmat,jma) result(msubout)
        class(jmat), intent(in) :: dmat, jma
        type(jmat) :: msubout
        msubout%aa = dmat%aa - jma%aa
        msubout%ab = dmat%ab - jma%ab
        msubout%ba = dmat%ba - jma%ba
        msubout%bb = dmat%bb - jma%bb 
        return
    end function msub

    ! Transpose
    function mtrans(dmat) result(mtransout)
        class(jmat), intent(in) :: dmat
        type(jmat) :: mtransout
        mtransout%aa = dmat%aa
        mtransout%ab = dmat%ba
        mtransout%ba = dmat%ab
        mtransout%bb = dmat%bb
        return
    end function mtrans

    ! Trace
    real function mtrace(dmat) result(mtraceout)
        class(jmat), intent(in) :: dmat
        mtraceout = dmat%aa + dmat%bb
        return
    end function mtrace

    ! Inversion
    function minvt(dmat) result(minvtout)
        class(jmat), intent(in) :: dmat
        type(jmat) :: minvtout
        real :: norm
        norm = dmat%aa * dmat%bb - dmat%ab * dmat%ba
        minvtout%aa = 1/norm * dmat%bb
        minvtout%ab = -1/norm * dmat%ab
        minvtout%ba = -1/norm * dmat%ba 
        minvtout%bb = 1/norm * dmat%aa
        return
    end function minvt

! Other --------------------------------------------------------------------
! Conversions - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
    function vectomat(A,B) result(matout)
        real, intent(in) :: A,B
        type(jmat) :: matout
        matout%aa = A
        matout%ab = 0.0
        matout%ba = B
        matout%bb = 0.0
        return
    end function vectomat

    function mattovec(dmat) result(vecout)
        class(jmat), intent(in) :: dmat
        type(vector) :: vecout
        if (dmat%ab/=0.0 .OR. dmat%bb/=0.0) then
            write(*,*) "Components a_12 or a_21 are not 0. Data will be lost during conversion."
        end if
        vecout%x = dmat%aa
        vecout%y = dmat%ba
        vecout%z = 0.0
        return
    end function mattovec
    
    function MatVecMult(vecin, matin) result(vecout)
        type(cvector), intent(in) :: vecin
        type(jmat), intent(in) :: matin
        type(cvector) :: vecout
        vecout%x = vecin%x
        vecout%y = vecin%y * matin%aa + vecin%z * matin%ba
        vecout%z = vecin%y * matin%ab + vecin%z * matin%bb
        return
    end function MatVecMult
    ! subroutine ComplexRules
    !     type(vector)
    !     if () then
            
    !     else if () then
        
    !     else

    !     end if

    ! end subroutine ComplexRules

end module classes
