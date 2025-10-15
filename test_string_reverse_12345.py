import pytest

def reverse_string(s):
    """Function to reverse a string."""
    return s[::-1]

def test_string_reversal():
    """Test function for string reversal."""
    # Test with regular string
    assert reverse_string("hello") == "olleh"
    
    # Test with empty string
    assert reverse_string("") == ""
    
    # Test with single character
    assert reverse_string("a") == "a"
    
    # Test with palindrome
    assert reverse_string("racecar") == "racecar"
    
    # Test with numbers and letters
    assert reverse_string("abc123") == "321cba"
    
    # Test with special characters
    assert reverse_string("!@#") == "#@!"

if __name__ == "__main__":
    pytest.main()