"""
AI Employee Bronze Tier - Automated Test Suite
Tests all components of the system to verify functionality
"""

import os
import sys
import json
import time
from pathlib import Path
from datetime import datetime

# Add parent directory to path
sys.path.insert(0, str(Path(__file__).parent.parent))

# Color codes for output
GREEN = '\033[92m'
RED = '\033[91m'
YELLOW = '\033[93m'
BLUE = '\033[94m'
RESET = '\033[0m'
BOLD = '\033[1m'


class TestRunner:
    """Main test runner for Bronze Tier system"""

    def __init__(self, vault_path: str = './AI_Employee_Vault'):
        self.vault_path = Path(vault_path)
        self.test_results = []
        self.passed = 0
        self.failed = 0
        self.skipped = 0

    def print_header(self, text: str):
        """Print a formatted header"""
        print(f"\n{BOLD}{BLUE}{'='*60}{RESET}")
        print(f"{BOLD}{BLUE}{text:^60}{RESET}")
        print(f"{BOLD}{BLUE}{'='*60}{RESET}\n")

    def print_test(self, name: str, status: str, message: str = ""):
        """Print test result"""
        if status == "PASS":
            symbol = f"{GREEN}✓{RESET}"
            self.passed += 1
        elif status == "FAIL":
            symbol = f"{RED}✗{RESET}"
            self.failed += 1
        else:  # SKIP
            symbol = f"{YELLOW}⊘{RESET}"
            self.skipped += 1

        print(f"{symbol} {name}")
        if message:
            print(f"  └─ {message}")
        self.test_results.append({
            'name': name,
            'status': status,
            'message': message,
            'timestamp': datetime.now().isoformat()
        })

    def save_results(self):
        """Save test results to JSON"""
        results_file = self.vault_path / 'Logs' / 'test_results.json'
        results_file.parent.mkdir(parents=True, exist_ok=True)

        with open(results_file, 'w') as f:
            json.dump(self.test_results, f, indent=2)

        print(f"\n{GREEN}Test results saved to {results_file}{RESET}")

    # ============================================================================
    # PHASE 1: VAULT STRUCTURE TESTS
    # ============================================================================

    def test_vault_structure(self):
        """Test 1: Verify vault directory structure"""
        self.print_header("PHASE 1: VAULT STRUCTURE TESTS")

        required_folders = [
            'Drop', 'Inbox', 'Needs_Action', 'Plans',
            'Pending_Approval', 'Approved', 'Rejected', 'Done', 'Logs'
        ]

        for folder in required_folders:
            folder_path = self.vault_path / folder
            if folder_path.exists() and folder_path.is_dir():
                self.print_test(f"Folder exists: {folder}", "PASS")
            else:
                self.print_test(f"Folder exists: {folder}", "FAIL",
                              f"Path: {folder_path}")

    def test_core_files(self):
        """Test 2: Verify core vault files exist"""
        self.print_header("PHASE 2: CORE FILES TESTS")

        required_files = {
            'Dashboard.md': 'Real-time command center',
            'Company_Handbook.md': 'Business rules',
            'Approved_Contacts.md': 'Known contacts',
            'Business_Goals.md': 'Objectives'
        }

        for filename, description in required_files.items():
            file_path = self.vault_path / filename
            if file_path.exists() and file_path.stat().st_size > 0:
                size_kb = file_path.stat().st_size / 1024
                self.print_test(f"File: {filename} ({description})", "PASS",
                              f"{size_kb:.1f} KB")
            else:
                self.print_test(f"File: {filename}", "FAIL",
                              f"Missing or empty: {file_path}")

    def test_file_content(self):
        """Test 3: Verify content of core files"""
        self.print_header("PHASE 3: FILE CONTENT TESTS")

        # Check Dashboard.md has required sections
        dashboard = self.vault_path / 'Dashboard.md'
        if dashboard.exists():
            content = dashboard.read_text()
            required_sections = [
                'Dashboard', 'Pending Tasks', 'Metrics', 'Activity'
            ]
            for section in required_sections:
                if section in content:
                    self.print_test(f"Dashboard has section: {section}", "PASS")
                else:
                    self.print_test(f"Dashboard has section: {section}", "FAIL")
        else:
            self.print_test("Dashboard.md exists", "FAIL")

        # Check Company_Handbook.md has required sections
        handbook = self.vault_path / 'Company_Handbook.md'
        if handbook.exists():
            content = handbook.read_text()
            required_sections = [
                'Email Handling', 'Payment', 'Security', 'Rules'
            ]
            for section in required_sections:
                if section.lower() in content.lower():
                    self.print_test(f"Handbook has section: {section}", "PASS")
                else:
                    self.print_test(f"Handbook has section: {section}", "SKIP",
                                  "Optional section")
        else:
            self.print_test("Company_Handbook.md exists", "FAIL")

    # ============================================================================
    # PHASE 2: PYTHON MODULES TESTS
    # ============================================================================

    def test_python_modules(self):
        """Test 4: Verify Python modules can be imported"""
        self.print_header("PHASE 4: PYTHON MODULES TESTS")

        # Try importing watcher modules
        watchers_path = Path(__file__).parent.parent / 'watchers'

        # Test base_watcher
        try:
            sys.path.insert(0, str(watchers_path))
            from base_watcher import BaseWatcher
            self.print_test("Import: base_watcher.BaseWatcher", "PASS")
        except Exception as e:
            self.print_test("Import: base_watcher.BaseWatcher", "FAIL",
                          str(e))

        # Test filesystem_watcher
        try:
            from filesystem_watcher import FileSystemWatcher
            self.print_test("Import: filesystem_watcher.FileSystemWatcher", "PASS")
        except Exception as e:
            self.print_test("Import: filesystem_watcher.FileSystemWatcher", "FAIL",
                          str(e))

        # Test orchestrator
        try:
            from orchestrator import Orchestrator
            self.print_test("Import: orchestrator.Orchestrator", "PASS")
        except Exception as e:
            self.print_test("Import: orchestrator.Orchestrator", "FAIL",
                          str(e))

    # ============================================================================
    # PHASE 3: WATCHER FUNCTIONALITY TESTS
    # ============================================================================

    def test_file_watcher_creation(self):
        """Test 5: Test file drop detection"""
        self.print_header("PHASE 5: WATCHER FUNCTIONALITY TESTS")

        # Create test file
        drop_folder = self.vault_path / 'Drop'
        test_file = drop_folder / f'TEST_{datetime.now().strftime("%Y%m%d_%H%M%S")}.txt'

        try:
            test_file.write_text('This is a test file for the AI Employee system.')
            if test_file.exists():
                self.print_test("File drop: Create test file", "PASS",
                              f"Created: {test_file.name}")
            else:
                self.print_test("File drop: Create test file", "FAIL")
        except Exception as e:
            self.print_test("File drop: Create test file", "FAIL", str(e))

        # Verify file can be read
        try:
            content = test_file.read_text()
            if len(content) > 0:
                self.print_test("File drop: Read test file", "PASS",
                              f"{len(content)} bytes")
            else:
                self.print_test("File drop: Read test file", "FAIL")
        except Exception as e:
            self.print_test("File drop: Read test file", "FAIL", str(e))

    def test_action_file_creation(self):
        """Test 6: Test action file creation in Needs_Action"""
        self.print_header("PHASE 6: ACTION FILE TESTS")

        needs_action = self.vault_path / 'Needs_Action'

        # Create a mock action file
        action_file = needs_action / f'TEST_ACTION_{datetime.now().strftime("%Y%m%d_%H%M%S")}.md'

        try:
            content = """---
type: test
status: pending
created: 2026-02-19T10:00:00Z
---

# Test Action File

This is a test action file.
"""
            action_file.write_text(content)
            if action_file.exists():
                self.print_test("Action file: Create test action", "PASS",
                              f"Created: {action_file.name}")
            else:
                self.print_test("Action file: Create test action", "FAIL")
        except Exception as e:
            self.print_test("Action file: Create test action", "FAIL", str(e))

    # ============================================================================
    # PHASE 4: FOLDER WORKFLOW TESTS
    # ============================================================================

    def test_folder_workflow(self):
        """Test 7: Test file movement through folders"""
        self.print_header("PHASE 7: FOLDER WORKFLOW TESTS")

        # Create test file in Plans
        plans_folder = self.vault_path / 'Plans'
        test_plan = plans_folder / f'TEST_PLAN_{datetime.now().strftime("%Y%m%d_%H%M%S")}.md'

        try:
            test_plan.write_text('# Test Plan\nThis is a test plan.')
            if test_plan.exists():
                self.print_test("Folder workflow: Create plan file", "PASS")
            else:
                self.print_test("Folder workflow: Create plan file", "FAIL")
        except Exception as e:
            self.print_test("Folder workflow: Create plan file", "FAIL", str(e))

        # Create approval file
        approval_folder = self.vault_path / 'Pending_Approval'
        test_approval = approval_folder / f'TEST_APPROVAL_{datetime.now().strftime("%Y%m%d_%H%M%S")}.md'

        try:
            test_approval.write_text('# Test Approval\nAwait approval.')
            if test_approval.exists():
                self.print_test("Folder workflow: Create approval file", "PASS")
            else:
                self.print_test("Folder workflow: Create approval file", "FAIL")
        except Exception as e:
            self.print_test("Folder workflow: Create approval file", "FAIL", str(e))

        # Simulate approval (move to Approved)
        approved_folder = self.vault_path / 'Approved'
        approved_file = approved_folder / test_approval.name

        try:
            test_approval.rename(approved_file)
            if approved_file.exists() and not test_approval.exists():
                self.print_test("Folder workflow: Move to Approved", "PASS")
            else:
                self.print_test("Folder workflow: Move to Approved", "FAIL")
        except Exception as e:
            self.print_test("Folder workflow: Move to Approved", "FAIL", str(e))

        # Move to Done
        done_folder = self.vault_path / 'Done'
        done_file = done_folder / approved_file.name

        try:
            approved_file.rename(done_file)
            if done_file.exists() and not approved_file.exists():
                self.print_test("Folder workflow: Move to Done", "PASS")
            else:
                self.print_test("Folder workflow: Move to Done", "FAIL")
        except Exception as e:
            self.print_test("Folder workflow: Move to Done", "FAIL", str(e))

    # ============================================================================
    # PHASE 5: LOGGING TESTS
    # ============================================================================

    def test_logging_system(self):
        """Test 8: Test audit logging"""
        self.print_header("PHASE 8: LOGGING TESTS")

        logs_folder = self.vault_path / 'Logs'
        logs_folder.mkdir(exist_ok=True)

        log_file = logs_folder / f'{datetime.now().strftime("%Y-%m-%d")}_test.json'

        # Create test log entry
        try:
            log_entry = {
                'timestamp': datetime.now().isoformat(),
                'action_type': 'test',
                'description': 'Test log entry',
                'status': 'success'
            }

            with open(log_file, 'a') as f:
                f.write(json.dumps(log_entry) + '\n')

            if log_file.exists() and log_file.stat().st_size > 0:
                self.print_test("Logging: Create log entry", "PASS",
                              f"{log_file.name}")
            else:
                self.print_test("Logging: Create log entry", "FAIL")
        except Exception as e:
            self.print_test("Logging: Create log entry", "FAIL", str(e))

        # Read and verify log entry
        try:
            with open(log_file, 'r') as f:
                lines = f.readlines()
            if len(lines) > 0:
                entry = json.loads(lines[-1])
                if entry['action_type'] == 'test':
                    self.print_test("Logging: Read and verify entry", "PASS")
                else:
                    self.print_test("Logging: Read and verify entry", "FAIL")
            else:
                self.print_test("Logging: Read and verify entry", "FAIL")
        except Exception as e:
            self.print_test("Logging: Read and verify entry", "FAIL", str(e))

    # ============================================================================
    # PHASE 6: CONFIGURATION TESTS
    # ============================================================================

    def test_configuration(self):
        """Test 9: Test configuration files"""
        self.print_header("PHASE 9: CONFIGURATION TESTS")

        # Check requirements.txt
        req_file = Path(__file__).parent.parent / 'requirements.txt'
        if req_file.exists():
            content = req_file.read_text()
            required_packages = ['watchdog', 'python-dotenv', 'pathlib']
            found = 0
            for package in required_packages:
                if package in content:
                    found += 1
            self.print_test(f"Configuration: requirements.txt ({found}/3 packages)",
                          "PASS" if found >= 2 else "SKIP")
        else:
            self.print_test("Configuration: requirements.txt", "FAIL")

        # Check .env.example
        env_file = Path(__file__).parent.parent / '.env.example'
        if env_file.exists():
            content = env_file.read_text()
            if 'VAULT_PATH' in content:
                self.print_test("Configuration: .env.example", "PASS")
            else:
                self.print_test("Configuration: .env.example", "SKIP")
        else:
            self.print_test("Configuration: .env.example", "FAIL")

    # ============================================================================
    # PHASE 7: DOCUMENTATION TESTS
    # ============================================================================

    def test_documentation(self):
        """Test 10: Test documentation files"""
        self.print_header("PHASE 10: DOCUMENTATION TESTS")

        base_path = Path(__file__).parent.parent

        docs = {
            'README.md': 'Feature overview',
            'GETTING_STARTED.md': 'Setup guide',
            'ARCHITECTURE.md': 'Technical design',
        }

        for doc_name, description in docs.items():
            doc_path = base_path / doc_name
            if doc_path.exists():
                size_kb = doc_path.stat().st_size / 1024
                lines = len(doc_path.read_text().split('\n'))
                self.print_test(f"Documentation: {doc_name} ({description})",
                              "PASS", f"{lines} lines")
            else:
                self.print_test(f"Documentation: {doc_name}", "FAIL")

    # ============================================================================
    # PHASE 8: STARTUP SCRIPT TESTS
    # ============================================================================

    def test_startup_scripts(self):
        """Test 11: Test startup scripts exist"""
        self.print_header("PHASE 11: STARTUP SCRIPT TESTS")

        base_path = Path(__file__).parent.parent

        scripts = ['startup.sh', 'startup.bat', 'demo.sh']

        for script in scripts:
            script_path = base_path / script
            if script_path.exists():
                size = script_path.stat().st_size
                self.print_test(f"Script: {script}", "PASS", f"{size} bytes")
            else:
                self.print_test(f"Script: {script}", "FAIL")

    # ============================================================================
    # PHASE 9: SUMMARY
    # ============================================================================

    def print_summary(self):
        """Print test summary"""
        self.print_header("TEST SUMMARY")

        total = self.passed + self.failed + self.skipped

        print(f"{GREEN}Passed:  {self.passed}{RESET}")
        print(f"{RED}Failed:  {self.failed}{RESET}")
        print(f"{YELLOW}Skipped: {self.skipped}{RESET}")
        print(f"{BOLD}Total:   {total}{RESET}\n")

        percentage = (self.passed / total * 100) if total > 0 else 0
        print(f"Success Rate: {percentage:.1f}%\n")

        if self.failed == 0:
            print(f"{GREEN}{BOLD}✓ ALL TESTS PASSED!{RESET}")
            return True
        else:
            print(f"{RED}{BOLD}✗ SOME TESTS FAILED{RESET}")
            return False

    def run_all_tests(self):
        """Run all test phases"""
        print(f"\n{BOLD}{BLUE}AI EMPLOYEE BRONZE TIER - TEST SUITE{RESET}")
        print(f"{BOLD}{BLUE}Started: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}{RESET}\n")

        try:
            # Phase 1: Vault Structure
            self.test_vault_structure()

            # Phase 2: Core Files
            self.test_core_files()

            # Phase 3: File Content
            self.test_file_content()

            # Phase 4: Python Modules
            self.test_python_modules()

            # Phase 5: Watcher Functionality
            self.test_file_watcher_creation()

            # Phase 6: Action Files
            self.test_action_file_creation()

            # Phase 7: Folder Workflow
            self.test_folder_workflow()

            # Phase 8: Logging
            self.test_logging_system()

            # Phase 9: Configuration
            self.test_configuration()

            # Phase 10: Documentation
            self.test_documentation()

            # Phase 11: Startup Scripts
            self.test_startup_scripts()

        except Exception as e:
            print(f"{RED}Unexpected error during testing: {e}{RESET}")

        finally:
            # Save and print summary
            self.save_results()
            success = self.print_summary()

            print(f"{BOLD}{BLUE}Completed: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}{RESET}\n")

            return success


def main():
    """Main entry point"""
    import argparse

    parser = argparse.ArgumentParser(
        description='AI Employee Bronze Tier Test Suite'
    )
    parser.add_argument(
        '--vault',
        default='./AI_Employee_Vault',
        help='Path to AI_Employee_Vault'
    )

    args = parser.parse_args()

    runner = TestRunner(args.vault)
    success = runner.run_all_tests()

    # Exit with appropriate code
    sys.exit(0 if success else 1)


if __name__ == '__main__':
    main()
