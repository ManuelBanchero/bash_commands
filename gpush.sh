read -p "Commit: "  COMMIT

git add .
git commit -m "$COMMIT"
git push origin main
