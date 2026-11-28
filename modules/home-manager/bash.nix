{
  programs.bash = {
    enable = true;
    initExtra = ''
      PS1='[\u@\h \W]\$ '
    '';
  };
}
