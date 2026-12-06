@echo off
setlocal EnableDelayedExpansion
title Hackintosh All-in-One Toolkit (Direct Volume Mode + OpCore Simplify + Multi-Lang)
color 0B

:: ============================================================================
:: CHECK ADMINISTRATOR PRIVILEGES
:: ============================================================================
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] Please run this .bat file as Administrator! / Vui long chay voi quyen Administrator!
    pause
    exit /b 1
)

set "TOOL_ROOT=%~dp0Hackintosh_Tools"
set "SIMPLIFY_DIR=%TOOL_ROOT%\OpCore-Simplify"
set "SIMPLIFY_ZIP=%TOOL_ROOT%\OpCore-Simplify.zip"
if not exist "%TOOL_ROOT%" mkdir "%TOOL_ROOT%"

:: Default Language = English (1)
set "LANG_ID=1"
call :SET_LANG_EN

:MAIN_MENU
cls
echo ============================================================================
echo   !T_TITLE!
echo ============================================================================
echo   !T_CUR_LANG!: !LANG_NAME!
echo.
echo   [1] !T_M1!
echo   [2] !T_M2!
echo   [3] !T_M3!
echo   [4] !T_M4!
echo   [5] !T_M5!
echo   [0] !T_M0!
echo ============================================================================
echo.
set /p "MODE_CHOICE=> !T_PROMPT_CHOICE! (0-5): "

if "%MODE_CHOICE%"=="0" exit /b 0
if "%MODE_CHOICE%"=="1" (
    call :ENSURE_AND_RUN_SIMPLIFY
    pause
    goto MAIN_MENU
)
if "%MODE_CHOICE%"=="2" goto LOCAL_IMAGE_FLOW
if "%MODE_CHOICE%"=="3" goto ONLINE_DOWNLOAD_FLOW
if "%MODE_CHOICE%"=="4" goto ALL_IN_ONE_FLOW
if "%MODE_CHOICE%"=="5" goto LANG_MENU
goto MAIN_MENU

:: ============================================================================
:: LANGUAGE SELECTION MENU (DEFAULT: ENGLISH + 10 LANGUAGES = 11 TOTAL)
:: ============================================================================
:LANG_MENU
cls
echo ============================================================================
echo   SELECT LANGUAGE / CHON NGON NGU
echo ============================================================================
echo   [1]  English (Default)
echo   [2]  Tieng Viet (Vietnamese)
echo   [3]  Zhongwen (Chinese)
echo   [4]  Nihongo (Japanese)
echo   [5]  Hangugeo (Korean)
echo   [6]  Espanol (Spanish)
echo   [7]  Francais (French)
echo   [8]  Deutsch (German)
echo   [9]  Russkiy (Russian)
echo   [10] Portugues (Portuguese)
echo   [11] Bahasa Indonesia (Indonesian)
echo   [0]  Back / Quay lai
echo ============================================================================
echo.
set /p "L_CHOICE=> Select language (0-11): "

if "%L_CHOICE%"=="0" goto MAIN_MENU
if "%L_CHOICE%"=="1" call :SET_LANG_EN & goto MAIN_MENU
if "%L_CHOICE%"=="2" call :SET_LANG_VI & goto MAIN_MENU
if "%L_CHOICE%"=="3" call :SET_LANG_ZH & goto MAIN_MENU
if "%L_CHOICE%"=="4" call :SET_LANG_JA & goto MAIN_MENU
if "%L_CHOICE%"=="5" call :SET_LANG_KO & goto MAIN_MENU
if "%L_CHOICE%"=="6" call :SET_LANG_ES & goto MAIN_MENU
if "%L_CHOICE%"=="7" call :SET_LANG_FR & goto MAIN_MENU
if "%L_CHOICE%"=="8" call :SET_LANG_DE & goto MAIN_MENU
if "%L_CHOICE%"=="9" call :SET_LANG_RU & goto MAIN_MENU
if "%L_CHOICE%"=="10" call :SET_LANG_PT & goto MAIN_MENU
if "%L_CHOICE%"=="11" call :SET_LANG_ID & goto MAIN_MENU
goto LANG_MENU

:: ============================================================================
:: LANGUAGE PACKS
:: ============================================================================
:SET_LANG_EN
set "LANG_NAME=English"
set "T_TITLE=HACKINTOSH ALL-IN-ONE TOOLKIT (OPCORE SIMPLIFY + VOLUME BOOT)"
set "T_CUR_LANG=Current Language"
set "T_M1=Scan Hardware & Auto-Build EFI via OpCore Simplify"
set "T_M2=Create Bootable Volume from Local Image (.ISO / .DMG / .IMG / .RAW)"
set "T_M3=Download macOS Recovery from Apple & Write to Volume (OS X -> Tahoe)"
set "T_M4=All-in-One A-Z: OpCore Simplify -> Download macOS -> Format & Write Volume"
set "T_M5=Change Language (11 Languages)"
set "T_M0=Exit"
set "T_PROMPT_CHOICE=Enter your choice"
set "T_STEP1_FILE=Opening file dialog to select macOS image (.iso, .dmg, .img, .raw)..."
set "T_NO_FILE=No file selected. Returning to main menu..."
set "T_SELECTED=Selected"
set "T_STEP2_VER=Confirm macOS version of this image:"
set "T_PROMPT_VER=Enter version number (1-7)"
set "T_WARN_DMG=You selected a .DMG file. Is this BaseSystem.dmg / RecoveryImage.dmg (Online Recovery)? (Y/N)"
set "T_NO_DMG2IMG=dmg2img.exe not found! Use an .ISO file or Online Recovery mode."
set "T_STEP1_DL=Select macOS version to download directly from Apple:"
set "T_NO_PY=Python 3 not found! Auto-install Python 3.12 via winget now? (Y/N)"
set "T_PY_DONE=Python installed. Please close and re-run this .bat file!"
set "T_DOWNLOADING=Connecting to Apple servers and downloading Recovery (~600-800MB)..."
set "T_DL_OK=Successfully downloaded macOS Recovery!"
set "T_DL_FAIL=Download failed! Check your internet connection or Board-ID availability."
set "T_STEP3_EFI_AUTO=Using auto-built EFI folder from OpCore Simplify:"
set "T_CHANGE_EFI=Change to a different EFI folder? (Y/N)"
set "T_STEP3_EFI_ASK=Select an EFI (OpenCore) folder to copy? (Y/N)"
set "T_VOL_LIST=ALL VOLUMES / PARTITIONS ON THIS PC:"
set "T_VOL_WARN=WARNING: Check DriveLetter, Label, and Size(GB) carefully. DO NOT pick C: (Windows)!"
set "T_PROMPT_DRIVE=Enter target DRIVE LETTER (e.g. E or E:)"
set "T_DRIVE_INVALID=Drive letter does not exist or has no volume!"
set "T_DRIVE_C_BLOCK=SAFETY BLOCK: Drive C: is blocked to protect your Windows system!"
set "T_PROMPT_FS=Choose format for target volume: [1] exFAT (default)  [2] FAT32  [3] Skip Format (keep files): "
set "T_EFI_TARGET_ASK=Copy EFI to: [1] Selected target drive  [2] System EFI partition on the same physical disk? "
set "T_FINAL_CONFIRM=FINAL CONFIRMATION"
set "T_WIPE_WARN=WARNING: ONLY THE SELECTED VOLUME WILL BE MODIFIED! Other partitions stay intact."
set "T_TYPE_YES=Type YES to confirm and start writing"
set "T_ABORTED=Operation aborted. No changes were made."
set "T_FORMATTING=Formatting target volume..."
set "T_FORMAT_OK=Volume formatted successfully!"
set "T_SKIP_FMT=Skipping format as requested..."
set "T_COPY_EFI=Copying OpenCore EFI..."
set "T_COPY_OS=Writing macOS installer files..."
set "T_DONE=COMPLETED! Hackintosh boot volume is ready!"
exit /b 0

