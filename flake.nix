{
  description = "bidama-shiryou, a blue distribution";

  inputs.blue.url = "github:pleme-io/blue";
  inputs.engenho = {
    url = "github:pleme-io/engenho";
    flake = false;
  };
  inputs.pangea-operator = {
    url = "github:pleme-io/pangea-operator";
    flake = false;
  };

  outputs =
    {
      blue,
      engenho,
      pangea-operator,
      ...
    }:
    let
      lib = blue.inputs.nixpkgs.lib;
      project = blue.lib.project { src = ./.; };
      danpenDiff =
        system:
        let
          pkgs = blue.inputs.nixpkgs.legacyPackages.${system};
          crate = "crates/danpen-diff";
        in
        pkgs.rustPlatform.buildRustPackage {
          pname = "shiryou-danpen-diff";
          version = "0.1.0";
          src = pkgs.lib.fileset.toSource {
            root = ./.;
            fileset = pkgs.lib.fileset.unions [
              ./crates/danpen-diff
              ./bidamas
            ];
          };
          cargoRoot = crate;
          buildAndTestSubdir = crate;
          cargoLock.lockFile = ./crates/danpen-diff/Cargo.lock;
          preCheck = ''
            export HOME=$TMPDIR
          '';
          checkFlags = [ "--test-threads=1" ];
          postInstall = ''
            mkdir -p $out
            echo "danpen agrees with apollo-compiler" > $out/agreement
          '';
        };

      gate =
        system: name: problems:
        blue.inputs.nixpkgs.legacyPackages.${system}.runCommand name { } (
          if problems == [ ] then
            "touch $out"
          else
            ''
              printf '%s\n' ${lib.escapeShellArgs problems} >&2
              exit 1
            ''
        );

      engenhoRev = engenho.shortRev or "the pinned engenho";
      operatorRev = pangea-operator.shortRev or "the pinned pangea-operator";

      kindsFresh =
        let
          generated = "${engenho}/engenho-types/blue/pangea-operator/kinds.b";
        in
        lib.optional (builtins.readFile generated != builtins.readFile ./bidamas/shiryou/happa/kinds/kinds.b)
          "bidamas/shiryou/happa/kinds/kinds.b is not engenho-kube-codegen's output at engenho ${engenhoRev}: copy engenho-types/blue/pangea-operator/kinds.b from that revision over it";

      crdParity =
        let
          vendored = "${engenho}/engenho-types/vendor/crds/pangea-operator";
          bundle = "pangea-operator/charts/pangea-operator/crds/crds.yaml";
          documentsOf =
            text: lib.filter (d: d != "") (lib.splitString "\n---\n" ("\n" + text + "---\n"));
          documents = documentsOf (builtins.readFile "${pangea-operator}/${bundle}");
          files = lib.filter (lib.hasSuffix ".yaml") (lib.attrNames (builtins.readDir vendored));
          stale = lib.filter (
            f:
            let
              own = documentsOf (builtins.readFile "${vendored}/${f}");
            in
            own == [ ] || !(lib.all (d: lib.elem d documents) own)
          ) files;
        in
        lib.optional (files == [ ]) "engenho ${engenhoRev} vendors no pangea-operator CRD"
        ++ map (
          f:
          "engenho ${engenhoRev} engenho-types/vendor/crds/pangea-operator/${f} is not a document of pangea-operator ${operatorRev} ${bundle} (its --generate-crds output): re-vendor it in engenho, regenerate kinds.b, then nix flake update engenho"
        ) stale;
    in
    project
    // {
      checks = builtins.mapAttrs (
        system: checks:
        checks
        // {
          danpen-diff = danpenDiff system;
          happa-kinds-fresh = gate system "happa-kinds-fresh" kindsFresh;
          happa-kinds-crd-parity = gate system "happa-kinds-crd-parity" crdParity;
        }
      ) project.checks;
    };
}
