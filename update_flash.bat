ECHO "------Auto get serial number---------"
@echo off
for /f "tokens=2 delims=: " %%a in ('fastboot getvar serialno 2^>^&1 ^| findstr "serialno:"') do (
    set "serialnum=%%a"
)
echo The serial number of this phone is: %serialnum%

echo serialnum=%serialnum%

rem CALL Check_rollbackid_update.bat %serialnum%

::fastboot %* -s %serialnum% flash splloader "%~dp0\u-boot-spl-16k-emmc-sign.bin" || @echo "Flash emmc splloader error" &&   exit /b 1
fastboot %* -s %serialnum% flash splloader "%~dp0\u-boot-spl-16k-ufs-sign.bin" || @echo "Flash ufs splloader error" &&   exit /b 1
fastboot %* -s %serialnum% flash uboot_a "%~dp0\lk-sign.bin" || @echo "Flash uboot_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash trustos_a "%~dp0\tos-sign.bin" || @echo "Flash trustos_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash teecfg_a "%~dp0\teecfg-sign.bin" || @echo "Flash teecfg_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash sml_a "%~dp0\sml-sign.bin" || @echo "Flash sml_a error" &&   exit /b 1
fastboot %* -s %serialnum% erase uboot_log || @echo "Erase uboot_log error" && exit /b 1
CALL Check_efuse_erase_misc.bat
fastboot -s %serialnum% reboot bootloader
rem TIMEOUT /T 5 /NOBREAK
ping -n 8 127.0.0.1>nul
fastboot %* -s %serialnum% oem backupnv || @echo "backupnv error" &&   exit /b 1
if exist "%~dp0\qogirl6_pubcp_hw6ss_nvitem-sign.bin" (
	fastboot %* -s %serialnum% flash l_fixnv1_a "%~dp0\qogirl6_pubcp_hw6ss_nvitem-sign.bin" || @echo "Flash l_fixnv1_a error" &&   exit /b 1
)
fastboot %* -s %serialnum% flash partition "%~dp0\Gpt_entry_ufs-sign.bin" || @echo "Flash gpt error" && pause  exit /B 1
fastboot %* -s %serialnum% flash vbmeta_a "%~dp0\vbmeta-sign.img" || @echo "Flash vbmeta_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash vbmeta_system_a "%~dp0\vbmeta_system.img" || @echo "Flash vbmeta_system_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash vbmeta_system_ext_a "%~dp0\vbmeta_system_ext.img" || @echo "Flash vbmeta_system_ext_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash vbmeta_vendor_a "%~dp0\vbmeta_vendor.img" || @echo "Flash vbmeta_vendor_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash vbmeta_product_a "%~dp0\vbmeta_product.img" || @echo "Flash vbmeta_product_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash vbmeta_odm_a "%~dp0\vbmeta_odm.img" || @echo "Flash vbmeta_odm_a error" && exit   /B 1
fastboot %* -s %serialnum% flash l_modem_a "%~dp0\SC9600_qogirl6_pubcp_LION_SECU_modem.bin" || @echo "Flash l_modem_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash l_deltanv_a "%~dp0\qogirl6_pubcp_hw6ss_deltanv.bin" || @echo "Flash l_deltanv_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash l_ldsp_a "%~dp0\qogirl6_pubcp_LION_SECU_LTEA_DSP.bin" || @echo "Flash l_ldsp_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash l_gdsp_a "%~dp0\qogirl6_pubcp_LION_SECU_DM_DSP.bin" || @echo "Flash l_gdsp_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash l_agdsp_a "%~dp0\QogirL6_AUDCP_DSP_lit_dm.bin" || @echo "Flash l_agdsp_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash pm_sys_a "%~dp0\qogirl6_cm4.bin" || @echo "Flash pm_sys_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash boot_a "%~dp0\boot.img" || @echo "Flash boot_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash vendor_boot_a "%~dp0\vendor_boot.img" || @echo "Flash vendor_boot_a error" &&   exit /b 1
fastboot %* -s %serialnum% flash init_boot_a "%~dp0\init_boot.img" || @echo "Flash init_boot_a error" &&  exit /B 1
fastboot %* -s %serialnum% flash dtbo_a "%~dp0\dtbo.img" || @echo "Flash dtbo_a error" &&  exit /b 1
fastboot %* -s %serialnum% flash super "%~dp0\super.img" || @echo "Flash super error" &&   exit /b 1
fastboot %* -s %serialnum% flash blackbox "%~dp0\blackbox.img" || @echo "Flash blackbox error" &&   exit /b 1
fastboot %* -s %serialnum% flash elabel "%~dp0\elabel.img" || @echo "Flash elabel error" &&   exit /b 1
fastboot %* -s %serialnum% flash logo "%~dp0\logo.bin" || @echo "Flash logo error" &&   exit /b 1
fastboot %* -s %serialnum% flash fbootlogo "%~dp0\logo.bin" || @echo "Flash fbootlogo error" &&   exit /b 1
fastboot %* -s %serialnum% erase l_runtimenv1 || @echo "Erase l_runtimenv1 error" &&   exit /b 1
fastboot %* -s %serialnum% set_active a || @echo "set_active A error" &&   exit /b 1
ECHO. "all download successful!!!"
ECHO. "all download successful!!!"
echo "all download successful!!!"
echo "all download successful!!!"
@echo "all download successful!!!"
@echo "all download successful!!!"
exit /b 0
