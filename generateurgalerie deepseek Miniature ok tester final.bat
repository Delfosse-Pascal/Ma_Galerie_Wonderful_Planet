@echo off
title Générateur de Galerie d'Images
color 0A
echo ============================================
echo   GENERATEUR DE GALERIE D'IMAGES - CMS LOCAL
echo ============================================
echo.

REM Vérifier si ImageMagick est installé
where magick >nul 2>nul
if %errorlevel% neq 0 (
    echo ATTENTION: ImageMagick n'est pas installé ou n'est pas dans le PATH.
    echo Téléchargez-le depuis: https://imagemagick.org/script/download.php
    echo.
    pause
    exit /b 1
)

REM Obtenir le chemin du script
set "SCRIPT_DIR=%~dp0"
echo Dossier du script: %SCRIPT_DIR%
echo.

REM Activer delayed expansion pour les boucles
setlocal enabledelayedexpansion

REM Créer les dossiers nécessaires
if not exist "%SCRIPT_DIR%thumbnails" mkdir "%SCRIPT_DIR%thumbnails"
if not exist "%SCRIPT_DIR%pages" mkdir "%SCRIPT_DIR%pages"

REM Compter le nombre d'images (liste d'extensions élargie)
set image_count=0
for %%f in ("%SCRIPT_DIR%images\*.jpg" "%SCRIPT_DIR%images\*.jpeg" "%SCRIPT_DIR%images\*.png" "%SCRIPT_DIR%images\*.bmp" "%SCRIPT_DIR%images\*.gif" "%SCRIPT_DIR%images\*.webp" "%SCRIPT_DIR%images\*.tif" "%SCRIPT_DIR%images\*.tiff" "%SCRIPT_DIR%images\*.heic" "%SCRIPT_DIR%images\*.heif" "%SCRIPT_DIR%images\*.avif") do (
    set /a image_count+=1
)

echo Nombre d'images trouvées: %image_count%
echo.

if %image_count%==0 (
    echo Aucune image trouvée dans le dossier 'images'.
    echo Placez vos images dans le dossier 'images' avant de relancer le script.
    pause
    exit /b 1
)

REM Calculer le nombre de pages nécessaires (60 images par page)
set /a pages_needed=(%image_count% + 59) / 60
echo Nombre de pages à générer: %pages_needed%
echo.

REM Créer la page d'accueil (index.html)
echo Création de la page d'accueil...
(
echo ^<!DOCTYPE html^>
echo ^<html lang="fr"^>
echo ^<head^>
echo     ^<meta charset="UTF-8"^>
echo     ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
echo     ^<title^>Le site de Pascal Delfosse - Inventaire des tiroirs^</title^>
echo     ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.png" type="image/png"^>
echo     ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
echo     ^<link rel="shortcut icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
echo     ^<link rel="stylesheet" type="text/css" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/style.css"^>
echo     ^<link rel="stylesheet" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/basedusite.css"^>
echo     ^<link rel="stylesheet" href="style.css"^>
echo     ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/script.js"^>^</script^>
echo     ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/menu.js" defer^>^</script^>
echo ^</head^>
echo ^<body^>
echo     ^<nav class="social-menu"^>
echo         ^<ul^>
echo             ^<li^>^<a href="https://fr.pinterest.com/pascal509/mes-tableaux-tous-genre/" target="_blank"^>Pinterest^</a^>^</li^>
echo             ^<li^>^<a href="https://www.flickr.com/photos/delfossepascal" target="_blank"^>Flickr^</a^>^</li^>
echo             ^<li^>^<a href="https://www.tumblr.com/lestoilesdepascal" target="_blank"^>Tumblr^</a^>^</li^>
echo             ^<li^>^<a href="https://x.com/PascalDelfossee" target="_blank"^>X^</a^>^</li^>
echo             ^<li^>^<a href="https://www.tiktok.com/@delfossepascal" target="_blank"^>TikTok^</a^>^</li^>
echo             ^<li^>^<a href="https://www.youtube.com/c/DelfossePascal" target="_blank"^>YouTube^</a^>^</li^>
echo         ^</ul^>
echo     ^</nav^>
echo     ^<header^>^</header^>
echo     ^<div class="container"^>
echo         ^<header^>
echo             ^<h1^>^<span class="highlight"^>^&hearts;^</span^> Galerie Wallpapers HD ^<span class="highlight"^>^&hearts;^</span^>^</h1^>
echo             ^<p class="subtitle"^>Galerie locale avec %image_count% images - %pages_needed% pages^</p^>
echo         ^</header^>
echo.
echo         ^<main^>
echo             ^<div class="intro"^>
echo                 ^<p^>Bienvenue dans votre galerie d'images locale ! Cette galerie a ete generee automatiquement a partir de vos wallpapers HD.^</p^>
echo                 ^<div class="stats"^>
echo                     ^<div class="stat-item"^>^<span^>%image_count%^</span^>Images^</div^>
echo                     ^<div class="stat-item"^>^<span^>%pages_needed%^</span^>Pages^</div^>
echo                     ^<div class="stat-item"^>^<span^>60^</span^>Par page^</div^>
echo                 ^</div^>
echo             ^</div^>
echo.
echo             ^<h2^>Les pages de la galerie^</h2^>
echo             ^<div class="page-list"^>
) > "%SCRIPT_DIR%index.html"

