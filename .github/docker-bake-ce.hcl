variable "ARCH" {}
variable "IMAGE" {}
variable "WM_BUILD_VERSION" {}
variable "SBOM" { default = "false" }

target "docker-metadata-action" {}

target "ce" {
  inherits  = ["docker-metadata-action"]
  context   = "."
  platforms = ["linux/${ARCH}"]
  args = {
    features         = "ce"
    WM_BUILD_VERSION = WM_BUILD_VERSION
  }
  output = ["type=image,name=${IMAGE},push-by-digest=true,name-canonical=true,push=true"]
  attest = SBOM == "true" ? ["type=sbom"] : []
}
