{
  pkgs ? import <nixpkgs> { },
}:
pkgs.mkShell {
  buildInputs = [
    pkgs.python3
    pkgs.python3Packages.dbus-python
    pkgs.python3Packages.cryptography
    pkgs.python3Packages.pyopenssl
    pkgs.networkmanager
    pkgs.curl
  ];

  shellHook = ''
    url="https://cat.eduroam.org/user/API.php?action=downloadInstaller&lang=en&profile=8102&device=linux&generatedfor=user&openroaming=0"
    target_dir="$PWD"

    echo "Downloading eduroam installer to $target_dir"
    cd "$target_dir"

    wget --content-disposition --trust-server-names --user-agent="Mozilla/5.0" "$url"

    file=$(ls -t "$target_dir"/eduroam-linux-*.py 2>/dev/null | head -n 1)

    if [ -z "$file" ]; then
      echo "Download failed — installer not found."
      exit 1
    fi

    echo "Running installer: $file"
    python3 "$file"

    if [ $? -eq 0 ]; then
      echo "Installer completed successfully. Cleaning up..."
      rm "$file"
      exit 0
    else
      echo "Installer failed."
      exit 1
    fi
  '';
}
