#Variables
bpm_version=0.5
availables_pkg="[hellobinary] [ClassiCube] [Aerofyl/Fetch]"

#This is where the packages are stored you can modify by adding your own server
bpm_repository="https://raw.githubusercontent.com/zackX86/BPM-FILES/main/"



echo "Welcome to BPM $bpm_version <h> for help "
mkdir ~/.bpm_apps
while true; do

    read -p "> " appname
    
    #Download and execute binary app
    
    if [ $appname = "hellobinary" ]; then
        
        wget -O hello $bpm_repository/hello
        chmod +x hello
        mv hello ~/.bpm_apps
        
        echo "alias hello='~/.bpm_apps/hello'" >> ~/.bashrc
        source ~/.bashrc
        
        echo "Done ! Restart terminal to execute app"
        
        continue
    
    elif [ $appname = "fetch" ]; then
        wget -O fetch $bpm_repository/fetch
        chmod +x fetch
        mv fetch ~/.bpm_apps

        echo "alias fetch='~/.bpm_apps/fetch'" >> ~/.bashrc
        source ~/.bashrc
        
        echo "Done ! Restart terminal to execute app (fetch is a project from https://github.com/areofyl/fetch)"
        
        continue
    
    elif [ $appname = "ClassiCube" ]; then
        wget -O classicube $bpm_repository/ClassiCube
        chmod +x classicube
        mv classicube ~/.bpm_apps

        echo "alias classicube='~/.bpm_apps/classicube'" >> ~/.bashrc
        source ~/.bashrc
        
        echo "Done ! Restart terminal to execute app (ClassiCube is a project from https://github.com/ClassiCube/ClassiCube)"
        
        continue

    


    

    #display version with cool ascii (god this was so long to implement)
    elif [ $appname = "version" ]; then
        cat <<'EOF'


█▀▀▀▀▀▀▀▀▀▀▄▄     █▀▀▀▀▀▀▀▀▀▀▄▄          ▄▄▀▀▀▄   ▄▀▄▄         █▀▀▀▀▀█▓   ▓█▀▀▀▀█     ▄▄▀▀▀▀▄▄              █▀▀▀▀▀▀▀▀▀▀▀▀▀▀█ 
▓▌    ▄▄     ▀█▄  ▓▌    ▄▄     ▀█▄     ▄▀      ▀▄▀    ▀▄       ▓▌    █▒   ▒█    █   ▄▀        ▀▄            ▓▌             ░ 
▒█    ▓▒▀▀▄    ▐█▄▒█    ▓▒▀▀▄    ▐█▄  ▄▀   ▄▄      ▄▄   ▀▄     ▒█    ░░   ░░    ░ ▄▀    ▄▀▀▄    ▀▄          ▒█    ░▀▀▀▄    ▒ 
░█░░░░▒░▒▒▓▓░░░░▒▒░█░░░░▒░▒▒▓▓░░░░▒▒ ▐▌░░░▓▓▒▓░░░ ▓▒▓▓░░░▐▌    ░█░░░░░░   ░▒░░░░▒▐▌░░░░▓▓▒▒▓▓░░░░▐▌         ░█░░░░▒▒▒▒▓▀▀▀▀▀ 
 █░░░░░▄▄▄▄▓▌░▄▀▓░ █░░░░░▄▄▄▄▀░░░█▓░  ░░░▐▌░ ▐▌░░░▒ ░▐▌░░░      ░░░░░▒░   ░▓░░░░▓ ░░░░▐▌░  ░▐▌░░░░           █░░░░▓▄▄▄▄▄▄▄▒░ 
 █▒▒▒▒▓▓▓▓▓▓▓▒▀▄   █▒▒▒▒▓▓▓▓▓▓▓▒█▒░  ░▒▒▒▓░  ░▓▒▒▒░  ░▓▒▒▒░     ▒▒▒▒▒▓░   ░▓▒▒▒▒▓░▒▒▒▒▓░    ░▓▒▒▒▒░          █▒▒▒▒▒▒▒▒▒▒▒▒▀▄ 
 ░▒▒▒▒█▀▀▀▀▀▒▒▒▒█  ░▒▒▒▒█▀▀▀▀▀▀▀▓▒   ▒▓▒▒▒    ▒▒▒▓▒   ▒▒▒▓▒     ▓▓▒▒▒▒▌   ▐▒▒▒▒▓▓▒▓▒▒▒▒      ▒▒▒▒▓▒  ▄▄▄▄▄   ░▀▀▀▀▀▀▀▀▄▓▓▓▓▓█
 ▒▓▓▓▓▓░▒▒▓▓░▓▓▓▐▌ ▒▓▓▓▓▓░▒▒▓▓▓▒░    ▐▌▓▓░    ░▓▓▓▒   ░▓▓▐▌     ▓▌▓▓▓▓░   ░▓▓▓▓▐▌▐▌▓▓▓░      ░▓▓▓▐▌ █▓▓▓▓▓█  ▄▄▄▄▄░▒▓▒░▓▓▓▓▓▒
 ▓▓▓▓▓▒   ▄█▓▓▓ ▓▒ ▓▓▓▓▓▒░           ▓▓▓▓▓▒   ░▓ █▓   ░▓ ▓▒     ░▓ ▓▓▓▓░▄░▓▓▓▓ ▓▒▒▓ ▓▓▓▀▄  ▄▀▓▓▓ ▓▒▐▌█████▐▌░████▀▄   ▄█▓▓ ▓▒