REM Générer les liens vers les pages (format 3 chiffres : 001, 002, ...)
for /l %%i in (1,1,%pages_needed%) do (
    set "page_num=%%i"
    set "page_num_formatted=00%%i"
    set "page_num_formatted=!page_num_formatted:~-3!"
    
    (
    echo                 ^<a href="pages/Page_Wallpaper_!page_num_formatted!.html" class="page-link"^>
    echo                     ^<div class="page-icon"^>P!page_num_formatted!^</div^>
    echo                     ^<span^>Page_!page_num_formatted!^</span^>
    echo                 ^</a^>
    ) >> "%SCRIPT_DIR%index.html"
)

REM Fin de la page d'accueil
(
echo             ^</div^>
echo         ^</main^>
echo.
echo         ^<footer^>
echo             ^<p^>Galerie generee le %date% a %time%^</p^>
echo             ^<p^>CMS Local - Utilisez generate-gallery.bat pour actualiser^</p^>
echo         ^</footer^>
echo     ^</div^>
echo     ^<script src="script.js"^>^</script^>
echo ^</body^>
echo ^</html^>
) >> "%SCRIPT_DIR%index.html"

echo Page d'accueil créée avec succès!
echo.

REM Traitement des images et creation des pages
set current_image=0
set page_num=1
set images_in_current_page=0

REM CORRECTION: Traiter directement chaque image sans construire de liste
for %%f in ("%SCRIPT_DIR%images\*.jpg" "%SCRIPT_DIR%images\*.jpeg" "%SCRIPT_DIR%images\*.png" "%SCRIPT_DIR%images\*.bmp" "%SCRIPT_DIR%images\*.gif" "%SCRIPT_DIR%images\*.webp" "%SCRIPT_DIR%images\*.tif" "%SCRIPT_DIR%images\*.tiff" "%SCRIPT_DIR%images\*.heic" "%SCRIPT_DIR%images\*.heif" "%SCRIPT_DIR%images\*.avif") do (
    set /a current_image+=1
    
    REM Extraire le nom de fichier et extension
    set "full_path=%%~f"
    set "filename=%%~nxf"
    set "name_only=%%~nf"
    set "extension=%%~xf"
    
    echo [!current_image!/%image_count%] Traitement de: !filename!
    
    REM Créer la miniature si elle n'existe pas
    set "thumbname=thumb_!name_only!!extension!"
    
    if not exist "%SCRIPT_DIR%thumbnails\!thumbname!" (
        echo   Creation miniature: !thumbname!
        magick "!full_path!" -resize 400x300^> -quality 85 "%SCRIPT_DIR%thumbnails\!thumbname!"
        if !errorlevel! neq 0 (
            echo   ERREUR lors de la creation de la miniature pour !filename!
        )
    ) else (
        echo   Miniature existante: !thumbname!
    )
    
    REM Ajouter l'image à la page actuelle
    if !images_in_current_page! equ 0 (
        REM Nouvelle page
        call :CreateNewPage !page_num!
    )
    
    call :AddImageToPage "!filename!" "!name_only!" "!extension!" "!thumbname!"
    
    set /a images_in_current_page+=1
    
    REM Si on a atteint 60 images, passer à la page suivante
    if !images_in_current_page! equ 60 (
        call :FinishPage !page_num!
        set /a page_num+=1
        set images_in_current_page=0
    )
)

REM Finir la dernière page si nécessaire
if !images_in_current_page! gtr 0 (
    call :FinishPage !page_num!
)

echo.
echo ============================================
echo   GENERATION TERMINEE AVEC SUCCES !
echo ============================================
echo.
echo Résumé:
echo - Page d'accueil: %SCRIPT_DIR%index.html
echo - Pages générées: %pages_needed% dans le dossier 'pages'
echo - Miniatures: dans le dossier 'thumbnails'
echo.
echo Ouvrez 'index.html' dans votre navigateur pour voir la galerie.
echo.
pause
endlocal
exit /b 0

