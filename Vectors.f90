! Alex Prencis
! 7/17/2025 (Version 2.0)
! 3D Animation Test
!==============================================================================
program JonesVectorsSim
! Import Mods
    use gnustyle
    use settings, only : pi, e, minx, maxx, frames
    use settings, only : Electric, Magnetic, JonesMat, theta, phix, phiy, phiz, omega, lambda
    use settings, only : n => resolution
    use classes
    implicit none
! Variables - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
    integer :: LUNin, t, i

    real :: x, dx
    real :: tR, framesR
    real :: relomega, wavenum

    character(5) :: fString, tString
    character(12) :: dataname
    character(13) :: framename

    type(InputVec) :: Wave
    type(vector) :: vecEF, vecMF, vecS
    type(cvector) :: cvecEF, cvecMF
    type(jmat) :: RotMat, NegRotMat

! Initializations - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
    ! Type Conversions
    tString = "1"
        framesR = frames * 1.0
    write(fString, '(i5)') frames
    ! Constants
    relomega = omega/framesR
    wavenum = (2.0*PI)/lambda
    RotMat = jmat(cos(theta), -sin(theta), sin(theta), cos(theta))
    NegRotMat = jmat(cos(-1.0*theta), -sin(-1.0*theta), sin(-1.0*theta), cos(-1.0*theta))
    ! Step Sizes
    dx = (maxx - minx)/n
    
! Make Animation Data and Frame Folders
    call system('mkdir dataANI')    
    call system('mkdir framesANI')
! Data Computation ------------------------------------------------------------
    ! Plotting Frames
        do t = 1, frames
            tR = t*1.0
            ! Data Filenames
            write(dataname, '(a, i4.4, a)') 'data', t, '.dat' 

        ! Data for datafiles
            open (newunit = LUNin, file = 'dataANI/'//dataname)        
            x = minx
        ! Plotting Points
            do i = 1, n
                ! Complex Geometrical Wave Equations
                Wave = InputVec(CMPLX(6.0*cos(wavenum*x + relomega*tR + phiy), 6.0*sin(wavenum*x + relomega*tR + phiy)),&
                                CMPLX(6.0*cos(wavenum*x + relomega*tR + phiz), 6.0*sin(wavenum*x + relomega*tR + phiz)))
                ! Input Vectors
                vecS = vector(x, 0.0, 0.0)
                cvecEF = cvector(x, Electric%a, Electric%b)
                cvecMF = cvector(x, Magnetic%a, Magnetic%b)
                if (t==1 .AND. i==1) then
                    write(*,*) "INPUT"
                    call JonesMat%mprint()
                    call cvecEF%cvprint()
                    call cvecMF%cvprint()
                    write(*,*) ""
                end if
                ! Applying Polarization
                cvecEF = MatVecMult(cvecEF,JonesMat)
                cvecMF = MatVecMult(cvecMF,JonesMat)
                if (t==1 .AND. i==1) then
                    write(*,*) "POLARIZED"
                    call cvecEF%cvprint()
                    call cvecMF%cvprint()
                    write(*,*) ""
                end if
                ! Applying Wave Equation
                cvecEF = cvector(cvecEF%x, cpxmult(cvecEF%y, Wave%a), cpxmult(cvecEF%z, Wave%b))
                cvecMF = cvector(cvecMF%x, cpxmult(cvecMF%y, Wave%a), cpxmult(cvecMF%z, Wave%b))
                vecEF = vector(cvecEF%x%re, cvecEF%y%re + cvecEF%y%im, cvecEF%z%re + cvecEF%z%im)
                vecMF = vector(cvecMF%x%re, cvecMF%y%re + cvecMF%y%im, cvecMF%z%re + cvecMF%z%im)
                write(LUNin,*) vecS, vecEF, vecMF
                x = x + dx
            end do

            close(unit = LUNin)

            ! Set Frame Filenames
            write(framename, '(a, i4.4, a)') 'Fplot', t, '.png'
            call CreatePNG(framename, dataname)
        
            ! Time Counter
            write(tString, '(i5)') t
            write(*,*) trim(tString)//" /"//trim(fString)
        end do
! -----------------------------------------------------------------------------
! Build Animation
    call system('ffmpeg -i framesANI/Fplot%04d.png -vf scale=1280:720 &
                &-preset slow -crf 18 animation.avi')
! Clear Cache
    call system('rm -rf dataANI')
    call system('rm -rf framesANI')

! Termination Section
    stop 0
end program JonesVectorsSim