:SET_LANG_VI
set "LANG_NAME=Tieng Viet (Vietnamese)"
set "T_TITLE=CONG CU HACKINTOSH ALL-IN-ONE (OPCORE SIMPLIFY + CHON O CON)"
set "T_CUR_LANG=Ngon ngu hien tai"
set "T_M1=Quet phan cung & Tu dong build EFI bang OpCore Simplify"
set "T_M2=Tao o boot macOS tu file co san (.ISO / .DMG / .IMG / .RAW)"
set "T_M3=Tai macOS Recovery tu Apple & Chep vao o con (OS X -> Tahoe)"
set "T_M4=Quy trinh tu dong A-Z: OpCore Simplify -> Tai macOS -> Format & Ghi o con"
set "T_M5=Doi ngon ngu (11 ngon ngu)"
set "T_M0=Thoat"
set "T_PROMPT_CHOICE=Nhap lua chon cua ban"
set "T_STEP1_FILE=Dang mo hop thoai chon file macOS (.iso, .dmg, .img, .raw)..."
set "T_NO_FILE=Ban chua chon file nao. Quay lai menu chinh..."
set "T_SELECTED=Da chon"
set "T_STEP2_VER=Xac nhan phien ban macOS cua file nay:"
set "T_PROMPT_VER=Nhap so thu tu phien ban (1-7)"
set "T_WARN_DMG=Ban da chon file .DMG. Day la BaseSystem.dmg / RecoveryImage.dmg (Online Recovery)? (Y/N)"
set "T_NO_DMG2IMG=Khong tim thay dmg2img.exe! Hay dung file .ISO hoac che do tai Recovery."
set "T_STEP1_DL=Chon phien ban macOS muon tai truc tiep tu Apple:"
set "T_NO_PY=Khong tim thay Python 3! Tu dong cai Python 3.12 qua winget ngay bay gio? (Y/N)"
set "T_PY_DONE=Da cai Python. Vui long dong cua so nay va mo lai file .bat!"
set "T_DOWNLOADING=Dang ket noi may chu Apple va tai Recovery (~600-800MB)..."
set "T_DL_OK=Tai thanh cong macOS Recovery!"
set "T_DL_FAIL=Tai that bai! Kiem tra lai mang hoac Board-ID."
set "T_STEP3_EFI_AUTO=Dang su dung san thu muc EFI tu OpCore Simplify:"
set "T_CHANGE_EFI=Doi sang thu muc EFI khac khong? (Y/N)"
set "T_STEP3_EFI_ASK=Chon thu muc EFI (OpenCore) de chep? (Y/N)"
set "T_VOL_LIST=TAT CA O DIA / PHAN VUNG CON HIEN CO TREN MAY:"
set "T_VOL_WARN=CANH BAO: Kiem tra ky ky tu o, Nhan (Label) va Dung luong. TUYET DOI KHONG chon C:!"
set "T_PROMPT_DRIVE=Nhap KY TU O DIA dich (vi du: E hoac E:)"
set "T_DRIVE_INVALID=Ky tu o dia khong ton tai!"
set "T_DRIVE_C_BLOCK=CHAN AN TOAN: Khong cho phep thao tac len o he thong C:!"
set "T_PROMPT_FS=Chon che do format o con: [1] exFAT (mac dinh)  [2] FAT32  [3] Khong Format (giu file cu): "
set "T_EFI_TARGET_ASK=Chep EFI vao: [1] Chinh o con vua chon  [2] Phan vung EFI he thong tren cung o cung? "
set "T_FINAL_CONFIRM=XAC NHAN CUOI CUNG"
set "T_WIPE_WARN=CANH BAO: CHI THAO TAC TREN O CON DA CHON! Cac phan vung khac duoc giu nguyen."
set "T_TYPE_YES=Nhap YES de xac nhan va bat dau ghi"
set "T_ABORTED=Da huy thao tac. Khong co thay doi nao."
set "T_FORMATTING=Dang format o con da chon..."
set "T_FORMAT_OK=Format o con thanh cong!"
set "T_SKIP_FMT=Bo qua buoc format theo yeu cau..."
set "T_COPY_EFI=Dang chep OpenCore EFI..."
set "T_COPY_OS=Dang ghi bo cai macOS..."
set "T_DONE=HOAN TAT! Da chuan bi xong o boot Hackintosh!"
exit /b 0

:SET_LANG_ZH
set "LANG_NAME=Zhongwen (Chinese)"
set "T_TITLE=HACKINTOSH QUAN NENG GONG JU XIANG (OPCORE SIMPLIFY + FEN QU MO SHI)"
set "T_CUR_LANG=Dang Qian Yu Yan"
set "T_M1=Sao Miao Ying Jian Bing Zi Dong Sheng Cheng EFI (OpCore Simplify)"
set "T_M2=Cong Ben Di Jing Xiang Chuang Jian Qi Dong Pan (.ISO / .DMG / .IMG)"
set "T_M3=Cong Apple Xia Zai Hui Fu Jing Xiang Bing Xie Ru Fen Qu (OS X -> Tahoe)"
set "T_M4=Yi Jian Quan Zi Dong: OpCore Simplify -> Xia Zai macOS -> Ge Shi Hua Bing Xie Ru"
set "T_M5=Geng Gai Yu Yan (11 Zhong Yu Yan)"
set "T_M0=Tui Chu"
set "T_PROMPT_CHOICE=Qing Shu Ru Xuan Xiang"
set "T_STEP1_FILE=Zheng Zai Da Kai Wen Jian Xuan Ze Dui Hua Kuang..."
set "T_NO_FILE=Wei Xuan Ze Wen Jian. Fan Hui Zhu Cai Dan..."
set "T_SELECTED=Yi Xuan Ze"
set "T_STEP2_VER=Que Ren macOS Ban Ben:"
set "T_PROMPT_VER=Shu Ru Ban Ben Xu Hao (1-7)"
set "T_WARN_DMG=Nin Xuan Ze Le .DMG Wen Jian. Zhe Shi Online Recovery Jing Xiang Ma? (Y/N)"
set "T_NO_DMG2IMG=Wei Zhao Dao dmg2img.exe! Qing Shi Yong .ISO Huo Zai Xian Hui Fu Mo Shi."
set "T_STEP1_DL=Xuan Ze Yao Cong Apple Xia Zai De macOS Ban Ben:"
set "T_NO_PY=Wei Zhao Dao Python 3! Shi Fou Tong Guo winget Zi Dong An Zhuang? (Y/N)"
set "T_PY_DONE=Python An Zhuang Wan Cheng. Qing Guan Bi Bing Zhong Xin Yun Xing Ci Jiao Ben!"
set "T_DOWNLOADING=Zheng Zai Lian Jie Apple Fu Wu Qi Xia Zai Recovery (~600-800MB)..."
set "T_DL_OK=macOS Recovery Xia Zai Cheng Gong!"
set "T_DL_FAIL=Xia Zai Shi Bai! Qing Jian Cha Wang Luo Lian Jie."
set "T_STEP3_EFI_AUTO=Shi Yong OpCore Simplify Sheng Cheng De EFI Wen Jian Jia:"
set "T_CHANGE_EFI=Geng Huan Wei Qi Ta EFI Wen Jian Jia? (Y/N)"
set "T_STEP3_EFI_ASK=Xuan Ze EFI (OpenCore) Wen Jian Jia Fu Zhi? (Y/N)"
set "T_VOL_LIST=SUO YOU FEN QU / PAN FU LIE BIAO:"
set "T_VOL_WARN=JING GAO: Zi Xi He Dui Pan Fu, Juan Biao He Rong Liang. QIE WU Xuan Ze C: Pan!"
set "T_PROMPT_DRIVE=Shu Ru Mu Biao PAN FU (Li Ru E Huo E:)"
set "T_DRIVE_INVALID=Gai Pan Fu Bu Cun Zai!"
set "T_DRIVE_C_BLOCK=AN QUAN LAN JIE: Jin Zhi Cao Zuo Xi Tong Pan C:!"
set "T_PROMPT_FS=Xuan Ze Ge Shi Hua Fang Shi: [1] exFAT  [2] FAT32  [3] Tiao Guo Ge Shi Hua: "
set "T_EFI_TARGET_ASK=Fu Zhi EFI Dao: [1] Xuan Ding Pan Fu  [2] Tong Yi Ying Pan De Xi Tong EFI Fen Qu? "
set "T_FINAL_CONFIRM=ZUI ZHONG QUE REN"
set "T_WIPE_WARN=JING GAO: JIN XUAN DING FEN QU HUI BEI CAO ZUO! Qi Ta Fen Qu Bao Liu."
set "T_TYPE_YES=Shu Ru YES Que Ren Bing Kai Shi Xie Ru"
set "T_ABORTED=Cao Zuo Yi Qu Xiao."
set "T_FORMATTING=Zheng Zai Ge Shi Hua Xuan Ding Pan Fu..."
set "T_FORMAT_OK=Ge Shi Hua Wan Cheng!"
set "T_SKIP_FMT=Tiao Guo Ge Shi Hua..."
set "T_COPY_EFI=Zheng Zai Fu Zhi OpenCore EFI..."
set "T_COPY_OS=Zheng Zai Xie Ru macOS An Zhuang Wen Jian..."
set "T_DONE=WAN CHENG! Hackintosh Qi Dong Fen Qu Yi Zhun Bei Jiu Xu!"
exit /b 0

