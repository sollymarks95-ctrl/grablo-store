#!/bin/bash
echo "🚀 GRABLO Static Deploy — grablo.co.il"
echo ""
# Install Vercel CLI if needed
if ! command -v vercel &>/dev/null; then
  echo "📦 מתקין Vercel CLI..."
  npm i -g vercel
fi
echo "🔐 מתחבר (יפתח דפדפן)..."
vercel login
echo ""
echo "🚀 מדפלוי..."
vercel --prod --yes
echo ""
echo "🌐 מוסיף את הדומין grablo.co.il..."
vercel domains add grablo.co.il --yes 2>/dev/null || true
vercel domains add www.grablo.co.il --yes 2>/dev/null || true
echo ""
echo "📋 הגדרות DNS נדרשות:"
vercel domains inspect grablo.co.il 2>/dev/null || echo "עדכן DNS ידנית — ראה הוראות למטה"
echo ""
echo "✅ סיום! עדכן DNS אצל הרשם שלך:"
echo "   A     @    76.76.21.21"
echo "   CNAME www  cname.vercel-dns.com"
echo ""
echo "SSL יותקן אוטומטית תוך 2-5 דקות אחרי DNS ✓"
