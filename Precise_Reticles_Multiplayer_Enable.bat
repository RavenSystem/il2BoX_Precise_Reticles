@echo off
for /f %%r in ('dir /b data\graphics\textures\common\*.dds') do (
	echo %%r
	for /d %%a in (data\graphics\Planes\*) do (
		mklink /h %%a\textures\%%r data\graphics\textures\common\%%r
	)
)

pause