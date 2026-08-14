{ config, lib, ... }:
{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."seven" = {
    isNormalUser = true;
    extraGroups = [ "docker" "wheel" ]; # Enable ‘sudo’ for the user.
    openssh = {
      authorizedKeys.keyFiles = [
        ./ssh/authorized_keys
      ];
    };
  };
}