:SET_LANG_JA
set "LANG_NAME=Nihongo (Japanese)"
set "T_TITLE=HACKINTOSH ALL-IN-ONE TOOLKIT (OPCORE SIMPLIFY + VOLUME MODE)"
set "T_CUR_LANG=Genzai no Gengo"
set "T_M1=Hardware Scan & Jidou EFI Sakusei (OpCore Simplify)"
set "T_M2=Local File kara Boot Drive Sakusei (.ISO / .DMG / .IMG)"
set "T_M3=Apple kara macOS Recovery wo Download shite Volume ni Kakikomi (OS X -> Tahoe)"
set "T_M4=Zen-Jidou A-Z: OpCore Simplify -> macOS Download -> Format & Kakikomi"
set "T_M5=Gengo wo Henkou (11 Gengo)"
set "T_M0=Shuuryou"
set "T_PROMPT_CHOICE=Sentakushi wo Nyuuryoku"
set "T_STEP1_FILE=macOS Image File wo Sentaku shite kudasai..."
set "T_NO_FILE=File ga Sentaku saremasendeshita. Menu ni Modorimasu..."
set "T_SELECTED=Sentaku-zumi"
set "T_STEP2_VER=macOS no Version wo Kakunin:"
set "T_PROMPT_VER=Version Bangou wo Nyuuryoku (1-7)"
set "T_WARN_DMG=.DMG File ga Sentaku saremashita. Kore wa Online Recovery you desu ka? (Y/N)"
set "T_NO_DMG2IMG=dmg2img.exe ga Mitsukarimasen! .ISO matawa Online Recovery wo Shiyou shite kudasai."
set "T_STEP1_DL=Apple kara Download suru macOS Version wo Sentaku:"
set "T_NO_PY=Python 3 ga Mitsukarimasen! winget de Jidou Install shimasu ka? (Y/N)"
set "T_PY_DONE=Python Install Kanryou. Kono Mado wo Tojite Sai-Jikkou shite kudasai!"
set "T_DOWNLOADING=Apple Server ni Setsuzoku shite Recovery wo Download-chuu..."
set "T_DL_OK=macOS Recovery no Download ni Seikou shimashita!"
set "T_DL_FAIL=Download Shippai! Network wo Kakunin shite kudasai."
set "T_STEP3_EFI_AUTO=OpCore Simplify de Sakusei sareta EFI Folder wo Shiyou:"
set "T_CHANGE_EFI=Betsu no EFI Folder ni Henkou shimasu ka? (Y/N)"
set "T_STEP3_EFI_ASK=Copy suru EFI Folder wo Sentaku shimasu ka? (Y/N)"
set "T_VOL_LIST=SUBETE NO VOLUME / DRIVE ICHIRAN:"
set "T_VOL_WARN=KEIKOKU: Drive Moji, Label, Youryou wo Kakunin. C: Drive wa Erabanai de kudasai!"
set "T_PROMPT_DRIVE=Taishou no DRIVE MOJI wo Nyuuryoku (Rei: E matawa E:)"
set "T_DRIVE_INVALID=Sono Drive Moji wa Sonzai shimasen!"
set "T_DRIVE_C_BLOCK=ANZEN BLOCK: System Drive C: he no Sousa wa Kinshi sareteimasu!"
set "T_PROMPT_FS=Format Houshiki: [1] exFAT  [2] FAT32  [3] Format Shinai (File Iji): "
set "T_EFI_TARGET_ASK=EFI Copy Saki: [1] Sentaku Drive  [2] Onaji Disk no System EFI Partition? "
set "T_FINAL_CONFIRM=SAISHUU KAKUNIN"
set "T_WIPE_WARN=KEIKOKU: SENTAKU SARETA DRIVE NOMI HENKOU SAREMASU! Hoka wa Nokorimasu."
set "T_TYPE_YES=YES to Nyuuryoku shite Kakikomi wo Kaishi"
set "T_ABORTED=Sousa ga Chuushi saremashita."
set "T_FORMATTING=Sentaku Drive wo Format-chuu..."
set "T_FORMAT_OK=Format Kanryou!"
set "T_SKIP_FMT=Format wo Skip shimasu..."
set "T_COPY_EFI=OpenCore EFI wo Copy-chuu..."
set "T_COPY_OS=macOS Installer wo Kakikomi-chuu..."
set "T_DONE=KANRYOU! Hackintosh Boot Volume ga Kanryou shimashita!"
exit /b 0

:SET_LANG_KO
set "LANG_NAME=Hangugeo (Korean)"
set "T_TITLE=HACKINTOSH ALL-IN-ONE TOOLKIT (OPCORE SIMPLIFY + VOLUME MODE)"
set "T_CUR_LANG=Hyeonjae Eoneo"
set "T_M1=Hardware Scan & Jadong EFI Build (OpCore Simplify)"
set "T_M2=Local File-lo Booting Drive Saengseong (.ISO / .DMG / .IMG)"
set "T_M3=Apple-eseo macOS Recovery Download & Volume-e Girok (OS X -> Tahoe)"
set "T_M4=Wanjeon Jadong A-Z: OpCore Simplify -> macOS Download -> Format & Write"
set "T_M5=Eoneo Byeongyeong (11gae Eoneo)"
set "T_M0=Jongryo"
set "T_PROMPT_CHOICE=Seontaek Beonho Ibryeok"
set "T_STEP1_FILE=macOS Image File Seontaek Chang Yeoneun Jung..."
set "T_NO_FILE=Seontaekdoen File-i Eopseumnida. Main Menu-ro Doragamnida..."
set "T_SELECTED=Seontaekdoem"
set "T_STEP2_VER=macOS Version Hwagin:"
set "T_PROMPT_VER=Version Beonho Ibryeok (1-7)"
set "T_WARN_DMG=.DMG File-eul Seontaekhaetseumnida. Online Recovery-yong File-imnikka? (Y/N)"
set "T_NO_DMG2IMG=dmg2img.exe-reul Chajeul Su Eopseumnida! .ISO ttoneun Online Recovery-reul Sayonghaseyo."
set "T_STEP1_DL=Apple-eseo Download-hal macOS Version Seontaek:"
set "T_NO_PY=Python 3-ga Eopseumnida! winget-euro Jadong Seolchi-halkkayo? (Y/N)"
set "T_PY_DONE=Python Seolchi Wanryo. Chang-eul Datgo Dasi Silhaenghaseyo!"
set "T_DOWNLOADING=Apple Server-e Yeongyeolhayeo Recovery Download Jung..."
set "T_DL_OK=macOS Recovery Download Seonggong!"
set "T_DL_FAIL=Download Silpae! Internet Yeongyeol-eul Hwaginhaseyo."
set "T_STEP3_EFI_AUTO=OpCore Simplify-eseo Saengseongdoen EFI Folder Sayong:"
set "T_CHANGE_EFI=Dareun EFI Folder-ro Byeongyeong-hasigetseumnikka? (Y/N)"
set "T_STEP3_EFI_ASK=Boksahal EFI Folder-reul Seontaek-hasigetseumnikka? (Y/N)"
set "T_VOL_LIST=MODEUN VOLUME / DRIVE MOKROK:"
set "T_VOL_WARN=GYEONGGO: Drive Munja, Label, Yongryang-eul Hwaginhaseyo. C: Drive-neun Seontaekhaji Maseyo!"
set "T_PROMPT_DRIVE=Daesang DRIVE MUNJA Ibryeok (Ye: E ttoneun E:)"
set "T_DRIVE_INVALID=Jonjaehaji Anneun Drive Munjaimnida!"
set "T_DRIVE_C_BLOCK=ANJEON CHADAN: System Drive C:-neun Bohoreul Wihae Chadandoieotseumnida!"
set "T_PROMPT_FS=Format Seontaek: [1] exFAT  [2] FAT32  [3] Format Geonneottwigi (File Yuji): "
set "T_EFI_TARGET_ASK=EFI Boksa Daesang: [1] Seontaek Drive  [2] Gateun Disk-ui System EFI Partition? "
set "T_FINAL_CONFIRM=CHOEJONG HWAGIN"
set "T_WIPE_WARN=GYEONGGO: SEONTAEKHAEN DRIVE-MAN BYEONGYEONG-DOEMNIDA! Namoji-neun Yuji-doemnida."
set "T_TYPE_YES=YES Ibryeok Hwa-gin mit Girok Sijak"
set "T_ABORTED=Jageop-i Chwisodoieotseumnida."
set "T_FORMATTING=Seontaekhan Drive Format Jung..."
set "T_FORMAT_OK=Format Wanryo!"
set "T_SKIP_FMT=Format Geonneottwineun Jung..."
set "T_COPY_EFI=OpenCore EFI Boksa Jung..."
set "T_COPY_OS=macOS Seolchi File Girok Jung..."
set "T_DONE=WANRYO! Hackintosh Boot Volume Junbi Wanryo!"
exit /b 0

