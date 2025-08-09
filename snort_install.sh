
update() {

        if ! sudo apt-get update; then
                echo "Update Failed"
                exit 1
        fi

        if ! sudo apt-get upgrade -y; then
                echo "Upgrade Failed"
                exit 1
        fi

        if ! sudo apt-get dist-upgrade -y; then
                echo "Dist Upgrade Failed"
                exit 1
        fi

        echo "Updates and Upgrades Completed"

}

install_dependencies() {

        if ! sudo apt install build-essential libpcap-dev libpcre3-dev libnet1-dev zlib1g-dev luajit hwloc libdnet-dev libdumbnet-dev bison flex liblzma-dev openssl libssl-dev pkg-config libhwloc-dev cmake cpputest libsqlite3-dev uuid-dev libcmocka-dev libnetfilter-queue-dev libmnl-dev autotools-dev libluajit-5.1-dev libunwind-dev libfl-dev -y; then
                echo "Dependencies Failed"
                exit 1
        fi

        echo "Dependencies Installed"

        # Make Directory for files
        mkdir ~/snort_src

        # Download and install the latest Snort DAQ

        # check that git exists

        git_path=$(which git)

        echo $git_path

        if [[ -x "$git_path" ]]; then
                git clone https://github.com/snort3/libdaq.git
                echo "Clone Complete"
        else
                echo "Path does not exist"
        fi


}
