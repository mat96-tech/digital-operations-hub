from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[1]


class TestDigitalOperationsHubAssets(unittest.TestCase):
    def read(self, relative_path: str) -> str:
        path = ROOT / relative_path
        self.assertTrue(path.exists(), f"Missing required file: {relative_path}")
        return path.read_text(encoding="utf-8")

    def test_core_project_documents_exist(self):
        for path in (
            "README.md",
            "docs/architecture.md",
            "docs/sop-lead-to-delivery.md",
            "docs/hubspot-integration.md",
            "docs/testing-checklist.md",
            "database/schema.sql",
            "database/seed.sql",
            "database/queries.sql",
            "powerbi/README.md",
            "powerbi/measures.dax",
            "automation/flow-spec.md",
            "portfolio/case-study-es.md",
            "portfolio/case-study-en.md",
        ):
            self.read(path)

    def test_schema_contains_expected_entities_and_relationships(self):
        schema = self.read("database/schema.sql")
        for token in (
            "core.Company",
            "core.Contact",
            "sales.Deal",
            "ops.Project",
            "ops.Document",
            "ops.Task",
            "ops.ActivityLog",
            "FK_Contact_Company",
            "FK_Deal_Company",
            "FK_Project_Company",
            "FK_Document_Project",
            "FK_Task_Project",
        ):
            self.assertIn(token, schema)
        self.assertNotIn("GOO", schema, "SQL batch separator typo detected")

    def test_seed_contains_hubspot_and_local_synthetic_fixtures(self):
        seed = self.read("database/seed.sql")
        for external_id in (
            "62907192644",
            "62907009161",
            "271089893907",
            "271089873987",
            "69990308440",
            "69990120347",
        ):
            self.assertIn(external_id, seed)
        self.assertIn("DealKey = 5", seed)
        self.assertIn("N'LOCAL_SEED'", seed)
        self.assertIn("NextStepAt", seed)

    def test_demo_has_open_deal_without_next_step_for_alert_test(self):
        seed = self.read("database/seed.sql")
        marker = "N'Automatización administrativa – fase 2 – Litoral'"
        self.assertIn(marker, seed)
        self.assertIn("N'qualifiedtobuy', NULL, NULL", seed)

    def test_power_bi_avoids_aggregating_mixed_currencies(self):
        dax = self.read("powerbi/measures.dax")
        self.assertIn("HASONEVALUE ( Deal[CurrencyCode] )", dax)
        self.assertIn("On-Time Completion %", dax)

    def test_secrets_and_local_artifacts_are_ignored(self):
        ignore = self.read(".gitignore")
        for token in (".env", "secrets/", "*.pbix", "data/private/"):
            self.assertIn(token, ignore)

    def test_project_is_explicitly_labeled_synthetic(self):
        readme = self.read("README.md")
        self.assertIn("ficticios", readme.lower())
        self.assertIn("independiente", readme.lower())


    def test_database_guide_matches_setup(self):
        guide = self.read("database/README.md")
        self.assertIn("puede volver a ejecutarse", guide)
        self.assertIn("UTC", guide)

    def test_ci_workflow_is_versioned(self):
        workflow = self.read(".github/workflows/project-validation.yml")
        self.assertIn("python -m unittest discover -s tests -v", workflow)
        self.assertIn("pull_request", workflow)

    def test_readme_indexes_implementation_modules(self):
        readme = self.read("README.md")
        for folder in ("automation/", "database/", "docs/", "powerbi/", "metrics/"):
            self.assertIn(folder, readme)


    def test_portfolio_drafts_disclose_unmeasured_outcomes(self):
        spanish = self.read("portfolio/case-study-es.md")
        english = self.read("portfolio/case-study-en.md")
        self.assertIn("No se han medido", spanish)
        self.assertIn("No real operational improvements", english)


if __name__ == "__main__":
    unittest.main()
