=== Polarization Program - Alex Prencis ===

 - Requirements -
1) Fortran	: Language
2) gfortran	: Compiler
3) gnuplot	: Plotter
4) ffmpeg	: .avi Compiler

Hi! Some tips for using the program:

'Vectors.f90' is the animation program. It organizes/computes the frame and
data files. To change the animated function, edit the marked lines in this file.

'GnuStyle.f90' automatically produces Gnu styling files for the plot's visuals. 
If you want to add any options, add a ' write(LUN,*) "" ' line with your desired
additional option. Most of the commonly changed options are linked to the settings
file where all programs can be updated simultaneously.

'Settings.f90' automatically updates the animation settings used in the other two
programs. Here you will find settings like axis bounds, and title names which
can be easily edited, with additional instruction within in the program if needed.

'Classes.f90' stores all custom variable types and classes, along with defining operations for each class. This file should not be edited unless you understand your actions.

'Test.f90' is a test file I used to probe features and functions before full integration. Use it for whatever you want. Or if not, leave it be or delete it. It is isolated from the other files.

After the desired changes has been submitted to 'Vector.f90', and settings 
have been finalized in 'Settings.f90', you can then compile and run the program.

To compile, type into the terminal "make -B".
To run the program, type "./animator".

Your finished animation will be produced to "animation.avi" (unless changed).

!!! Do not edit 'Makefile' unless you completely understand it's purpose !!!

Enjoy! :D