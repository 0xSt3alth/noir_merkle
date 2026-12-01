use std::hash::pedersen_hash;

pub fn merkle_tree_verify<let N: u32>(
    root: Field,
    leaf_index: Field,
    siblings: [Field; N],
    commitment: Field,
) {
    let bits: [bool; N] = leaf_index.to_le_bits();
    let mut current = commitment;

    for i in 0..N {
        let sibling = siblings[i];
        let (left, right) = if bits[i] {
            (sibling, current)
        } else {
            (current, sibling)
        };
        current = pedersen_hash([left, right]);
    }

    assert(current == root);
}