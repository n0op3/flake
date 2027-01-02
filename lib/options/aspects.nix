{ lib, ... }:
let
  class = lib.mkOption {
    type = lib.types.lazyAttrsOf (lib.types.lazyAttrsOf lib.types.deferredModule);
    default = { };
  };
in
{
  options.aspects = {
    nixos = class;
    finix = class;
    generic = class;
    overlays = lib.mkOption {
      type = lib.types.listOf lib.types.raw;
      default = [ ];
    };
  };
}
