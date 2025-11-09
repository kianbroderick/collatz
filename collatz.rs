fn main() {
    println!("make_chain={:?}", make_chain(67));
}

fn make_chain(mut n: u32) -> Vec<u32> {
    let mut out = Vec::new();
    out.push(n);
    while n != 1 {
        if n % 2 == 0 {
            n = n / 2;
        } else {
            n = 3 * n + 1;
        }
        out.push(n);
    }
    return out;
}