▐▌████████████▄▀▒░▐▌████░▒          ▐▌████░▒  ▒▄▄▄▓   ▒▄▀▒░     ░▒▀▄█████████▄▀▒░░▒▀▄██████████▄▀▒░█▄▄▄▄▄▄▄█░▒▀▄█████████▄▀▒░
█▄▄▄▄▄▄▄▄▄▄▄▄▀▓░░ █▄▄▄▄▄▄░          █▄▄▄▄▄█░  ▓▓▒▒░   ▓▓░░       ░░▓▀▄▄▄▄▄▄▄▀▓░░  ░░▓▀▄▄▄▄▄▄▄▄▀▓░░ ▓▓▓▓▓▓▒▒░ ░░▓▀▄▄▄▄▄▄▄▀▓░░ 
▀▓▓▓▓▓▓▓▓▓▓▓▓▌▒░  ▓▓▓▓▓▒░           ▓▓▓▓▓▒░   ▐▒░░    ▓▒░         ░▒▐▓▓▓▓▓▓▓▌▒░    ░▒▐▓▓▓▓▓▓▓▓▌▒░   ▀▓▓▓▒▒░   ░▒▐▓▓▓▓▓▓▓▌▒░  
EOF
        echo ""
        echo "                                      BPM Version $bpm_version https://github.com/zackX86/BPM "
        
        continue

    
    #quit

    elif [ $appname = "q" ]; then
    exit

    
    #help
    elif [ $appname = "h" ]; then
        echo "<q> quit | <version> shows version number | <cl> clear screen | <checkrepo> look at the available packages | <delete> remove all of the installed BPM packages"
        continue
    elif [ $appname = "help" ]; then
        echo "<q> quit | <version> shows version number | <id> install dependencies | <cl> clear screen | <checkrepo> look at the available packages"
        continue
    
    
    #clear using built in clear commmand 
    elif [ $appname = "cl" ]; then
        clear
        continue
    elif [ $appname = "clear" ]; then
        clear
        continue

    
    #checkrepository
    elif [ $appname = "checkrepo" ]; then
        echo "Availables packages are : $availables_pkg : everything is stored at https://github.com/zackX86/BPM-FILES"
        echo ""
        echo "To install an app just type the name of the package"

    
    
    
    #delete all of the BPM installed apps
    elif [ $appname = "delete" ]; then
        echo "Removing all installed BPM packages in 3 seconds CTRL+C to abort"
        sleep 1
        echo "3"
        sleep 1
        echo "2"
        sleep 1
        echo "1"
        rm -rf ~/.bpm_apps
        echo "All of the BPM installed packages have been succesfully deleted"
    
    continue
    
    
    fi



done



#v0.4 Dev started : 2026-11-22 12:20 ended : 2026-11-22 17:35
#V0.4.1 Dev started 2026-11-22 15:00 ended : 2026-11-25 18:00
#v0.5 Dev started : 2026-11-29 16:00 ended : 2026-11-29 17:22
#V0.6 Dev started : tdb              ended : tdb