REM ============================================
REM SOUS-ROUTINES
REM ============================================

:CreateNewPage
set "pindex=%1"
set "page_num_formatted=00%pindex%"
set "page_num_formatted=!page_num_formatted:~-3!"
set "current_page_file=%SCRIPT_DIR%pages\Page_Wallpaper_!page_num_formatted!.html"

echo.
echo === Création de la page: Page_Wallpaper_!page_num_formatted!.html ===

REM Créer l'en-tête de la page
(
echo ^<!DOCTYPE html^>
echo ^<html lang="fr"^>
echo ^<head^>
echo     ^<meta charset="UTF-8"^>
echo     ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
echo     ^<title^>Wallpapers HD - Page !page_num_formatted!^</title^>
echo     ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.png" type="image/png"^>
echo     ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
echo     ^<link rel="shortcut icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
echo     ^<link rel="stylesheet" type="text/css" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/style.css"^>
echo     ^<link rel="stylesheet" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/basedusite.css"^>
echo     ^<link rel="stylesheet" href="../style.css"^>
echo     ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/script.js"^>^</script^>
echo     ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/menu.js" defer^>^</script^>
echo ^</head^>
echo ^<body^>
echo     ^<nav class="social-menu"^>
echo         ^<ul^>
echo             ^<li^>^<a href="https://fr.pinterest.com/pascal509/mes-tableaux-tous-genre/" target="_blank"^>Pinterest^</a^>^</li^>
echo             ^<li^>^<a href="https://www.flickr.com/photos/delfossepascal" target="_blank"^>Flickr^</a^>^</li^>
echo             ^<li^>^<a href="https://www.tumblr.com/lestoilesdepascal" target="_blank"^>Tumblr^</a^>^</li^>
echo             ^<li^>^<a href="https://x.com/PascalDelfossee" target="_blank"^>X^</a^>^</li^>
echo             ^<li^>^<a href="https://www.tiktok.com/@delfossepascal" target="_blank"^>TikTok^</a^>^</li^>
echo             ^<li^>^<a href="https://www.youtube.com/c/DelfossePascal" target="_blank"^>YouTube^</a^>^</li^>
echo         ^</ul^>
echo     ^</nav^>
echo     ^<header^>^</header^>
echo     ^<div class="container"^>
echo         ^<header^>
echo             ^<h1^>^<span class="highlight"^>^&hearts;^</span^> Wallpapers HD - Page !page_num_formatted! ^<span class="highlight"^>^&hearts;^</span^>^</h1^>
echo             ^<nav class="breadcrumb"^>
echo                 ^<a href="../index.html"^>Accueil^</a^> ^&gt; Page !page_num_formatted!
echo             ^</nav^>
echo         ^</header^>
echo.
echo         ^<main^>
echo             ^<div class="gallery-controls"^>
echo                 ^<a href="../index.html" class="btn"^>^&larr; Retour a l'accueil^</a^>
echo             ^</div^>
echo.
echo             ^<div class="gallery"^>
) > "!current_page_file!"

goto :eof

:AddImageToPage
set "image_filename=%~1"
set "image_name=%~2"
set "image_ext=%~3"
set "thumb_name=%~4"

(
echo                 ^<div class="gallery-item"^>
echo                     ^<a href="../images/!image_filename!" class="lightbox-trigger" target="_blank"^>
echo                         ^<img src="../thumbnails/!thumb_name!" alt="!image_name!" loading="lazy"^>
echo                     ^</a^>
echo                     ^<div class="image-name"^>!image_name!^</div^>
echo                 ^</div^>
) >> "!current_page_file!"

goto :eof

:FinishPage
set "pindex=%1"
set "page_num_formatted=00%pindex%"
set "page_num_formatted=!page_num_formatted:~-3!"
set "current_page_file=%SCRIPT_DIR%pages\Page_Wallpaper_!page_num_formatted!.html"

REM Fermer la galerie et la page
(
echo             ^</div^>
echo.
echo             ^<div class="pagination"^>
echo                 ^<p^>Page !page_num_formatted! sur %pages_needed%^</p^>
echo             ^</div^>
echo         ^</main^>
echo.
echo         ^<footer^>
echo             ^<p^>^&copy; Galerie generee automatiquement le %date%^</p^>
echo         ^</footer^>
echo     ^</div^>
echo     ^<script src="../script.js"^>^</script^>
echo ^</body^>
echo ^</html^>
) >> "!current_page_file!"

echo   === Page !page_num_formatted! terminée avec !images_in_current_page! images ===
echo.
goto :eof