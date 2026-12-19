//! Stub: the real library is only needed for the Groth16 format, unused here, and requires protoc.
pub fn calc_witness(_: &str, _: &[u8]) -> Result<Vec<u8>, Box<dyn std::error::Error>> {
    Err("Groth16 is disabled in this replication".into())
}
