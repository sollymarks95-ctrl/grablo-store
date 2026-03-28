@echo off
echo GRABLO Static Deploy
where vercel >nul 2>&1 || npm i -g vercel
vercel login
vercel --prod --yes
vercel domains add grablo.co.il --yes
echo.
echo Update DNS at your registrar:
echo   A record:     @    -^>  76.76.21.21
echo   CNAME record: www  -^>  cname.vercel-dns.com
echo.
echo SSL installs automatically after DNS update!
pause
