figlet -f slant "GitHub Repo Creator" | gum style \
  --border thick \
  --margin "1" \
  --padding "1 3" \
  | lolcat -p 1 -S 4

read -p "Repo's Name: " NAME
read -n 1 -p "Do you want your repo to be public? (y/n): " IS_PUBLIC
echo

if [[ "$IS_PUBLIC" == "y" || "$IS_PUBLIC" == "Y" ]]; then 
	echo "Creating a public repository"
	gh repo create $NAME --public
else
	echo "Creating a private repository"
	gh repo create $NAME --private
fi

git init 
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/ManuelBanchero/$NAME.git
git push -u origin main  