:SET_LANG_ES
set "LANG_NAME=Espanol (Spanish)"
set "T_TITLE=HACKINTOSH ALL-IN-ONE TOOLKIT (OPCORE SIMPLIFY + MODO VOLUMEN)"
set "T_CUR_LANG=Idioma Actual"
set "T_M1=Escanear Hardware y Crear EFI Automaticamente (OpCore Simplify)"
set "T_M2=Crear Unidad Booteable desde Imagen Local (.ISO / .DMG / .IMG)"
set "T_M3=Descargar macOS Recovery desde Apple y Grabar en Volumen (OS X -> Tahoe)"
set "T_M4=Todo en Uno A-Z: OpCore Simplify -> Descargar macOS -> Formatear y Grabar"
set "T_M5=Cambiar Idioma (11 Idiomas)"
set "T_M0=Salir"
set "T_PROMPT_CHOICE=Ingrese su opcion"
set "T_STEP1_FILE=Abriendo dialogo para seleccionar imagen macOS (.iso, .dmg, .img)..."
set "T_NO_FILE=Ningun archivo seleccionado. Volviendo al menu principal..."
set "T_SELECTED=Seleccionado"
set "T_STEP2_VER=Confirme la version de macOS:"
set "T_PROMPT_VER=Ingrese numero de version (1-7)"
set "T_WARN_DMG=Selecciono un archivo .DMG. Es BaseSystem.dmg (Online Recovery)? (Y/N)"
set "T_NO_DMG2IMG=No se encontro dmg2img.exe! Use un .ISO o el modo Online Recovery."
set "T_STEP1_DL=Seleccione la version de macOS a descargar de Apple:"
set "T_NO_PY=Python 3 no encontrado! Instalar Python 3.12 via winget ahora? (Y/N)"
set "T_PY_DONE=Python instalado. Cierre esta ventana y vuelva a abrir el .bat!"
set "T_DOWNLOADING=Conectando a servidores de Apple y descargando Recovery..."
set "T_DL_OK=macOS Recovery descargado correctamente!"
set "T_DL_FAIL=Error en la descarga! Verifique su conexion a internet."
set "T_STEP3_EFI_AUTO=Usando carpeta EFI generada por OpCore Simplify:"
set "T_CHANGE_EFI=Cambiar a otra carpeta EFI? (Y/N)"
set "T_STEP3_EFI_ASK=Seleccionar carpeta EFI (OpenCore) para copiar? (Y/N)"
set "T_VOL_LIST=TODOS LOS VOLUMENES / PARTICIONES EN ESTE PC:"
set "T_VOL_WARN=ADVERTENCIA: Verifique letra, etiqueta y tamano. NO elija C: (Windows)!"
set "T_PROMPT_DRIVE=Ingrese la LETRA DE UNIDAD destino (ej. E o E:)"
set "T_DRIVE_INVALID=La letra de unidad no existe!"
set "T_DRIVE_C_BLOCK=BLOQUEO DE SEGURIDAD: La unidad C: esta protegida!"
set "T_PROMPT_FS=Formato de unidad: [1] exFAT  [2] FAT32  [3] Omitir formato (mantener archivos): "
set "T_EFI_TARGET_ASK=Copiar EFI a: [1] Unidad elegida  [2] Particion EFI del sistema en el mismo disco? "
set "T_FINAL_CONFIRM=CONFIRMACION FINAL"
set "T_WIPE_WARN=ADVERTENCIA: SOLO SE MODIFICARA EL VOLUMEN ELEGIDO! Las demas particiones siguen intactas."
set "T_TYPE_YES=Escriba YES para confirmar y comenzar"
set "T_ABORTED=Operacion cancelada."
set "T_FORMATTING=Formateando volumen seleccionado..."
set "T_FORMAT_OK=Volumen formateado!"
set "T_SKIP_FMT=Omitiendo formateo..."
set "T_COPY_EFI=Copiando OpenCore EFI..."
set "T_COPY_OS=Escribiendo instalador de macOS..."
set "T_DONE=COMPLETADO! Volumen de arranque Hackintosh listo!"
exit /b 0

:SET_LANG_FR
set "LANG_NAME=Francais (French)"
set "T_TITLE=HACKINTOSH ALL-IN-ONE TOOLKIT (OPCORE SIMPLIFY + MODE VOLUME)"
set "T_CUR_LANG=Langue Actuelle"
set "T_M1=Scanner le Materiel & Generer EFI Auto (OpCore Simplify)"
set "T_M2=Creer Cle Bootable depuis Image Locale (.ISO / .DMG / .IMG)"
set "T_M3=Telecharger macOS Recovery depuis Apple & Ecrire sur Volume (OS X -> Tahoe)"
set "T_M4=Tout-en-Un A-Z: OpCore Simplify -> Telecharger macOS -> Formater & Ecrire"
set "T_M5=Changer de Langue (11 Langues)"
set "T_M0=Quitter"
set "T_PROMPT_CHOICE=Entrez votre choix"
set "T_STEP1_FILE=Ouverture de la selection de fichier macOS (.iso, .dmg, .img)..."
set "T_NO_FILE=Aucun fichier selectionne. Retour au menu principal..."
set "T_SELECTED=Selectionne"
set "T_STEP2_VER=Confirmez la version de macOS:"
set "T_PROMPT_VER=Entrez le numero de version (1-7)"
set "T_WARN_DMG=Fichier .DMG selectionne. Est-ce BaseSystem.dmg (Online Recovery)? (Y/N)"
set "T_NO_DMG2IMG=dmg2img.exe introuvable! Utilisez un .ISO ou le mode Online Recovery."
set "T_STEP1_DL=Selectionnez la version macOS a telecharger depuis Apple:"
set "T_NO_PY=Python 3 introuvable! Installer Python 3.12 via winget maintenant? (Y/N)"
set "T_PY_DONE=Python installe. Fermez et relancez ce fichier .bat!"
set "T_DOWNLOADING=Connexion aux serveurs Apple et telechargement de Recovery..."
set "T_DL_OK=macOS Recovery telecharge avec succes!"
set "T_DL_FAIL=Echec du telechargement! Verifiez votre connexion internet."
set "T_STEP3_EFI_AUTO=Utilisation du dossier EFI genere par OpCore Simplify:"
set "T_CHANGE_EFI=Changer pour un autre dossier EFI? (Y/N)"
set "T_STEP3_EFI_ASK=Selectionner un dossier EFI (OpenCore) a copier? (Y/N)"
set "T_VOL_LIST=TOUS LES VOLUMES / PARTITIONS SUR CE PC:"
set "T_VOL_WARN=ATTENTION: Verifiez la lettre, le nom et la taille. NE choisissez PAS C:!"
set "T_PROMPT_DRIVE=Entrez la LETTRE DU LECTEUR cible (ex: E ou E:)"
set "T_DRIVE_INVALID=Cette lettre de lecteur n'existe pas!"
set "T_DRIVE_C_BLOCK=SECURITE: Le lecteur systeme C: est bloque!"
set "T_PROMPT_FS=Formatage: [1] exFAT  [2] FAT32  [3] Ignorer le formatage (garder fichiers): "
set "T_EFI_TARGET_ASK=Copier EFI vers: [1] Lecteur choisi  [2] Partition EFI systeme du meme disque? "
set "T_FINAL_CONFIRM=CONFIRMATION FINALE"
set "T_WIPE_WARN=ATTENTION: SEUL LE VOLUME CHOISI SERA MODIFIE! Les autres partitions restent intactes."
set "T_TYPE_YES=Tapez YES pour confirmer et demarrer"
set "T_ABORTED=Operation annulee."
set "T_FORMATTING=Formatage du volume choisi..."
set "T_FORMAT_OK=Volume formate!"
set "T_SKIP_FMT=Formatage ignore..."
set "T_COPY_EFI=Copie d'OpenCore EFI..."
set "T_COPY_OS=Ecriture de l'installateur macOS..."
set "T_DONE=TERMINE! Volume de boot Hackintosh pret!"
exit /b 0

