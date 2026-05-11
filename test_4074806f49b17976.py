"""Test module for string reversal function."""


def reverse_string(s: str) -> str:
    """Reverse a given string."""
    return s[::-1]


def test_reverse_string():
    """Test the reverse_string function with various inputs."""
    # Test normal string
    assert reverse_string("hello") == "olleh"
    
    # Test empty string
    assert reverse_string("") == ""
    
    # Test single character
    assert reverse_string("a") == "a"
    
    # Test numeric string
    assert reverse_string("12345") == "54321"
    
    # Test string with special characters
    assert reverse_string("!@#") == "#@!"
    
    # Test palindrome
    assert reverse_string("racecar") == "racecar"
