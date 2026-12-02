# Examples that must fail

The examples in this folder must be rejected by `epp.xsd`. Both checks, `prove t/runtests.t` and `.github/actions/xmllint/entrypoint.sh`, fail if one of them validates.

Each file has a comment `<!-- Expected error: ... -->` with text from the validator's message. Both checks fail if the file has no such comment or if the error message does not contain that text, so a file cannot fail for the wrong reason.

Each example is valid apart from one error, so it shows exactly one rule of the 5.0 extensions. Check the error with `xmllint --noout --schema epp.xsd <file>` when adding or changing an example, and copy the part of the message that names the rule into the comment.

## Rules of the 5.0 extensions

| Example | Why it must fail |
|---|---|
| `create_contact_two_organization_types.xml` | `individual`, `company`, `publicOrganization` and `association` are a choice, so only one may be given |
| `create_contact_legacy_userType.xml` | The 4.x `userType` element is gone, the type is the name of the element |
| `create_contact_bad_ean.xml` | `ean` must be 13 digits starting with `57` |
| `create_contact_bad_pnumber.xml` | `pNumber` must be 10 digits starting with `1` |
| `create_domain_empty_token.xml` | `orderConfirmationToken` may not be empty |
| `info_contact_incomplete_publicStatus.xml` | `dotdk-contact:publicStatus` must have all of `publicAddress`, `publicPhone` and `publicEmail` |
| `info_contact_update_address_bad_status.xml` | The `status` of `dotdk-contact:updateAddress` must be `pending`, `completed` or `expired` |
| `info_domain_response_duplicate_authinfo_op.xml` | `dotdk-domain:infData` allows only one `authInfo` for each `op` |
| `info_domain_response_domain_advisory_removed.xml` | `dotdk-domain:domainAdvisory` is gone, see `deletionDate` and `waitingListOffer` |
| `update_contact_verification_with_status.xml` | A client cannot set `status`, `responsible` or `expDate` in `contactVerification`, only the server does |
| `update_contact_with_individual.xml` | `individual` is not allowed in `dotdk-contact:update`, as the type of an individual cannot change |

## Differences from 4.x

These examples are made from a valid v4 example with one change, converted to v5 with `bin/convert-example.pl`. The v4 version validates, the v5 version does not, so they show what cannot be converted directly from 4.x. Each file starts with a comment with the reason.

| Example | Why it must fail | In 4.x |
|---|---|---|
| `create_contact_mobilephone_with_x.xml` | `dotdk-contact:mobilePhone` has no `x` attribute | `dkhm:mobilephone` is a `contact:e164Type` with `x` |
| `create_domain_without_token.xml` | `orderConfirmationToken` is required in `dotdk-domain:create` | `dkhm:orderconfirmationToken` is optional |
| `info_domain_response_three_authinfo.xml` | `dotdk-domain:infData` allows at most 2 `authInfo` | No limit |
| `info_domain_response_with_risk_assessment.xml` | `riskAssessment` is only allowed in `dotdk-domain:creData`, not in `infData` | `dkhm:risk_assessment` is allowed in any extension |
| `info_domain_response_with_tracking_no.xml` | `trackingNo` is only allowed in `dotdk-domain:creData`, not in `infData` | `dkhm:trackingNo` is allowed in any extension |
| `update_contact_with_management.xml` | `management` is only allowed in `dotdk-contact:create` and `infData`, not in `update` | `dkhm:management` is allowed in any extension |

Elements that were removed in 5.0 (`authInfoExDate`, `delDate`, `domain_confirmed`, `url`, `contact`, `domainAdvisory`, the domain `transfer` extension and the `withdraw` command) have no examples here, as they have no 5.0 name to convert to. `bin/convert-example.pl` stops with an error for them.