:SET_LANG_DE
set "LANG_NAME=Deutsch (German)"
set "T_TITLE=HACKINTOSH ALL-IN-ONE TOOLKIT (OPCORE SIMPLIFY + VOLUME MODUS)"
set "T_CUR_LANG=Aktuelle Sprache"
set "T_M1=Hardware Scannen & EFI Auto-Erstellen (OpCore Simplify)"
set "T_M2=Boot-Laufwerk aus Lokaler Datei Erstellen (.ISO / .DMG / .IMG)"
set "T_M3=macOS Recovery von Apple Laden & auf Volume Schreiben (OS X -> Tahoe)"
set "T_M4=All-in-One A-Z: OpCore Simplify -> macOS Laden -> Formatieren & Schreiben"
set "T_M5=Sprache Aendern (11 Sprachen)"
set "T_M0=Beenden"
set "T_PROMPT_CHOICE=Ihre Wahl eingeben"
set "T_STEP1_FILE=Dateiauswahl fuer macOS-Image wird geoeffnet..."
set "T_NO_FILE=Keine Datei ausgewaehlt. Zurueck zum Hauptmenue..."
set "T_SELECTED=Ausgewaehlt"
set "T_STEP2_VER=macOS-Version bestaetigen:"
set "T_PROMPT_VER=Versionsnummer eingeben (1-7)"
set "T_WARN_DMG=.DMG-Datei gewaehlt. Ist dies BaseSystem.dmg (Online Recovery)? (Y/N)"
set "T_NO_DMG2IMG=dmg2img.exe nicht gefunden! Bitte .ISO oder Online Recovery verwenden."
set "T_STEP1_DL=macOS-Version zum Download von Apple waehlen:"
set "T_NO_PY=Python 3 nicht gefunden! Python 3.12 jetzt via winget installieren? (Y/N)"
set "T_PY_DONE=Python installiert. Bitte Fenster schliessen und .bat neu starten!"
set "T_DOWNLOADING=Verbindung zu Apple-Servern und Download von Recovery..."
set "T_DL_OK=macOS Recovery erfolgreich heruntergeladen!"
set "T_DL_FAIL=Download fehlgeschlagen! Internetverbindung pruefen."
set "T_STEP3_EFI_AUTO=Verwende erstellten EFI-Ordner von OpCore Simplify:"
set "T_CHANGE_EFI=Anderen EFI-Ordner waehlen? (Y/N)"
set "T_STEP3_EFI_ASK=EFI-Ordner (OpenCore) zum Kopieren waehlen? (Y/N)"
set "T_VOL_LIST=ALLE VOLUMES / PARTITIONEN AUF DIESEM PC:"
set "T_VOL_WARN=WARNUNG: Laufwerksbuchstaben, Name und Groesse pruefen. NICHT C: waehlen!"
set "T_PROMPT_DRIVE=Ziel-LAUFWERKSBUCHSTABEN eingeben (z.B. E oder E:)"
set "T_DRIVE_INVALID=Laufwerksbuchstabe existiert nicht!"
set "T_DRIVE_C_BLOCK=SICHERHEITSSPERRE: Systemlaufwerk C: ist gesperrt!"
set "T_PROMPT_FS=Formatierung: [1] exFAT  [2] FAT32  [3] Nicht formatieren (Dateien behalten): "
set "T_EFI_TARGET_ASK=EFI kopieren nach: [1] Gewaehltes Laufwerk  [2] EFI-Systempartition desselben Datentraegers? "
set "T_FINAL_CONFIRM=ENDGUELTIGE BESTAETIGUNG"
set "T_WIPE_WARN=WARNUNG: NUR DAS GEWAEHLTE VOLUME WIRD BEARBEITET! Andere bleiben erhalten."
set "T_TYPE_YES=YES eingeben zum Bestaetigen und Starten"
set "T_ABORTED=Vorgang abgebrochen."
set "T_FORMATTING=Formatiere gewaehltes Volume..."
set "T_FORMAT_OK=Volume formatiert!"
set "T_SKIP_FMT=Formatierung uebersprungen..."
set "T_COPY_EFI=Kopiere OpenCore EFI..."
set "T_COPY_OS=Schreibe macOS-Installer..."
set "T_DONE=FERTIG! Hackintosh-Bootvolume bereit!"
exit /b 0

:SET_LANG_RU
set "LANG_NAME=Russkiy (Russian)"
set "T_TITLE=HACKINTOSH ALL-IN-ONE TOOLKIT (OPCORE SIMPLIFY + REZHIM TOMOV)"
set "T_CUR_LANG=Tekushchiy Yazyk"
set "T_M1=Skanirovanie Zheleza i Avto-Sborka EFI (OpCore Simplify)"
set "T_M2=Sozdat Zagruzochnyy Tom iz Lokalnogo Fayla (.ISO / .DMG / .IMG)"
set "T_M3=Skachat macOS Recovery s Apple i Zapisat na Tom (OS X -> Tahoe)"
set "T_M4=Avto-Rezhim A-Z: OpCore Simplify -> Skachat macOS -> Formatirovat i Zapisat"
set "T_M5=Smenit Yazyk (11 Yazykov)"
set "T_M0=Vykhod"
set "T_PROMPT_CHOICE=Vvedite nomer punkta"
set "T_STEP1_FILE=Otkrytie okna vybora obraza macOS (.iso, .dmg, .img)..."
set "T_NO_FILE=Fayl ne vybran. Vozvrat v glavnoe menyu..."
set "T_SELECTED=Vybrano"
set "T_STEP2_VER=Podtverdite versiyu macOS:"
set "T_PROMPT_VER=Vvedite nomer versii (1-7)"
set "T_WARN_DMG=Vybran fayl .DMG. Eto BaseSystem.dmg (Online Recovery)? (Y/N)"
set "T_NO_DMG2IMG=dmg2img.exe ne nayden! Ispolzuyte .ISO ili rezhim Online Recovery."
set "T_STEP1_DL=Vyberite versiyu macOS dlya skachivaniya s serverov Apple:"
set "T_NO_PY=Python 3 ne nayden! Ustanovit Python 3.12 cherez winget seychas? (Y/N)"
set "T_PY_DONE=Python ustanovlen. Zakroyte okno i zapustite .bat snova!"
set "T_DOWNLOADING=Podklyuchenie k serveram Apple i skachivanie Recovery..."
set "T_DL_OK=macOS Recovery uspeshno skachan!"
set "T_DL_FAIL=Oshibka skachivaniya! Proverte internet-soedinenie."
set "T_STEP3_EFI_AUTO=Ispolzuetsya papka EFI iz OpCore Simplify:"
set "T_CHANGE_EFI=Vybrat druguyu papku EFI? (Y/N)"
set "T_STEP3_EFI_ASK=Vybrat papku EFI (OpenCore) dlya kopirovaniya? (Y/N)"
set "T_VOL_LIST=VSE TOMA / RAZDELY NA ETOM PK:"
set "T_VOL_WARN=VNIMANIE: Proverte bukvu diska, metku i razmer. NE vybirayte C:!"
set "T_PROMPT_DRIVE=Vvedite BUKVU DISKA naznacheniya (naprimer E ili E:)"
set "T_DRIVE_INVALID=Takaya bukva diska ne sushchestvuet!"
set "T_DRIVE_C_BLOCK=ZASHCHITA: Sistemnyy disk C: zablokirovan!"
set "T_PROMPT_FS=Formatirovanie: [1] exFAT  [2] FAT32  [3] Propustit formatirovanie (sokhranit fayly): "
set "T_EFI_TARGET_ASK=Kopirovat EFI v: [1] Vybrannyy disk  [2] Sistemnyy EFI razdel etogo zhe diska? "
set "T_FINAL_CONFIRM=FINALNOE PODTVERZHDENIE"
set "T_WIPE_WARN=VNIMANIE: BUDET IZMENEN TOLKO VYBRANNYY TOM! Ostalnye ne zatronuty."
set "T_TYPE_YES=Vvedite YES dlya podtverzhdeniya i zapisi"
set "T_ABORTED=Operatsiya otmenena."
set "T_FORMATTING=Formatirovanie vybrannogo toma..."
set "T_FORMAT_OK=Tom otformatirovan!"
set "T_SKIP_FMT=Formatirovanie propushcheno..."
set "T_COPY_EFI=Kopirovanie OpenCore EFI..."
set "T_COPY_OS=Zapis ustanovshchika macOS..."
set "T_DONE=GOTOVO! Zagruzochnyy tom Hackintosh gotov!"
exit /b 0

:SET_LANG_PT
set "LANG_NAME=Portugues (Portuguese)"
set "T_TITLE=HACKINTOSH ALL-IN-ONE TOOLKIT (OPCORE SIMPLIFY + MODO VOLUME)"
set "T_CUR_LANG=Idioma Atual"
set "T_M1=Escanear Hardware & Gerar EFI Automaticamente (OpCore Simplify)"
set "T_M2=Criar Drive Bootavel de Imagem Local (.ISO / .DMG / .IMG)"
set "T_M3=Baixar macOS Recovery da Apple & Gravar no Volume (OS X -> Tahoe)"
set "T_M4=Tudo-em-Um A-Z: OpCore Simplify -> Baixar macOS -> Formatar e Gravar"
set "T_M5=Alterar Idioma (11 Idiomas)"
set "T_M0=Sair"
set "T_PROMPT_CHOICE=Digite sua escolha"
set "T_STEP1_FILE=Abrindo janela para selecionar imagem macOS (.iso, .dmg, .img)..."
set "T_NO_FILE=Nenhum arquivo selecionado. Voltando ao menu principal..."
set "T_SELECTED=Selecionado"
set "T_STEP2_VER=Confirme a versao do macOS:"
set "T_PROMPT_VER=Digite o numero da versao (1-7)"
set "T_WARN_DMG=Arquivo .DMG selecionado. Este e BaseSystem.dmg (Online Recovery)? (Y/N)"
set "T_NO_DMG2IMG=dmg2img.exe nao encontrado! Use um .ISO ou o modo Online Recovery."
set "T_STEP1_DL=Selecione a versao do macOS para baixar da Apple:"
set "T_NO_PY=Python 3 nao encontrado! Instalar Python 3.12 via winget agora? (Y/N)"
set "T_PY_DONE=Python instalado. Feche esta janela e execute o .bat novamente!"
set "T_DOWNLOADING=Conectando aos servidores da Apple e baixando Recovery..."
set "T_DL_OK=macOS Recovery baixado com sucesso!"
set "T_DL_FAIL=Falha no download! Verifique sua conexao com a internet."
set "T_STEP3_EFI_AUTO=Usando pasta EFI gerada pelo OpCore Simplify:"
set "T_CHANGE_EFI=Mudar para outra pasta EFI? (Y/N)"
set "T_STEP3_EFI_ASK=Selecionar pasta EFI (OpenCore) para copiar? (Y/N)"
set "T_VOL_LIST=TODOS OS VOLUMES / PARTICOES NESTE PC:"
set "T_VOL_WARN=AVISO: Verifique letra, rotulo e tamanho. NAO escolha C:!"
set "T_PROMPT_DRIVE=Digite a LETRA DA UNIDADE destino (ex: E ou E:)"
set "T_DRIVE_INVALID=Letra de unidade nao existe!"
set "T_DRIVE_C_BLOCK=BLOQUEIO DE SEGURANCA: A unidade C: esta protegida!"
set "T_PROMPT_FS=Formatacao: [1] exFAT  [2] FAT32  [3] Pular formatacao (manter arquivos): "
set "T_EFI_TARGET_ASK=Copiar EFI para: [1] Unidade escolhida  [2] Particao EFI do sistema no mesmo disco? "
set "T_FINAL_CONFIRM=CONFIRMACAO FINAL"
set "T_WIPE_WARN=AVISO: APENAS O VOLUME SELECIONADO SERA MODIFICADO! Outras particoes ficam intactas."
set "T_TYPE_YES=Digite YES para confirmar e iniciar"
set "T_ABORTED=Operacao cancelada."
set "T_FORMATTING=Formatando volume selecionado..."
set "T_FORMAT_OK=Volume formatado!"
set "T_SKIP_FMT=Pulando formatacao..."
set "T_COPY_EFI=Copiando OpenCore EFI..."
set "T_COPY_OS=Gravando instalador do macOS..."
set "T_DONE=CONCLUIDO! Volume de boot Hackintosh pronto!"
exit /b 0

