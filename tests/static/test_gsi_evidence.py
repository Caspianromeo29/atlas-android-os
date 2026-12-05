import copy
import json
from pathlib import Path
import unittest
from jsonschema import Draft202012Validator

ROOT = Path(__file__).resolve().parents[2]
schema = json.loads((ROOT / "hwdb/gsi-report.schema.json").read_text())
fixture = json.loads((ROOT / "hwdb/examples/synthetic-not-tested.json").read_text())

class EvidenceTests(unittest.TestCase):
    def setUp(self):
        self.validator = Draft202012Validator(schema)

    def test_schema_and_fixture(self):
        Draft202012Validator.check_schema(schema)
        self.validator.validate(fixture)
        self.assertTrue(fixture["synthetic"])

    def test_missing_hash(self):
        data = copy.deepcopy(fixture)
        del data["image"]["sha256"]
        self.assertFalse(self.validator.is_valid(data))

    def test_false_boot_claim(self):
        data = copy.deepcopy(fixture)
        data["observed"]["result"] = "booted"
        self.assertFalse(self.validator.is_valid(data))

    def test_unknown_result(self):
        data = copy.deepcopy(fixture)
        data["observed"]["result"] = "compatible"
        self.assertFalse(self.validator.is_valid(data))

if __name__ == "__main__":
    unittest.main()
