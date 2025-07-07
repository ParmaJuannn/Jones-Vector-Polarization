# Animation MakeFile

#animator.exe: Settings.o GnuStyle.o VectorClass.o Vectors.o
#	gfortran Settings.o GnuStyle.o VectorClass.o Vectors.o -o animator.exe
test.exe: VectorClass.o Test.o
	gfortran VectorClass.o Test.o -o test.exe

Vectors.o: Vectors.f90
	gfortran -c Vectors.f90
Settings.o: Settings.f90
	gfortran -c Settings.f90
GnuStyle.o: GnuStyle.f90
	gfortran -c GnuStyle.f90
VectorClass.o: VectorClass.f90
	gfortran -c VectorClass.f90
Test.o: Test.f90
	gfortran -c Test.f90