:SET_LANG_ID
set "LANG_NAME=Bahasa Indonesia (Indonesian)"
set "T_TITLE=HACKINTOSH ALL-IN-ONE TOOLKIT (OPCORE SIMPLIFY + MODE VOLUME)"
set "T_CUR_LANG=Bahasa Saat Ini"
set "T_M1=Pindai Perangkat Keras & Buat EFI Otomatis (OpCore Simplify)"
set "T_M2=Buat Drive Bootable dari File Lokal (.ISO / .DMG / .IMG)"
set "T_M3=Unduh macOS Recovery dari Apple & Tulis ke Volume (OS X -> Tahoe)"
set "T_M4=Otomatis A-Z: OpCore Simplify -> Unduh macOS -> Format & Tulis"
set "T_M5=Ganti Bahasa (11 Bahasa)"
set "T_M0=Keluar"
set "T_PROMPT_CHOICE=Masukkan pilihan Anda"
set "T_STEP1_FILE=Membuka dialog pemilihan file macOS (.iso, .dmg, .img)..."
set "T_NO_FILE=Tidak ada file yang dipilih. Kembali ke menu utama..."
set "T_SELECTED=Dipilih"
set "T_STEP2_VER=Konfirmasi versi macOS:"
set "T_PROMPT_VER=Masukkan nomor versi (1-7)"
set "T_WARN_DMG=Anda memilih file .DMG. Apakah ini BaseSystem.dmg (Online Recovery)? (Y/N)"
set "T_NO_DMG2IMG=dmg2img.exe tidak ditemukan! Gunakan file .ISO atau mode Online Recovery."
set "T_STEP1_DL=Pilih versi macOS untuk diunduh langsung dari Apple:"
set "T_NO_PY=Python 3 tidak ditemukan! Instal Python 3.12 via winget sekarang? (Y/N)"
set "T_PY_DONE=Python terinstal. Tutup jendela ini dan jalankan ulang file .bat!"
set "T_DOWNLOADING=Menghubungkan ke server Apple dan mengunduh Recovery..."
set "T_DL_OK=Berhasil mengunduh macOS Recovery!"
set "T_DL_FAIL=Unduhan gagal! Periksa koneksi internet Anda."
set "T_STEP3_EFI_AUTO=Menggunakan folder EFI otomatis dari OpCore Simplify:"
set "T_CHANGE_EFI=Ganti ke folder EFI lain? (Y/N)"
set "T_STEP3_EFI_ASK=Pilih folder EFI (OpenCore) untuk disalin? (Y/N)"
set "T_VOL_LIST=SEMUA VOLUME / PARTISI DI PC INI:"
set "T_VOL_WARN=PERINGATAN: Periksa huruf drive, label, dan ukuran. JANGAN pilih C:!"
set "T_PROMPT_DRIVE=Masukkan HURUF DRIVE tujuan (misal E atau E:)"
set "T_DRIVE_INVALID=Huruf drive tidak ditemukan!"
set "T_DRIVE_C_BLOCK=BLOKIR KEAMANAN: Drive sistem C: dilindungi!"
set "T_PROMPT_FS=Pilih format: [1] exFAT  [2] FAT32  [3] Lewati format (simpan file lama): "
set "T_EFI_TARGET_ASK=Salin EFI ke: [1] Drive terpilih  [2] Partisi EFI sistem di disk yang sama? "
set "T_FINAL_CONFIRM=KONFIRMASI AKHIR"
set "T_WIPE_WARN=PERINGATAN: HANYA VOLUME TERPILIH YANG DIUBAH! Partisi lain tetap aman."
set "T_TYPE_YES=Ketik YES untuk konfirmasi dan mulai menulis"
set "T_ABORTED=Operasi dibatalkan."
set "T_FORMATTING=Memformat volume terpilih..."
set "T_FORMAT_OK=Volume berhasil diformat!"
set "T_SKIP_FMT=Melewati format..."
set "T_COPY_EFI=Menyalin OpenCore EFI..."
set "T_COPY_OS=Menulis installer macOS..."
set "T_DONE=SELESAI! Volume boot Hackintosh siap!"
exit /b 0

:: ============================================================================
:: INTEGRATED FUNCTION: CHECK PYTHON + DOWNLOAD/RUN OPCORE SIMPLIFY
:: ============================================================================
:ENSURE_AND_RUN_SIMPLIFY
echo.
echo ============================================================================
echo [OPCORE SIMPLIFY] HARDWARE SCAN & AUTO EFI BUILDER
echo ============================================================================

where python >nul 2>&1
if %errorLevel% neq 0 (
    set /p "INST_PY=> !T_NO_PY!: "
    if /i "!INST_PY!"=="Y" (
        winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements
        echo [*] !T_PY_DONE!
        pause
        exit /b 0
    ) else (
        exit /b 1
    )
)

if not exist "%SIMPLIFY_DIR%" (
    echo [*] Downloading OpCore-Simplify from GitHub...
    powershell -NoProfile -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $urls = @('https://github.com/lzhoang2801/OpCore-Simplify/archive/refs/heads/main.zip','https://github.com/lzhoang2801/OpCore-Simplify/archive/refs/heads/master.zip'); $ok=$false; foreach($u in $urls){ try { Invoke-WebRequest -Uri $u -OutFile '%SIMPLIFY_ZIP%' -UseBasicParsing; if((Test-Path '%SIMPLIFY_ZIP%') -and ((Get-Item '%SIMPLIFY_ZIP%').Length -gt 1024)){ $ok=$true; break } } catch {} }; if(-not $ok){ exit 1 }"
    if !errorLevel! neq 0 (
        echo [!] Failed to download OpCore-Simplify from GitHub!
        exit /b 1
    )

    powershell -NoProfile -Command "Expand-Archive -Path '%SIMPLIFY_ZIP%' -DestinationPath '%TOOL_ROOT%\tmp_extract' -Force; $sub = Get-ChildItem '%TOOL_ROOT%\tmp_extract' -Directory | Select-Object -First 1; if($sub){ Move-Item -Path $sub.FullName -Destination '%SIMPLIFY_DIR%' -Force }; Remove-Item '%TOOL_ROOT%\tmp_extract' -Recurse -Force -ErrorAction SilentlyContinue"
    del "%SIMPLIFY_ZIP%" >nul 2>&1
)

set "SIMPLIFY_BAT="
set "SIMPLIFY_PY="
for /r "%SIMPLIFY_DIR%" %%B in (*Simplify*.bat *OpCore*.bat *.bat) do (
    if not defined SIMPLIFY_BAT set "SIMPLIFY_BAT=%%B"
)
for /r "%SIMPLIFY_DIR%" %%P in (*Simplify*.py main.py) do (
    if not defined SIMPLIFY_PY set "SIMPLIFY_PY=%%P"
)

pushd "%SIMPLIFY_DIR%"
if defined SIMPLIFY_BAT (
    call "!SIMPLIFY_BAT!"
) else if defined SIMPLIFY_PY (
    if exist "requirements.txt" python -m pip install -r requirements.txt --quiet >nul 2>&1
    python "!SIMPLIFY_PY!"
) else (
    explorer "%SIMPLIFY_DIR%"
    popd
    exit /b 1
)
popd

