! Alex Prencis
! 1/27/25
! 3D Animation Test (Program Version 0.4; we Getting There!)

program animation
    
! Implort Mods
    use gnustyle
    use settings, only : pi,e,minx,maxx,miny,maxy,minz,maxz,frames,PlotViaGnu
    use settings, only : PlotFunc
    use settings, only : n => resolution
    use classes

    implicit none

! Variables
    integer :: LUNin, t, i, j, k

    real :: dx, dy, dz
    real :: xp, yp, zp
    real :: x, y, z, p(0:n, 0:n)
    real :: tR, framesR, iR, jR
    real :: C, Dum
    
    complex :: Wave, DumCpx
    
    real :: theta
    real :: phix = 0.0
    real :: phiy = 0.0
    real :: phiz = 0.0
    real :: kConst
    real :: omega
    real :: lambda

    character(5) :: fString, tString

    character(12) :: dataname
    character(13) :: framename
    character(100) :: Sfunc

    type(vector) :: vecEF, vecMF, vecS
    type(vector) :: JonesVec
    type(vector) :: VecDum, Vectmp

    type(jmat) :: Idn = jmat(1.0, 0.0, 0.0, 1.0)
    type(jmat) :: Img = jmat(0.0, -1.0, 1.0, 0.0)
    type(jmat) :: RotMat, NegRotMat

    type(jmat) :: JonesMat
    type(jmat) :: matEF, matMF
    type(jmat) :: matEFin, matMFin
    type(jmat) :: MatDum, Mattmp

! Initializations
    tString = "1"
    
! Make Animation Data and Frame Folders
    call system('mkdir dataANI')    
    call system('mkdir framesANI')
!    call system("touch framesANI/temp.gnu")

! Type Conversions
    framesR = frames * 1.0
    write(fString, '(i5)') frames

! Step Sizes
    dx = (maxx - minx)/n
    dy = (maxy - miny)/n
    dz = (maxz - minz)/n

! Data Computation ------------------------------------------------------------
! Defining the Feild Vectors
    !theta = PI/2.0

    !matEF = jmat(1.0, 0.0, 0.0, 0.0)   
    !matMF = jmat(0.0, 0.0, 1.0, 0.0)
    !JonesMat = jmat(-1.0, 1.0, -1.0, 1.0)
    !JonesMat = Jonesmat%msmult(0.5)
    !RotMat = jmat(cos(theta), -sin(theta), sin(theta), cos(theta))

    !matEF = RotMat%mmult(matEF)
    !matMF = RotMat%mmult(matMF)

    !call JonesMat%mprint()
    !call RotMat%mprint()
    !call matEF%mprint()
    !call matMF%mprint()
    !write(*,*) ""

    ! Plotting Frames
        do t = 1, frames
            tR = t*1.0
            ! Data Filenames
            write(dataname, '(a, i4.4, a)') 'data', t, '.dat' 

        ! Data for datafiles
            open (newunit = LUNin, file = 'dataANI/'//dataname)        
            x = minx
            y = miny
            z = minz
            do i = 1, n
                theta = PI/2.0
                RotMat = jmat(cos(theta), -sin(theta), sin(theta), cos(theta))
                NegRotMat = jmat(cos(-1.0*theta), -sin(-1.0*theta), sin(-1.0*theta), cos(-1.0*theta))
                JonesMat = jmat(CMPLX(1.0, 0.0), CMPLX(0.0, 1.0), CMPLX(0.0, -1.0), CMPLX(1.0, 0.0))   

                matEFin = jmat(CMPLX(1.0, 0.0), CMPLX(0.0, 0.0), CMPLX(0.0, 0.0), CMPLX(0.0, 0.0))   
                matMFin = jmat(CMPLX(0.0, 0.0), CMPLX(0.0, 0.0), CMPLX(1.0, 0.0), CMPLX(0.0, 0.0))

                matEF = matEFin%mmult(JonesMat)
                matMF = matMFin%mmult(JonesMat)

                Wave%re = 6.0*cos(x - 4.0*PI*tR/framesR)
                Wave%im = 6.0*sin(x - 4.0*PI*tR/framesR)

                vecS = vector(x, 0.0, 0.0)

                vecEF = vector(x, cpxmult(matEF%aa, Wave), cpxmult(matEF%ba, Wave))
                vecMF = vector(x, cpxmult(matMF%aa, Wave), cpxmult(matMF%ba, Wave))

                ! if (x < 0.079 .AND. x > -0.079) then
                !     VecDum = vecEF%vcross(vecMF)
                ! else
                !     VecDum = vector(0.0, 0.0, 0.0)
                ! end if

                write(LUNin,*) vecS, vecEF, vecMF!, VecDum
                x = x + dx
            end do

            close(unit = LUNin)

            ! Set Frame Filenames
            write(framename, '(a, i4.4, a)') 'Fplot', t, '.png'
            call CreatePNG(framename, dataname, trim(Sfunc))
        
            ! Counter
            write(tString, '(i5)') t
            write(*,*) trim(tString)//" /"//trim(fString)
        end do
! -----------------------------------------------------------------------------

! Build Animation
    call system('ffmpeg -i framesANI/Fplot%04d.png -vf scale=1280:720 &
                -preset slow -crf 18 animation.avi')

! Clear Cache
    ! call system('rm -rf dataANI')
    ! call system('rm -rf framesANI')

! Termination Section
    stop 0
    end program animation

