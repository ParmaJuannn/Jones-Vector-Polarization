# Animation MakeFile
# animator.exe: Classes.o Settings.o GnuStyle.o Vectors.o
# 	gfortran Classes.o Settings.o GnuStyle.o Vectors.o -o animator.exe

animator.exe: Classes.o Test.f90
	gfortran Classes.o Test.f90 -o animator.exe

Vectors.o: Vectors.f90
	gfortran -c Vectors.f90
Settings.o: Settings.f90
	gfortran -c Settings.f90
GnuStyle.o: GnuStyle.f90
	gfortran -c GnuStyle.f90
Classes.o: Classes.f90
	gfortran -c Classes.f90
Test.o: Test.f90
	gfortran -c Test.f90
