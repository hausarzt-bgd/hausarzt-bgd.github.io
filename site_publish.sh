#!/bin/sh

# Define variables
CUSTOM_DOMAIN="hausarzt-bgd.de"  # Replace with your custom domain
BUILD_DIR="_site"
BRANCH="gh-pages"
REMOTE="origin"  # Default remote repository

# Build the Jekyll site
jekyll build

# Ensure the CNAME file is in the build directory
echo $CUSTOM_DOMAIN > $BUILD_DIR/CNAME

# Add changes to the _site directory
git add $BUILD_DIR

# Commit the changes
git commit -m "Site Update with custom domain"

# Force push the changes to the gh-pages branch
git push -f $REMOTE `git subtree split --prefix $BUILD_DIR master`:$BRANCH

# Serve the site locally for development/testing
jekyll serve