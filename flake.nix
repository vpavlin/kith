{
  description = "kith engine + contact-book CORE module (identity via loam_core, ADR 0006).";
  inputs = {
    # port/0.3: builder 0.3.1; kith rides the loam_core facade on UPSTREAM delivery v0.3.0.
    logos-module-builder.url = "github:logos-co/logos-module-builder/0.3.1";
    loam_core.url = "github:vpavlin/loam-basecamp/1c4e4c35572faafb18b8ff41d89a2bad22d6dc45?dir=core";
  };
  outputs = inputs@{ logos-module-builder, ... }:
    logos-module-builder.lib.mkLogosModule {
      src = ./.;
      configFile = ./metadata.json;
      flakeInputs = inputs;
    };
}
