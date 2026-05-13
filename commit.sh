set -e

echo "Staging changes..."
git add .
read -p "Enter commit message: " message

echo "Committing changes..."
git commit -m "$message"

read -p "Do you want to push changes to GitHub? (y/n): " choice

if [ "$choice" = "y" ]; then
    echo "Pushing changes to GitHub..."
    git push
else
    echo "Changes not pushed to GitHub."
fi