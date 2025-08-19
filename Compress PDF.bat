@echo off
REM Ganti path jika gswin64c.exe tidak ada di PATH environment variable
set gs="C:\Program Files\gs\gs10.05.1\bin\gswin64c.exe"

set input_pdf=input.pdf
set output_pdf=output.pdf

%gs% -sDEVICE=pdfwrite -dCompatibilityLevel=1.4 -dPDFSETTINGS=/screen -dNOPAUSE -dQUIET -dBATCH -sOutputFile=%output_pdf% %input_pdf%

echo Selesai mengompres PDF.
pause
