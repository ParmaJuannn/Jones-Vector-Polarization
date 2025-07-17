 set terminal png size 1440,1080
 set output "framesANI/Fplot0020.png"
 set xrange [       -9.:        9.]
 set yrange [       -6.:        6.]
 set zrange [       -6.:        6.]
 set title "Alex did a thing"
 set xlabel ""
 set ylabel ""
 set zlabel ""
 set key title "Units"
 set style line 1 linecolor rgb '#ff0000' pointtype 7 pointsize 1 linetype 7 linewidth 2
 set style line 2 linecolor rgb '#ff0000' pointtype 2 pointsize 0 linetype 1 linewidth 2.5
 set style line 3 linecolor rgb '#0000ff' pointtype 7 pointsize 1 linetype 7 linewidth 2
 set style line 4 linecolor rgb '#0000ff' pointtype 2 pointsize 0 linetype 1 linewidth 2.5
 set style line 5 linecolor rgb '#00b70d' pointtype 7 pointsize 1 linetype 7 linewidth 2
 set style line 6 linecolor rgb '#00b70d' pointtype 2 pointsize 0 linetype 1 linewidth 2.5
 set style line 7 linecolor rgb '#000000' pointtype 7 pointsize 1 linetype 8 linewidth 2
 set style line 8 linecolor rgb '#000000' pointtype 2 pointsize 0 linetype 1 linewidth 2.5
 unset grid
 unset key
 set view 60,30
 splot "dataANI/data0020.dat" u 1:2:3 w l linestyle 7, "dataANI/data0020.dat" u 4:5:6 w l linestyle 1, "dataANI/data0020.dat" u 7:8:9 w l linestyle 3, "dataANI/data0020.dat" u 10:11:12 w l linestyle 5
