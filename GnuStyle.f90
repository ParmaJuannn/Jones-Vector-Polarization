! Alex Prencis
! 1/27/25
! Program Callable Gnu Settings Sheet

module gnustyle 
    implicit none
    contains
    subroutine CreatePNG(frame_name,data_name,func)
        use settings
    
    !Variables
        integer :: LUN, error
        
        character (len=*) :: frame_name
        character (len=*) :: data_name
        character (len=*) :: func
        
        character(100) :: tmp

        ! Real -> String Placeholders
        ! X
        character(10) :: Sminx
        character(10) :: Smaxx
        ! Y
        character(10) :: Sminy
        character(10) :: Smaxy
        ! Z
        character(10) :: Sminz
        character(10) :: Smaxz
        ! Gradient
        character(10) :: Smingrad
        character(10) :: Smaxgrad
        
    ! Convert Real -> String
        write(Sminx, '(f10.0)') minx
        write(Smaxx, '(f10.0)') maxx
        write(Sminy, '(f10.0)') miny
        write(Smaxy, '(f10.0)') maxy
        write(Sminz, '(f10.0)') minz
        write(Smaxz, '(f10.0)') maxz
        write(Smingrad, '(f10.0)') mingrad
        write(Smaxgrad, '(f10.0)') maxgrad

    ! Begin Writing Gnuplot file
        open (unit=LUN, file="framesANI/"//"temp.gnu", iostat=error)

        ! Terminal Settings
        write(LUN,*) "set terminal png size 1440,1080"
        write(LUN,*) 'set output "framesANI/'//frame_name//'"'
        
        !Range Settings
        write(LUN,*) "set xrange ["//trim(Sminx)//":"//trim(Smaxx)//"]"
        write(LUN,*) "set yrange ["//trim(Sminy)//":"//trim(Smaxy)//"]"
        write(LUN,*) "set zrange ["//trim(Sminz)//":"//trim(Smaxz)//"]"
        
        ! Title Settings
        write(LUN,*) 'set title "'//trim(titlemain)//'"'
        write(LUN,*) 'set xlabel "'//trim(titlex)//'"'
        write(LUN,*) 'set ylabel "'//trim(titley)//'"'
        write(LUN,*) 'set zlabel "'//trim(titlez)//'"'
        write(LUN,*) 'set key title "'//trim(titlekey)//'"'

! Series Definitions        
    ! Red
    write(LUN,*) "set style line 1 linecolor rgb '#ff0000' pointtype 7 pointsize 1 linetype 7 linewidth 2"
    write(LUN,*) "set style line 2 linecolor rgb '#ff0000' pointtype 2 pointsize 0 linetype 1 linewidth 2.5"
    ! Blue
    write(LUN,*) "set style line 3 linecolor rgb '#0000ff' pointtype 7 pointsize 1 linetype 7 linewidth 2"
    write(LUN,*) "set style line 4 linecolor rgb '#0000ff' pointtype 2 pointsize 0 linetype 1 linewidth 2.5"
    ! Green
    write(LUN,*) "set style line 5 linecolor rgb '#00b70d' pointtype 7 pointsize 1 linetype 7 linewidth 2"
    write(LUN,*) "set style line 6 linecolor rgb '#00b70d' pointtype 2 pointsize 0 linetype 1 linewidth 2.5"
    ! Black
    write(LUN,*) "set style line 7 linecolor rgb '#000000' pointtype 7 pointsize 1 linetype 8 linewidth 2"
    write(LUN,*) "set style line 8 linecolor rgb '#000000' pointtype 2 pointsize 0 linetype 1 linewidth 2.5"

        ! Other Gnuplot Settings
        write(LUN,*) trim(gridopt)
        write(LUN,*) trim(keyopt)
        write(LUN,*) trim(view)

        ! Gradient Colors and Designations
!        write(LUN,*) 'set palette defined ( 0 "'//trim(colormin)//'", &
!                     0.5 "'//trim(colormid)//'", 1 "'//trim(colormax)//'" )'
        ! Gradient Range
!        write(LUN,*) "set cbrange ["//trim(Smingrad)//":"//trim(Smaxgrad)//"]"
        
        ! Create Plots
        if (PlotViaGnu == 1) then
            tmp = data_name
            write(LUN,*) "set pm3d at bs"
            !write(LUN,*) "set contour"
            write(LUN,*) 'splot '//func
        
        else if (PlotViaGnu == 0) then
            tmp = func
            write(LUN,*) 'splot "dataANI/'//data_name//'" u 1:2:3 w l linestyle 7, &
                         "dataANI/'//data_name//'" u 4:5:6 w l linestyle 1, &
                         "dataANI/'//data_name//'" u 7:8:9 w l linestyle 3, &
                         "dataANI/'//data_name//'" u 10:11:12 w l linestyle 5'
        
        else
            write(*,*) "Error: Var gnu is not y or n"
            stop 1
        end if


        call system("gnuplot framesANI/"//"temp.gnu")


        if (error /= 0) then
            stop 3
        end if

        close (unit=LUN)
    
        end subroutine CreatePNG
    end module GnuStyle
