! Alex Prencis
! 1/27/25
! Animation Settings Quick-Change Sheet

module settings
    use classes
    implicit none
! Setting Variables
! Feel free to change variable values, or add new ones!

! Note: New variables must be reflected in the other linked programs.
! Note: To change function, edit "z(i,j) = -func-" (line 51) in "Animation.f90"

! CONSTANTS/UNIVERSALS --------------------------------------------------------
! Constants (To add: "-type-, parameter :: -varname- = -value-")
    real, parameter :: pi = 3.14159265358979
    real, parameter :: e  = 2.71828182845904

! SIMULATION INPUTS -----------------------------------------------------------
    type(InputVec), parameter :: Electric = InputVec(CMPLX(1.0, 0.0), CMPLX(0.0, 0.0))   
    type(InputVec), parameter :: Magnetic = InputVec(CMPLX(0.0, 0.0), CMPLX(1.0, 0.0))
    
    type(jmat), parameter :: JonesMat = jmat(CMPLX(1.0, 0.0), CMPLX(1.0, 0.0), CMPLX(1.0, 0.0), CMPLX(1.0, 0.0))
    real, parameter :: theta = pi/2.0
! VIDEO SETTINGS --------------------------------------------------------------
! ! XXX Optional (No Fortran Computation, all handelled in GnuPlot; Use 1 for "y" and 0 for"n")
!     integer, parameter :: PlotViaGnu = 0

! Computation Settings
    integer, parameter :: resolution = 100
    integer, parameter :: frames = 40

! Camera Angle 
! ("Vertical Angle, Horizontal Angle" - Values Must be between 0 and 360) {Default is 60,30}
! "0,90" is (x,y); "90,90" is (y,z) view; "90,0" is (x,z) view
! {Personal Recomendation, 60,45}
    character(100), parameter :: view = "set view "//"60,45"

! Variable Ranges
    ! X Range
    real, parameter :: minx = -3.0*pi
    real, parameter :: maxx = 3.0*pi
    ! Y Range
    real, parameter :: miny = -2.0*pi
    real, parameter :: maxy = 2.0*pi
    ! Z Range
    real, parameter :: minz = -2.0*pi
    real, parameter :: maxz = 2.0*pi
    ! Gradient Range
    real, parameter :: mingrad = -9.0
    real, parameter :: maxgrad = 9.0

! Plot Titles
    ! Main Title
    character(100), parameter :: titlemain = &
        "Alex did a thing"
    ! X Range Subtitle
    character(100), parameter :: titlex = &
        ""
    ! Y Range Subtitle
    character(100), parameter :: titley = &
        ""
    ! Z Range Subtitle
    character(100), parameter :: titlez = &
        ""
    ! Key Subtitle
    character(100), parameter :: titlekey = &
        "Units"
        
! Gradient Colors
    character(10), parameter :: colormin = "blue"
    character(10), parameter :: colormid = "yellow"
    character(10), parameter :: colormax = "red"

! Other Options ("set"/"unset" are common modifiers)
    character(100), parameter :: gridopt = "unset grid"
    character(100), parameter :: keyopt  = "unset key"



! XXX Simulated Function
    ! contains
    !    function PlotFunc (x,y,tR,framesR, n) result (output)
    !        real, intent(in) :: x, y, tR, framesR
    !        integer, intent(in) :: n
    !        real :: output

    !        output = 10.0*(1.0-(tR/framesR)) * sin(sqrt(x*x+y*y)-(tR*0.1))/(sqrt(x*x+y*y)+1)
    !        return
    !    end function PlotFunc        

end module settings