set "AUTO_BUILT_EFI="
for /f "delims=" %%D in ('powershell -NoProfile -Command "$efi = Get-ChildItem -Path '%SIMPLIFY_DIR%' -Recurse -Directory -Filter 'EFI' -ErrorAction SilentlyContinue | Where-Object { Test-Path (Join-Path $_.FullName 'OC') } | Sort-Object LastWriteTime -Descending | Select-Object -First 1; if ($efi) { Write-Output $efi.FullName }"') do (
    set "AUTO_BUILT_EFI=%%D"
)

if defined AUTO_BUILT_EFI (
    echo.
    echo [+] !T_STEP3_EFI_AUTO! "!AUTO_BUILT_EFI!"
    set "EFI_PATH=!AUTO_BUILT_EFI!"
)
exit /b 0

:: ============================================================================
:: FLOW 4: ALL-IN-ONE A-Z
:: ============================================================================
:ALL_IN_ONE_FLOW
call :ENSURE_AND_RUN_SIMPLIFY
echo.
echo   [1] !T_M3!
echo   [2] !T_M2!
set /p "AIO_SRC=> !T_PROMPT_CHOICE! (1-2): "
if "%AIO_SRC%"=="2" goto LOCAL_IMAGE_FLOW
goto ONLINE_DOWNLOAD_FLOW

:: ============================================================================
:: FLOW 2: LOCAL IMAGE (ISO / DMG)
:: ============================================================================
:LOCAL_IMAGE_FLOW
echo.
echo [*] !T_STEP1_FILE!

for /f "usebackq delims=" %%I in (`powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; $f = New-Object System.Windows.Forms.OpenFileDialog; $f.Title = 'Select macOS ISO / DMG / BaseSystem.dmg'; $f.Filter = 'macOS Images (*.iso;*.dmg;*.img;*.raw)|*.iso;*.dmg;*.img;*.raw|All Files (*.*)|*.*'; if ($f.ShowDialog() -eq 'OK') { Write-Output $f.FileName }"`) do (
    set "IMAGE_PATH=%%I"
)

if not defined IMAGE_PATH (
    echo [!] !T_NO_FILE!
    timeout /t 2 >nul
    goto MAIN_MENU
)

for %%F in ("%IMAGE_PATH%") do (
    set "FILE_NAME=%%~nxF"
    set "FILE_EXT=%%~xF"
    set "FILE_DIR=%%~dpF"
)

echo  - !T_SELECTED!: "%IMAGE_PATH%"
echo.

echo !T_STEP2_VER!
echo   1. Mac OS X (10.7 - 10.11)
echo   2. macOS Big Sur (11)
echo   3. macOS Monterey (12)
echo   4. macOS Ventura (13)
echo   5. macOS Sonoma (14)
echo   6. macOS Sequoia (15)
echo   7. macOS Tahoe (26) / Custom
set /p "MAC_VER=> !T_PROMPT_VER!: "

set "VER_NAME=macOS"
if "%MAC_VER%"=="1" set "VER_NAME=Mac OS X (10.x)"
if "%MAC_VER%"=="2" set "VER_NAME=macOS Big Sur (11)"
if "%MAC_VER%"=="3" set "VER_NAME=macOS Monterey (12)"
if "%MAC_VER%"=="4" set "VER_NAME=macOS Ventura (13)"
if "%MAC_VER%"=="5" set "VER_NAME=macOS Sonoma (14)"
if "%MAC_VER%"=="6" set "VER_NAME=macOS Sequoia (15)"
if "%MAC_VER%"=="7" set "VER_NAME=macOS Tahoe (26) / Custom"

if /i "%FILE_EXT%"==".dmg" (
    echo.
    set /p "DMG_MODE=> !T_WARN_DMG!: "
    if /i "!DMG_MODE!"=="N" (
        where dmg2img >nul 2>&1
        if !errorLevel! neq 0 (
            echo [!] !T_NO_DMG2IMG!
            pause
            exit /b 1
        ) else (
            dmg2img "%IMAGE_PATH%" "%TEMP%\macos_converted.img"
            set "IMAGE_PATH=%TEMP%\macos_converted.img"
            set "FILE_EXT=.img"
        )
    )
)

set "SOURCE_TYPE=LOCAL"
goto SELECT_EFI_AND_VOLUME

:: ============================================================================
:: FLOW 3: ONLINE RECOVERY DOWNLOAD (MACRECOVERY)
:: ============================================================================
:ONLINE_DOWNLOAD_FLOW
echo.
echo !T_STEP1_DL!
echo   1. Mac OS X (High Sierra 10.13) - Board-ID: Mac-7BA5B2D9E42DDD94
echo   2. macOS Big Sur (11)           - Board-ID: Mac-42FD25EABCABB274
echo   3. macOS Monterey (12)          - Board-ID: Mac-E43C1C25D4880AD6
echo   4. macOS Ventura (13)           - Board-ID: Mac-B4834CEBD52A0C4C
echo   5. macOS Sonoma (14)            - Board-ID: Mac-226CB3C6A851A671
echo   6. macOS Sequoia (15)           - Board-ID: Mac-937A206F2EE63C01
echo   7. macOS Tahoe (26)             - Board-ID: Mac-937A206F2EE63C01 (latest)
echo.
set /p "DL_VER=> !T_PROMPT_VER!: "

set "BOARD_ID="
set "MLB=00000000000000000"
set "OS_TYPE=default"

if "%DL_VER%"=="1" (
    set "VER_NAME=Mac OS X / High Sierra (10.13)"
    set "BOARD_ID=Mac-7BA5B2D9E42DDD94"
)
if "%DL_VER%"=="2" (
    set "VER_NAME=macOS Big Sur (11)"
    set "BOARD_ID=Mac-42FD25EABCABB274"
)
if "%DL_VER%"=="3" (
    set "VER_NAME=macOS Monterey (12)"
    set "BOARD_ID=Mac-E43C1C25D4880AD6"
)
if "%DL_VER%"=="4" (
    set "VER_NAME=macOS Ventura (13)"
    set "BOARD_ID=Mac-B4834CEBD52A0C4C"
)
if "%DL_VER%"=="5" (
    set "VER_NAME=macOS Sonoma (14)"
    set "BOARD_ID=Mac-226CB3C6A851A671"
)
if "%DL_VER%"=="6" (
    set "VER_NAME=macOS Sequoia (15)"
    set "BOARD_ID=Mac-937A206F2EE63C01"
)
if "%DL_VER%"=="7" (
    set "VER_NAME=macOS Tahoe (26)"
    set "BOARD_ID=Mac-937A206F2EE63C01"
    set "OS_TYPE=latest"
)

if not defined BOARD_ID goto ONLINE_DOWNLOAD_FLOW

where python >nul 2>&1
if %errorLevel% neq 0 (
    set /p "INSTALL_PY=> !T_NO_PY!: "
    if /i "!INSTALL_PY!"=="Y" (
        winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements
        echo [*] !T_PY_DONE!
        pause
        exit /b 0
    ) else (
        exit /b 1
    )
)

set "WORK_DIR=%TOOL_ROOT%\Recovery_DL"
if not exist "%WORK_DIR%" mkdir "%WORK_DIR%"
set "MACREC_PY=%WORK_DIR%\macrecovery.py"

if not exist "%MACREC_PY%" (
    powershell -NoProfile -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/acidanthera/OpenCorePkg/master/Utilities/macrecovery/macrecovery.py' -OutFile '%MACREC_PY%'"
)

echo [*] !T_DOWNLOADING!
if exist "%WORK_DIR%\com.apple.recovery.boot" rmdir /s /q "%WORK_DIR%\com.apple.recovery.boot"

python "%MACREC_PY%" -b %BOARD_ID% -m %MLB% -os %OS_TYPE% -o "%WORK_DIR%\com.apple.recovery.boot" download

if not exist "%WORK_DIR%\com.apple.recovery.boot\BaseSystem.dmg" (
    echo [!] !T_DL_FAIL!
    pause
    exit /b 1
)

echo [+] !T_DL_OK!
set "SOURCE_TYPE=ONLINE_RECOVERY"
set "RECOVERY_FOLDER=%WORK_DIR%\com.apple.recovery.boot"

:: ============================================================================
:: STEP 3: EFI FOLDER + DIRECT VOLUME / DRIVE LETTER SELECTION
:: ============================================================================
:SELECT_EFI_AND_VOLUME
echo.
if defined EFI_PATH (
    echo [*] !T_STEP3_EFI_AUTO! "!EFI_PATH!"
    set /p "CHANGE_EFI=> !T_CHANGE_EFI!: "
    if /i "!CHANGE_EFI!"=="Y" set "EFI_PATH="
)

