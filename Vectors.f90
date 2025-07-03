! Alex Prencis
! 1/27/25
! 3D Animation Test (Program Version 0.4; we Getting There!)

program animation
    
! Implort Mods
    use gnustyle
    use settings, only : pi,e,minx,maxx,miny,maxy,minz,maxz,frames,PlotViaGnu
    use settings, only : PlotFunc
    use settings, only : n => resolution

    implicit none

! Variables
    integer :: LUNin, t, i, j, k

    real :: dx, dy, dz
    real :: xp, yp, zp
    real :: x, y, z, p(0:n, 0:n)
    real :: tR, framesR, iR, jR

    character(5) :: fString, tString

    character(12) :: dataname
    character(13) :: framename
    character(100) :: Sfunc

!    write(*,*) "Test"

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
        do t = 1, frames
            tR = t*1.0
            ! Data Filenames
            write(dataname, '(a, i4.4, a)') 'data', t, '.dat' 

        ! Data for datafiles
            open (newunit = LUNin, file = 'dataANI/'//dataname)        
            x = minx
            do i = 1, n
                z = 6.0*sin(x-2.0*PI*tR/framesR) !E
                y = 6.0*sin(x-2.0*PI*tR/framesR) !B

                write(LUNin,*) x, y, z, 0.0
                x=x+dx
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
!    call system('rm -rf dataANI')
!    call system('rm -rf framesANI')

! Termination Section
    stop 0
    end program animation

