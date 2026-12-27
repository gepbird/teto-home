{
  capnproto,
  fetchgit,
  meli,
  nettle,
  rustPlatform,
  nix-update-script,
}:
meli.overrideAttrs (old: rec {
  pname = old.pname + "-tetos";
  # Track development commits with: nix-update -F meli-teto --version=branch
  version = "0-unstable-2026-12-27";
  src = fetchgit {
    url = "https://git.meli-email.org/meli/meli.git";
    rev = "04c9ce5e33ad41876e622990799b26255c85dea4";
    hash = "sha256-knHrlHPL49hcOwBFIhN6EpUayOtcGB4x5bmjB2hk99g=";
  };

  nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
    capnproto
    rustPlatform.bindgenHook
  ];
  buildInputs = (old.buildInputs or [ ]) ++ [ nettle ];

  # meli's cargoDeps was created from the nixpkgs source before overrideAttrs,
  # so changing cargoHash alone does not recreate the vendor derivation.
  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit src;
    hash = "sha256-TyXTLqJQeOBZ5KMhqx075fm7E83jynDvnxbAgqYbpj0=";
  };

  passthru.updateScript = [
    "nix-update"
    "-F"
    "--version=branch=master"
  ];

})
