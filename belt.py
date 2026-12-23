"""Open timing belt geometry at the pitch line, in millimetres."""
from math import asin, pi, sqrt


def length(span, small=28, large=72, pitch=3):
    if not 0 < small <= large or pitch <= 0:
        raise ValueError("Check tooth counts and pitch")
    r, R = [n * pitch / (2 * pi) for n in (small, large)]
    if span < R + r:
        raise ValueError("Pitch circles overlap")
    delta = R - r
    return 2 * sqrt(span**2 - delta**2) + pi * (R + r) + 2 * delta * asin(delta / span)


def solve(target=264, low=51, high=56):
    if not length(low) <= target <= length(high):
        raise ValueError("Target length outside slot travel")
    for _ in range(50):
        mid = (low + high) / 2
        if length(mid) < target:
            low = mid
        else:
            high = mid
    return (low + high) / 2


if __name__ == "__main__":
    c = solve()
    assert abs(length(c) - 264) < 1e-8
    for span in (51, c, 56):
        print(f"{span:.3f} mm span -> {length(span):.3f} mm pitch length")

