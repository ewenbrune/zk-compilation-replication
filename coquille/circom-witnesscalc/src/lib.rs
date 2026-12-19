//! Coquille : la vraie bibliothèque ne sert qu au format Groth16, inutilisé ici, et demande protoc.
pub fn calc_witness(_: &str, _: &[u8]) -> Result<Vec<u8>, Box<dyn std::error::Error>> {
    Err("Groth16 désactivé dans cette réplique".into())
}
