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
  version = "0-unstable-2026-12-04";
  src = fetchgit {
    url = "https://git.meli-email.org/meli/meli.git";
    rev = "0054c817de8f7e8c2787df3cd0b52fe56b92df14";
    hash = "sha256-wmVT9IE6bCUMP1PHzaYvh3Bjgbhv9p2F/E1kKZloFdo=";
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
    hash = "sha256-+G839h3hOWr8bASEXk3RPHKQoXOqMfDpzrBjR4UzYPw=";
  };

  passthru.updateScript = [
    "nix-update"
    "-F"
    "--version=branch=master"
  ];

})
