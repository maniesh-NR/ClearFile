// SPDX-License-Identifier: GPL-3.0-only
//! WP-03 parity reference checks. Ordinary tests compare only; explicit
//! regeneration: CLEARFILE_REGENERATE_WP03=1 cargo test --test gen_fixtures -- --nocapture (from core/).

use std::fs;
use clearfile_core::envelope::{ReturnFileCodec, TaxReturnData};
use clearfile_core::{TaxReturnInput, FilingStatus, W2Entry, DeductionMethod};

fn fixture_path(name: &str) -> std::path::PathBuf {
    let manifest_dir = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    let repo_root = manifest_dir.parent().expect("core crate must be inside repository root");
    repo_root.join("fixtures").join("wp03").join(name)
}

fn verify_or_regenerate(name: &str, bytes: &[u8]) {
    let path = fixture_path(name);
    if std::env::var("CLEARFILE_REGENERATE_WP03").as_deref() == Ok("1") {
        fs::write(&path, bytes).expect("explicit WP-03 fixture generation");
    } else {
        let expected = fs::read(&path).expect("committed WP-03 reference");
        assert_eq!(bytes, expected.as_slice(), "reference mismatch: {name}");
    }
}

#[test]
fn gen_wp03_txf_fixture() {
    let input = TaxReturnInput {
        tax_year: 2025,
        filing_status: FilingStatus::Single,
        taxpayer_65_or_older: false,
        spouse_65_or_older: false,
        taxpayer_blind: false,
        spouse_blind: false,
        w2s: vec![
            W2Entry { employer: "Acme Corp".to_owned(), wages: 52500.5, withholding: 6200.0 },
            W2Entry { employer: "Beta School District".to_owned(), wages: 38200.0, withholding: 3410.5 },
            W2Entry { employer: "  ".to_owned(), wages: 1000.0, withholding: 0.0 },
        ],
        interest_income: 120.25,
        ordinary_dividends: 0.0,
        qualified_dividends: 0.0,
        long_term_capital_gains: 0.0,
        other_income: 0.0,
        student_loan_interest: 900.0,
        deduction_method: DeductionMethod::Auto,
        state_local_income_or_sales_tax: 0.0,
        real_estate_tax: 0.0,
        mortgage_interest: 0.0,
        charitable_cash: 0.0,
        charitable_non_cash: 0.0,
        estimated_payments: 0.0,
        dependents: vec![],
    };

    let out = clearfile_core::txf::export_txf(&input, 3, 16, 2026).expect("valid export input");
    verify_or_regenerate("expected-txf.txt", out.as_bytes());
}

#[test]
fn gen_wp03_container_fixture() {
    let input = TaxReturnInput {
        tax_year: 2025,
        filing_status: FilingStatus::Single,
        taxpayer_65_or_older: false,
        spouse_65_or_older: false,
        taxpayer_blind: false,
        spouse_blind: false,
        w2s: vec![
            W2Entry { employer: "Acme Corp".to_owned(), wages: 52500.5, withholding: 6200.0 },
            W2Entry { employer: "Beta School District".to_owned(), wages: 38200.0, withholding: 3410.5 },
            W2Entry { employer: "  ".to_owned(), wages: 1000.0, withholding: 0.0 },
        ],
        interest_income: 120.25,
        ordinary_dividends: 0.0,
        qualified_dividends: 0.0,
        long_term_capital_gains: 0.0,
        other_income: 0.0,
        student_loan_interest: 900.0,
        deduction_method: DeductionMethod::Auto,
        state_local_income_or_sales_tax: 0.0,
        real_estate_tax: 0.0,
        mortgage_interest: 0.0,
        charitable_cash: 0.0,
        charitable_non_cash: 0.0,
        estimated_payments: 0.0,
        dependents: vec![],
    };

    let filing = TaxReturnData {
        id: "test-fixture".to_owned(),
        display_name: "Fixture return".to_owned(),
        created: "2026-03-16T00:00:00Z".to_owned(),
        modified: "2026-03-16T00:00:00Z".to_owned(),
        input,
    };

    let envelope = ReturnFileCodec::encode(&filing, "2026-03-16T00:00:00Z").unwrap();
    let container = clearfile_core::tax_inspect::export_tax_container(&envelope).unwrap();
    verify_or_regenerate("expected-container.tax", &container);
}