"""
Tests for main module
"""

import unittest
from liandan_ai.main import main


class TestMain(unittest.TestCase):
    """Test cases for main module"""

    def test_main_exists(self):
        """Test that main function exists"""
        self.assertTrue(callable(main))


if __name__ == "__main__":
    unittest.main()

