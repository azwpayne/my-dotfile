function fishcheck-all --description "Check syntax for all Fish config files"
    for f in ~/.config/fish/**/*.fish
        echo "checking $f"
        fish --no-config --no-execute $f; or return 1
    end
end
