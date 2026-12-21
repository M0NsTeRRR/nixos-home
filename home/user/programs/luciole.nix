{ ... }:
{
  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "list";
        show_hidden = true;
      };
    };
  };
}
