///|
/// Package name in `namespace:name` format (e.g., "wasi:http")
#derive(Eq)
pub struct PackageName {
  ns : String
  name : String
}

///|
pub fn PackageName::parse(input : String) -> PackageName? {
  match input.find(":") {
    Some(idx) =>
      Some(PackageName::{
        ns: input.exact_view(end=idx).to_owned(),
        name: input.exact_view(start=idx + 1).to_owned(),
      })
    None => None
  }
}

///|
pub fn PackageName::to_string(self : PackageName) -> String {
  "\{self.ns}:\{self.name}"
}

///|
/// Content-addressable hash in `algorithm:hex` format
#derive(Eq)
pub struct AnyHash {
  algorithm : String
  hex : String
}

///|
pub fn AnyHash::parse(digest : String) -> AnyHash? {
  match digest.find(":") {
    Some(idx) =>
      Some(AnyHash::{
        algorithm: digest.exact_view(end=idx).to_owned(),
        hex: digest.exact_view(start=idx + 1).to_owned(),
      })
    None => None
  }
}

///|
pub fn AnyHash::to_string(self : AnyHash) -> String {
  "\{self.algorithm}:\{self.hex}"
}

///|
/// OCI registry configuration
#derive(Eq)
pub struct OciConfig {
  registry : String
  namespace_prefix : String
}

///|
/// Warg protocol configuration
#derive(Eq)
pub struct WargConfig {
  url : String
}

///|
/// Registry backend protocol
#derive(Eq)
pub enum RegistryBackend {
  Oci(OciConfig)
  Warg(WargConfig)
}

///|
/// Registry discovery result
#derive(Eq)
pub struct RegistryConfig {
  preferred : RegistryBackend
  oci : OciConfig?
  warg : WargConfig?
}

///|
/// OCI content descriptor
#derive(Eq)
pub struct OciDescriptor {
  media_type : String
  size : Int64
  digest : String
}

///|
/// OCI image manifest
#derive(Eq)
pub struct OciManifest {
  schema_version : Int32
  media_type : String
  config : OciDescriptor
  layers : Array[OciDescriptor]
}

///|
/// Wasm component metadata
#derive(Eq)
pub struct WasmComponentInfo {
  exports : Array[String]
  imports : Array[String]
  target : String?
}

///|
/// Wasm config from OCI config blob
#derive(Eq)
pub struct WasmConfig {
  architecture : String
  os : String
  component : WasmComponentInfo?
}

///|
pub let manifest_media_type : String = "application/vnd.oci.image.manifest.v1+json"

///|
pub let wasm_media_type : String = "application/wasm"

///|
pub let wasm_config_media_type : String = "application/vnd.wasm.config.v0+json"
