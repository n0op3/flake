{ inputs, system, ... }: {
  hjem.specialArgs = {
    inherit inputs system;
  };
}
