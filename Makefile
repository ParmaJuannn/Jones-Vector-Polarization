# Animation MakeFile
animator.exe: Settings.o GnuStyle.o Vectors.o
	gfortran Settings.o GnuStyle.o Vectors.o -o animator.exe

Vectors.o: Vectors.f90
	gfortran -c Vectors.f90
Settings.o: Settings.f90
	gfortran -c Settings.f90
GnuStyle.o: GnuStyle.f90
	gfortran -c GnuStyle.f90
