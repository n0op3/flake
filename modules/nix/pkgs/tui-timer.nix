{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
}:

rustPlatform.buildRustPackage {
  pname = "tui-timer";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "nicbat";
    repo = "tui-timer";
    rev = "main";
    hash = "sha256-LrmihbiZiWb+AeQ5wQvpYe0ynONhMBXDOcQ3u0sBlxU=";
  };

  cargoHash = "sha256-rKwe/7vHcoE8EANLt7QnuOfxr5olj7X9tr8AtXdjBsc=";

  nativeBuildInputs = [ pkg-config ];
}
