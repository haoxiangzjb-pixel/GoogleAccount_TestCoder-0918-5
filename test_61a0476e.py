def reverse_string(s):
    """Reverse a given string."""
    return s[::-1]


def test_reverse_string():
    """Test the reverse_string function."""
    assert reverse_string("hello") == "olleh"
    assert reverse_string("") == ""
    assert reverse_string("a") == "a"
    assert reverse_string("12345") == "54321"
    assert reverse_string("!@#") == "#@!"
