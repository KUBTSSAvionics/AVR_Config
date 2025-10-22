@echo off
SET AVRDUDE_PATH=C:\Users\teru7\AppData\Local\Arduino15\packages\arduino\tools\avrdude\6.3.0-arduino17

"%AVRDUDE_PATH%\bin\avrdude.exe" -C "%AVRDUDE_PATH%\etc\avrdude.conf" -P usb -c usbasp -p m8 -u -U hfuse:w:0xc9:m -U lfuse:w:0xef:m
IF %ERRORLEVEL%==0 (
  "%AVRDUDE_PATH%\bin\avrdude.exe" -C "%AVRDUDE_PATH%\etc\avrdude.conf" -P usb -c usbasp -p m8 -U flash:w:usbasp.atmega8.2011-05-28.hex
)
pause