if not defined EFI_PATH (
    set /p "WANT_EFI=> !T_STEP3_EFI_ASK!: "
    if /i "!WANT_EFI!"=="Y" (
        for /f "usebackq delims=" %%E in (`powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; $d = New-Object System.Windows.Forms.FolderBrowserDialog; $d.Description = 'Select EFI folder (containing BOOT and OC)'; if ($d.ShowDialog() -eq 'OK') { Write-Output $d.SelectedPath }"`) do (
            set "EFI_PATH=%%E"
        )
    )
)

echo.
echo ============================================================================
echo !T_VOL_LIST!
echo ============================================================================
powershell -NoProfile -Command "Get-Volume | Where-Object { $_.DriveLetter -ne $null } | Sort-Object DriveLetter | Select-Object @{Name='Drive';Expression={$_.DriveLetter + ':'}}, @{Name='Label';Expression={$_.FileSystemLabel}}, @{Name='FS';Expression={$_.FileSystem}}, @{Name='Size(GB)';Expression={[math]::Round($_.Size/1GB,2)}}, @{Name='Free(GB)';Expression={[math]::Round($_.SizeRemaining/1GB,2)}}, @{Name='Disk';Expression={(Get-Partition -DriveLetter $_.DriveLetter -ErrorAction SilentlyContinue).DiskNumber}} | Format-Table -AutoSize"

echo [!] !T_VOL_WARN!
echo.
set "RAW_DRIVE="
set /p "RAW_DRIVE=> !T_PROMPT_DRIVE!: "

if not defined RAW_DRIVE exit /b 1
set "TARGET_DRIVE=%RAW_DRIVE::=%"
set "TARGET_DRIVE=%TARGET_DRIVE:\=%"
set "TARGET_DRIVE=%TARGET_DRIVE: =%"

for %%L in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if /i "%TARGET_DRIVE%"=="%%L" set "TARGET_DRIVE=%%L"
)

if /i "%TARGET_DRIVE%"=="C" (
    echo [!] !T_DRIVE_C_BLOCK!
    pause
    exit /b 1
)

powershell -NoProfile -Command "if (-not (Get-Volume -DriveLetter '%TARGET_DRIVE%' -ErrorAction SilentlyContinue)) { exit 1 }"
if %errorLevel% neq 0 (
    echo [!] !T_DRIVE_INVALID! ^(%TARGET_DRIVE%:^)
    pause
    exit /b 1
)

set /p "FS_OPT=> !T_PROMPT_FS!"
set "DO_FORMAT=1"
set "TARGET_FS=exFAT"
set "TARGET_LABEL=MACOS_BOOT"
if "%FS_OPT%"=="2" (
    set "TARGET_FS=FAT32"
    set "TARGET_LABEL=EFI_BOOT"
)
if "%FS_OPT%"=="3" (
    set "DO_FORMAT=0"
)

set "EFI_DEST_MODE=1"
if defined EFI_PATH (
    set /p "EFI_DEST_MODE=> !T_EFI_TARGET_ASK!"
)

echo.
echo ============================================================================
echo [!T_FINAL_CONFIRM!]
echo  - macOS        : %VER_NAME%
echo  - Target Drive : %TARGET_DRIVE%:
if "%DO_FORMAT%"=="1" (
    echo  - Format Mode  : Quick Format %TARGET_FS% ^(Label: %TARGET_LABEL%^)
) else (
    echo  - Format Mode  : Skip Format ^(Keep existing files^)
)
if defined EFI_PATH echo  - EFI Folder   : %EFI_PATH% ^(Mode: %EFI_DEST_MODE%^)
echo ============================================================================
echo [!] !T_WIPE_WARN!
set /p "CONFIRM=> !T_TYPE_YES!: "

if /i not "%CONFIRM%"=="YES" (
    echo [*] !T_ABORTED!
    pause
    exit /b 0
)

echo.
if "%DO_FORMAT%"=="1" (
    echo [*] !T_FORMATTING! ^(%TARGET_DRIVE%: - %TARGET_FS%^)
    format %TARGET_DRIVE%: /FS:%TARGET_FS% /V:%TARGET_LABEL% /Q /Y
    if !errorLevel! neq 0 (
        echo [!] Format failed! Check if %TARGET_DRIVE%: is open in another program.
        pause
        exit /b 1
    )
    echo [+] !T_FORMAT_OK!
) else (
    echo [*] !T_SKIP_FMT!
)
echo.

set "REMOVED_EFI_LETTER=0"
if defined EFI_PATH (
    echo [*] !T_COPY_EFI!
    if "%EFI_DEST_MODE%"=="2" (
        for /f "delims=" %%D in ('powershell -NoProfile -Command "$p = Get-Partition -DriveLetter '%TARGET_DRIVE%' -ErrorAction SilentlyContinue; if ($p) { Write-Output $p.DiskNumber }"') do (
            set "PARENT_DISK=%%D"
        )
        set "SYS_EFI_PART="
        if defined PARENT_DISK (
            for /f "delims=" %%P in ('powershell -NoProfile -Command "$p = Get-Partition -DiskNumber !PARENT_DISK! | Where-Object { $_.Type -eq 'System' -or $_.GptType -eq '{c12a7328-f81f-11d2-ba4b-00a0c93ec93b}' } | Select-Object -First 1; if ($p) { Write-Output $p.PartitionNumber }"') do (
                set "SYS_EFI_PART=%%P"
            )
        )
        if defined SYS_EFI_PART (
            set "DP_EFI=%TEMP%\hackintosh_efi_mnt.txt"
            (
                echo select disk !PARENT_DISK!
                echo select partition !SYS_EFI_PART!
                echo assign letter=S
                echo exit
            ) > "%DP_EFI%"
            diskpart /s "%DP_EFI%" >nul 2>&1
            del "%DP_EFI%" >nul 2>&1
            set "REMOVED_EFI_LETTER=1"
            if exist "%EFI_PATH%\OC" (
                xcopy "%EFI_PATH%" "S:\EFI\" /E /H /C /I /Y >nul
            ) else (
                xcopy "%EFI_PATH%" "S:\" /E /H /C /I /Y >nul
            )
        ) else (
            if exist "%EFI_PATH%\OC" (
                xcopy "%EFI_PATH%" "%TARGET_DRIVE%:\EFI\" /E /H /C /I /Y >nul
            ) else (
                xcopy "%EFI_PATH%" "%TARGET_DRIVE%:\" /E /H /C /I /Y >nul
            )
        )
    ) else (
        if exist "%EFI_PATH%\OC" (
            xcopy "%EFI_PATH%" "%TARGET_DRIVE%:\EFI\" /E /H /C /I /Y >nul
        ) else (
            xcopy "%EFI_PATH%" "%TARGET_DRIVE%:\" /E /H /C /I /Y >nul
        )
    )
)

echo [*] !T_COPY_OS!
if "%SOURCE_TYPE%"=="ONLINE_RECOVERY" (
    xcopy "%RECOVERY_FOLDER%" "%TARGET_DRIVE%:\com.apple.recovery.boot\" /E /H /C /I /Y >nul
) else if /i "%FILE_EXT%"==".iso" (
    powershell -NoProfile -Command "$m = Mount-DiskImage -ImagePath '%IMAGE_PATH%' -PassThru; $vol = $m | Get-Volume; $d = if ($vol -and $vol.DriveLetter) { $vol.DriveLetter + ':\' } else { '' }; if (-not $d) { Dismount-DiskImage -ImagePath '%IMAGE_PATH%' -ErrorAction SilentlyContinue; Write-Host '[!] Cannot mount ISO directly on Windows (Apple HFS+/APFS ISO). Use Online Recovery mode.'; exit 1 }; robocopy $d '%TARGET_DRIVE%:\' /E /R:1 /W:1 /NP; Dismount-DiskImage -ImagePath '%IMAGE_PATH%' -ErrorAction SilentlyContinue"
) else if /i "%FILE_EXT%"==".dmg" (
    mkdir "%TARGET_DRIVE%:\com.apple.recovery.boot" >nul 2>&1
    copy /Y "%IMAGE_PATH%" "%TARGET_DRIVE%:\com.apple.recovery.boot\BaseSystem.dmg" >nul
    for %%C in ("%FILE_DIR%*.chunklist") do (
        copy /Y "%%C" "%TARGET_DRIVE%:\com.apple.recovery.boot\BaseSystem.chunklist" >nul
    )
) else (
    copy /Y "%IMAGE_PATH%" "%TARGET_DRIVE%:\"
)

if "%REMOVED_EFI_LETTER%"=="1" (
    set "DP_CLEAN=%TEMP%\hackintosh_efi_unmnt.txt"
    (
        echo select disk !PARENT_DISK!
        echo select partition !SYS_EFI_PART!
        echo remove letter=S
        echo exit
    ) > "%DP_CLEAN%"
    diskpart /s "%DP_CLEAN%" >nul 2>&1
    del "%DP_CLEAN%" >nul 2>&1
)

echo ============================================================================
echo [OK] !T_DONE! ^(%VER_NAME% - Drive %TARGET_DRIVE%:^)
echo ============================================================================
pause
exit /b 0
