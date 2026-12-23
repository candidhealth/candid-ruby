# Reference
## Auth Default
<details><summary><code>client.auth.default.<a href="/lib/candid/auth/default/client.rb">get_token</a>(request) -> Candid::Auth::Default::Types::AuthGetTokenResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

<Callout intent="info">
Candid Health SDKs automatically handle authentication workflows after configuring them with the `client_id` and
`client_secret`.
</Callout>

Candid Health utilizes the [OAuth 2.0 bearer token authentication scheme](https://developer.mozilla.org/en-US/docs/Web/HTTP/Authentication) in our auth flow. You obtain the bearer token for all
subsequent API requests via the `/auth/v2/token` endpoint defined below, which requires you to provide your `client_id` and `client_secret`. Your `client_id` and `client_secret` can be [generated](https://support.joincandidhealth.com/hc/en-us/articles/23065219476244--Generating-Candid-API-Keys) from the "Users & Credentials" tab by your org admin.

The `/auth/v2/token` endpoint accepts both `Content-Type: application/json` and `Content-Type: application/x-www-form-urlencoded`. The request body should contain the `client_id` and `client_secret` as follows:

```json
{
  "client_id": "YOUR_CLIENT_ID",
  "client_secret": "YOUR_CLIENT_SECRET"
}
```
or as URL-encoded form data:

```
client_id=YOUR_CLIENT_ID&client_secret=YOUR_CLIENT_SECRET
```

The bearer token is a signed [JWT](https://jwt.io/). The public key for the JWT can be found [here](https://candidhealth.auth0.com/pem) for any verification workflows.

The bearer token should be provided in the `Authorization` header for all subsequent API calls.

<Callout intent="warning">
The bearer token expires 5 hours after it has been created. After it has expired, the client will receive an "HTTP 401
Unauthorized" error, at which point the client should generate a new token. It is important that tokens be reused between
requests; if the client attempts to generate a token too often, it will be rate-limited and will receive an `HTTP 429 Too Many Requests` error.
</Callout>
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.auth.default.get_token(
  client_id: "YOUR_CLIENT_ID",
  client_secret: "YOUR_CLIENT_SECRET"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**client_id:** `String` — Your application's Client ID.
    
</dd>
</dl>

<dl>
<dd>

**client_secret:** `String` — Your application's Client Secret.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Auth::Default::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## BillingNotes V2
<details><summary><code>client.billing_notes.v_2.<a href="/lib/candid/billing_notes/v_2/client.rb">create</a>(request) -> Candid::BillingNotes::V2::Types::BillingNote</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.billing_notes.v_2.create(
  text: "text",
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::BillingNotes::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.billing_notes.v_2.<a href="/lib/candid/billing_notes/v_2/client.rb">delete</a>(billing_note_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.billing_notes.v_2.delete(billing_note_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**billing_note_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::BillingNotes::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.billing_notes.v_2.<a href="/lib/candid/billing_notes/v_2/client.rb">update</a>(billing_note_id, request) -> Candid::BillingNotes::V2::Types::BillingNote</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.billing_notes.v_2.update(
  billing_note_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  text: "text"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**billing_note_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**text:** `String` — Empty string not allowed.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::BillingNotes::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ChargeCaptureBundles V1
<details><summary><code>client.charge_capture_bundles.v_1.<a href="/lib/candid/charge_capture_bundles/v_1/client.rb">get</a>(charge_capture_claim_creation_id) -> Candid::ChargeCaptureBundles::V1::Types::ChargeCaptureClaimCreation</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture_bundles.v_1.get(charge_capture_claim_creation_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charge_capture_claim_creation_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeCaptureBundles::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_capture_bundles.v_1.<a href="/lib/candid/charge_capture_bundles/v_1/client.rb">get_summary</a>() -> Candid::ChargeCaptureBundles::V1::Types::ChargeCaptureClaimCreationSummary</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture_bundles.v_1.get_summary
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Candid::ChargeCaptureBundles::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_capture_bundles.v_1.<a href="/lib/candid/charge_capture_bundles/v_1/client.rb">resolve_charge_creation_error</a>(charge_capture_bundle_error_id, request) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture_bundles.v_1.resolve_charge_creation_error(charge_capture_bundle_error_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charge_capture_bundle_error_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolved_by:** `String` — A string, denoting who resolved the error for audit trail purposes.
    
</dd>
</dl>

<dl>
<dd>

**resolution_reason:** `String` — A string denoting why or how the error was dealt with for audit trail purposes.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeCaptureBundles::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_capture_bundles.v_1.<a href="/lib/candid/charge_capture_bundles/v_1/client.rb">get_all</a>() -> Candid::ChargeCaptureBundles::V1::Types::ChargeCaptureClaimCreationPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture_bundles.v_1.get_all
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::ChargeCaptureBundles::V1::Types::ChargeCaptureClaimCreationSortField` — Defaults to created_at
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to descending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` — The patient ID from the external EMR platform for the patient
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_status:** `Candid::ChargeCaptureBundles::V1::Types::ChargeCaptureClaimCreationStatus` — the status of the charge capture Claim Creation, refers to whether it was able to create a claim.
    
</dd>
</dl>

<dl>
<dd>

**charge_status:** `Candid::ChargeCapture::V1::Types::ChargeCaptureStatus` — the status of the charge captures
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id:** `String` 

A client-specified unique ID to associate with this encounter;
for example, your internal encounter ID or a Dr. Chrono encounter ID.
This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_min:** `String` 

Date formatted as YYYY-MM-DD; eg: 2019-08-24.
This date must be the local date in the timezone where the service occurred.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_max:** `String` 

Date formatted as YYYY-MM-DD; eg: 2019-08-24.
This date must be the local date in the timezone where the service occurred.
    
</dd>
</dl>

<dl>
<dd>

**claim_ids:** `String` — A list of claim IDs to filter by. This will return all charge capture claim_creations that have a resulting claim with one of the IDs in this list.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_ids:** `String` — A list of Claim Creation IDs to filter by.
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_npis:** `String` — A list of billing provider NPIs to filter by. This will return all charge capture claim_creations which include one or more charges with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**service_facility_name:** `String` — A string to filter by. This will return all charge capture claim_creations which include one or more charges with this service facility name.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_ids:** `String` — A list of primary payer IDs to filter by. This will return all charge capture claim_creations which include one or more charges with one of the primary payer IDs in this list.
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_npis:** `String` — A list of rendering provider NPIs to filter by. This will return all charge capture claim_creations which include one or more charges with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_names:** `String` — A list of rendering provider names to filter by. This will return all charge capture claim_creations which include one or more charges with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**supervising_provider_npis:** `String` — A list of supervising provider NPIs to filter by. This will return all charge capture claim_creations which include one or more charges with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**supervising_provider_names:** `String` — A list of supervising provider names to filter by. This will return all charge capture claim_creations which include one or more charges with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**claim_status:** `Candid::Claims::Types::ClaimStatus` — the status of the claim to filter by created from charge capture bundle.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category:** `String` — A list of claim creation categories to filter by. This will return all charge capture claim_creations which include one or more charges with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**tags:** `String` — A list of tags to filter by. This will return all charge captures with one of the tags.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_names:** `String` — A list of primary payer names to filter by. This will return all charge captures with one of the names.
    
</dd>
</dl>

<dl>
<dd>

**patient_names:** `String` — A list of patient names to filter by. This will return all charge captures with one of the names.
    
</dd>
</dl>

<dl>
<dd>

**has_charge_capture_updates:** `Internal::Types::Boolean` — If true, only return claim_creations that have charge captures that have been updated since the Claim Creation has had a status of BILLED. See the updates property on ChargeCapture for more details.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeCaptureBundles::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ChargeCapture V1
<details><summary><code>client.charge_capture.v_1.<a href="/lib/candid/charge_capture/v_1/client.rb">create</a>(request) -> Candid::ChargeCapture::V1::Types::ChargeCapture</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture.v_1.create(
  data: {},
  charge_external_id: "charge_external_id",
  patient_external_id: "patient_external_id",
  status: "planned"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**data:** `Candid::ChargeCapture::V1::Types::ChargeCaptureData` — Charge Capture data contains all the fields needed to create an encounter, but listed as optional. Candid will use this data when attempting to bundle multiple Charge Captures into a single encounter.
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id:** `String` — A client-specified unique ID to associate with this encounter; for example, your internal encounter ID or a Dr. Chrono encounter ID. This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**originating_system:** `String` — An optional string field denoting the originating system of the charge.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category:** `String` — An optional string field denoting the user defined category of the claim creation.
    
</dd>
</dl>

<dl>
<dd>

**ehr_source_url:** `String` — External URL reference that links to Charge Capture details within the external system (e.g. the EHR visit page). Send full URL format for the external link (e.g. https://emr_charge_capture_url.com/123).
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` — The patient ID from the external EMR platform for the patient
    
</dd>
</dl>

<dl>
<dd>

**status:** `Candid::ChargeCapture::V1::Types::ChargeCaptureStatus` — the status of the charge capture
    
</dd>
</dl>

<dl>
<dd>

**attachment_external_document_ids:** `Internal::Types::Array[String]` — Provide external attachment IDs which have been uploaded to Candid. They will be associated with the Encounter at Encounter creation time.
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaInstance]` 

Key-value pairs that adhere to metadata schemas.
Multiple metadata instances can be associated with a charge capture.
    
</dd>
</dl>

<dl>
<dd>

**hl_7_message_type:** `Candid::ChargeCapture::V1::Types::Hl7MessageType` — The HL7 message type that produced this write. Used to differentiate post-submission update behavior. Sent by HL7 producers (conduit); null for manual / script writes.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeCapture::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_capture.v_1.<a href="/lib/candid/charge_capture/v_1/client.rb">create_from_pre_encounter_patient</a>(request) -> Candid::ChargeCapture::V1::Types::ChargeCapture</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a Charge Capture from a pre-encounter patient and appointment. This endpoint is intended to be used by consumers who are managing
patients and appointments in the pre-encounter service and is currently under development. Consumers who are not taking advantage
of the pre-encounter service should use the standard create endpoint.

At encounter creation time, information from the provided patient and appointment objects will be populated
where applicable. In particular, the following fields are populated from the patient and appointment objects:
  - Patient
  - Referring Provider
  - Subscriber Primary
  - Subscriber Secondary
  - Referral Number
  - Responsible Party
  - Guarantor

Note that these fields should not be populated in the ChargeCaptureData property of this endpoint, as they will be overwritten at encounter creation time.

Utilizing this endpoint opts you into automatic updating of the encounter when the patient or appointment is updated, assuming the
encounter has not already been submitted or adjudicated.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture.v_1.create_from_pre_encounter_patient(
  data: {},
  charge_external_id: "charge_external_id",
  pre_encounter_patient_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  pre_encounter_appointment_ids: %w[d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32 d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32],
  status: "planned"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**data:** `Candid::ChargeCapture::V1::Types::ChargeCaptureData` — Charge Capture data contains all the fields needed to create an encounter, but listed as optional. Candid will use this data when attempting to bundle multiple Charge Captures into a single encounter.
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id:** `String` — A client-specified unique ID to associate with this encounter; for example, your internal encounter ID or a Dr. Chrono encounter ID. This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**pre_encounter_patient_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**pre_encounter_appointment_ids:** `Internal::Types::Array[String]` 
    
</dd>
</dl>

<dl>
<dd>

**originating_system:** `String` — An optional string field denoting the originating system of the charge.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category:** `String` — An optional string field denoting the user defined category of the claim creation.
    
</dd>
</dl>

<dl>
<dd>

**ehr_source_url:** `String` — External URL reference that links to Charge Capture details within the external system (e.g. the EHR visit page). Send full URL format for the external link (e.g. https://emr_charge_capture_url.com/123).
    
</dd>
</dl>

<dl>
<dd>

**status:** `Candid::ChargeCapture::V1::Types::ChargeCaptureStatus` — the status of the charge capture
    
</dd>
</dl>

<dl>
<dd>

**attachment_external_document_ids:** `Internal::Types::Array[String]` — Provide external attachment IDs which have been uploaded to Candid. They will be associated with the Encounter at Encounter creation time.
    
</dd>
</dl>

<dl>
<dd>

**hl_7_message_type:** `Candid::ChargeCapture::V1::Types::Hl7MessageType` — The HL7 message type that produced this write. Used to differentiate post-submission update behavior. Sent by HL7 producers (conduit); null for manual / script writes.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeCapture::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_capture.v_1.<a href="/lib/candid/charge_capture/v_1/client.rb">update_post_billed_changes</a>(request) -> Internal::Types::Array[Candid::ChargeCapture::V1::Types::ChargeCapturePostBilledChange]</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture.v_1.update_post_billed_changes(
  charge_capture_change_ids: %w[d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32 d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32],
  resolved: true
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charge_capture_change_ids:** `Internal::Types::Array[String]` 

A list of UUIDs corresponding to ChargeCapturePostBilledChanges.
All of the charges sent will be marked as resolved
    
</dd>
</dl>

<dl>
<dd>

**resolved:** `Internal::Types::Boolean` 

Whether the change has been resolved. If true, the change will be marked as resolved.
If false, the change will be marked as unresolved.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeCapture::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_capture.v_1.<a href="/lib/candid/charge_capture/v_1/client.rb">update</a>(charge_capture_id, request) -> Candid::ChargeCapture::V1::Types::ChargeCapture</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture.v_1.update(charge_capture_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charge_capture_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**data:** `Candid::ChargeCapture::V1::Types::ChargeCaptureData` 
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id:** `String` 

A client-specified unique ID to associate with this encounter;
for example, your internal encounter ID or a Dr. Chrono encounter ID.
This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**ehr_source_url:** `String` 

External URL reference that links to Charge Capture details within the external system (e.g. the EHR visit page).
Send full URL format for the external link (e.g. https://emr_charge_capture_url.com/123).
    
</dd>
</dl>

<dl>
<dd>

**originating_system:** `String` — An optional string field denoting the originating system of the charge.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category:** `String` — An optional string field denoting the user defined category of the claim creation.
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` — The patient ID from the external EMR platform for the patient
    
</dd>
</dl>

<dl>
<dd>

**status:** `Candid::ChargeCapture::V1::Types::ChargeCaptureStatus` — the status of the charge capture
    
</dd>
</dl>

<dl>
<dd>

**attachment_external_document_ids:** `Internal::Types::Array[String]` — Provide external attachment IDs which have been uploaded to Candid. They will be associated with the Encounter at Encounter creation time.
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaInstance]` 

Key-value pairs that adhere to metadata schemas.
Multiple metadata instances can be associated with a charge capture.
    
</dd>
</dl>

<dl>
<dd>

**hl_7_message_type:** `Candid::ChargeCapture::V1::Types::Hl7MessageType` — The HL7 message type that produced this write. Used to differentiate post-submission update behavior. Sent by HL7 producers (conduit); null for manual / script writes.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeCapture::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_capture.v_1.<a href="/lib/candid/charge_capture/v_1/client.rb">get</a>(charge_capture_id) -> Candid::ChargeCapture::V1::Types::ChargeCapture</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture.v_1.get(charge_capture_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charge_capture_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeCapture::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_capture.v_1.<a href="/lib/candid/charge_capture/v_1/client.rb">get_all</a>() -> Candid::ChargeCapture::V1::Types::ChargeCapturePage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture.v_1.get_all
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::ChargeCapture::V1::Types::ChargeCaptureSortField` — Defaults to created_at
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to descending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` — The patient ID from the external EMR platform for the patient
    
</dd>
</dl>

<dl>
<dd>

**status:** `Candid::ChargeCapture::V1::Types::ChargeCaptureStatus` — the status of the charge captures
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id:** `String` 

A client-specified unique ID to associate with this encounter;
for example, your internal encounter ID or a Dr. Chrono encounter ID.
This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_min:** `String` 

Date formatted as YYYY-MM-DD; eg: 2019-08-24.
This date must be the local date in the timezone where the service occurred.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_max:** `String` 

Date formatted as YYYY-MM-DD; eg: 2019-08-24.
This date must be the local date in the timezone where the service occurred.
    
</dd>
</dl>

<dl>
<dd>

**claim_ids:** `String` — A list of claim IDs to filter by. This will return all charge captures that have a resulting claim with one of the IDs in this list.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_ids:** `String` — A list of Claim Creation IDs to filter by.
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_npis:** `String` — A list of billing provider NPIs to filter by. This will return all charge captures with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**service_facility_name:** `String` — A string to filter by. This will return all charge captures with this service facility name.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_ids:** `String` — A list of primary payer IDs to filter by. This will return all charge captures with one of the primary payer IDs in this list.
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_npis:** `String` — A list of rendering provider NPIs to filter by. This will return all charge captures with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_names:** `String` — A list of rendering provider names to filter by. This will return all charge captures with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**supervising_provider_npis:** `String` — A list of supervising provider NPIs to filter by. This will return all charge captures with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**supervising_provider_names:** `String` — A list of supervising provider names to filter by. This will return all charge captures with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category:** `String` — A list of claim creation categories to filter by. This will return all charge capture claim_creations which include one or more charges with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**tags:** `String` — A list of tags to filter by. This will return all charge captures with one of the tags.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_names:** `String` — A list of primary payer names to filter by. This will return all charge captures with one of the names.
    
</dd>
</dl>

<dl>
<dd>

**patient_names:** `String` — A list of patient names to filter by. This will return all charge captures with one of the names.
    
</dd>
</dl>

<dl>
<dd>

**exclude_charges_linked_to_claims:** `Internal::Types::Boolean` — Whether to exclude charge captures which are part of a claim creation.
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id_ranked_sort:** `String` — The patient ID from the external EMR platform for the patient
    
</dd>
</dl>

<dl>
<dd>

**status_ranked_sort:** `Candid::ChargeCapture::V1::Types::ChargeCaptureStatus` — The charge capture status to show first
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id_ranked_sort:** `String` 

A client-specified unique ID to associate with this encounter;
for example, your internal encounter ID or a Dr. Chrono encounter ID.
This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_min_ranked_sort:** `String` 

Date formatted as YYYY-MM-DD; eg: 2019-08-24.
This date must be the local date in the timezone where the service occurred.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_max_ranked_sort:** `String` 

Date formatted as YYYY-MM-DD; eg: 2019-08-24.
This date must be the local date in the timezone where the service occurred.
    
</dd>
</dl>

<dl>
<dd>

**search_term:** `String` 

Filter by any of the following fields: charge_id, claim_id, patient external_id,
patient date of birth, patient first name, patient last name,
or charge external id.
    
</dd>
</dl>

<dl>
<dd>

**billable_status:** `Candid::Encounters::V4::Types::BillableStatusType` — Defines if the Encounter is to be billed by Candid to the responsible_party. Examples for when this should be set to NOT_BILLABLE include if the Encounter has not occurred yet or if there is no intention of ever billing the responsible_party.
    
</dd>
</dl>

<dl>
<dd>

**responsible_party:** `Candid::Encounters::V4::Types::ResponsiblePartyType` — Defines the party to be billed with the initial balance owed on the claim. Use SELF_PAY if you intend to bill self pay/cash pay.
    
</dd>
</dl>

<dl>
<dd>

**claim_ids_ranked_sort:** `String` — A list of claim IDs to show first. This will return all charge captures that have a resulting claim with one of the IDs in this list.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_ids_ranked_sort:** `String` — A list of Claim Creation IDs to show first.
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_npis_ranked_sort:** `String` — A list of billing provider NPIs to show first. This will return all charge captures with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**service_facility_name_ranked_sort:** `String` — A string to show first. This will return all charge captures with this service facility name.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_ids_ranked_sort:** `String` — A list of primary payer IDs to show first. This will return all charge captures with one of the primary payer IDs in this list.
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_npis_ranked_sort:** `String` — A list of rendering provider NPIs to show first. This will return all charge captures with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_names_ranked_sort:** `String` — A list of rendering provider names to show first. This will return all charge captures with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**supervising_provider_npis_ranked_sort:** `String` — A list of supervising provider NPIs to show first. This will return all charge captures with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**supervising_provider_names_ranked_sort:** `String` — A list of supervising provider names to show first. This will return all charge captures with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**claim_status:** `Candid::Claims::Types::ClaimStatus` — the status of the claim to filter by created from charge capture bundle.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category_ranked_sort:** `String` — A list of claim creation categories to sort by. This will return all charge capture claim_creations which include one or more charges with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**tags_ranked_sort:** `String` — A list of tags. This will return all charge captures with one of the tags.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_names_ranked_sort:** `String` — A list of primary payer names to sort by. This will return all charge captures with one of the names.
    
</dd>
</dl>

<dl>
<dd>

**patient_names_ranked_sort:** `String` — A list of patient names to sort by. This will return all charge captures with one of the names.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeCapture::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_capture.v_1.<a href="/lib/candid/charge_capture/v_1/client.rb">find_by_metadata</a>(request) -> Candid::ChargeCapture::V1::Types::ChargeCapturePage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_capture.v_1.find_by_metadata(metadata: [{
  schema_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  content: {}
}, {
  schema_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  content: {}
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**metadata:** `Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaInstance]` 

Filter by metadata schema instances. This will return all charge captures
that match any of the provided schema instances.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeCapture::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ChargeEntry V1
<details><summary><code>client.charge_entry.v_1.<a href="/lib/candid/charge_entry/v_1/client.rb">create</a>(request) -> Candid::ChargeEntry::V1::Types::ChargeEntry</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_entry.v_1.create(
  data: {},
  charge_external_id: "charge_external_id",
  patient_external_id: "patient_external_id",
  status: "planned"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**data:** `Candid::ChargeEntry::V1::Types::ChargeEntryData` — Charge Entry data contains all the fields needed to create a professional or institutional encounter, but listed as optional. Candid will use this data when attempting to bundle multiple Charge Entries into a single encounter.
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id:** `String` 

A client-specified unique ID to associate with this Charge Entry.
This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` — The patient ID from the external EMR platform for the patient.
    
</dd>
</dl>

<dl>
<dd>

**submission_expectation:** `Candid::Encounters::V4::Types::EncounterSubmissionExpectation` — Determines whether the resulting claim is professional or institutional. Defaults to professional if not provided.
    
</dd>
</dl>

<dl>
<dd>

**status:** `Candid::ChargeEntry::V1::Types::ChargeEntryStatus` — The status of the Charge Entry.
    
</dd>
</dl>

<dl>
<dd>

**originating_system:** `String` — An optional string field denoting the originating system of the charge.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category:** `String` — An optional string field denoting the user defined category of the claim creation.
    
</dd>
</dl>

<dl>
<dd>

**ehr_source_url:** `String` — External URL reference that links to Charge Entry details within the external system (e.g. the EHR visit page). Send full URL format for the external link (e.g. https://emr_url.com/123).
    
</dd>
</dl>

<dl>
<dd>

**attachment_external_document_ids:** `Internal::Types::Array[String]` — Provide external attachment IDs which have been uploaded to Candid. They will be associated with the encounter at encounter creation time.
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaInstance]` 

Key-value pairs that adhere to metadata schemas, describing the Charge Entry itself.
Multiple metadata instances can be associated with a Charge Entry.
These are not applied to the resulting encounter; use data.schema_instances for encounter metadata.
    
</dd>
</dl>

<dl>
<dd>

**hl_7_message_type:** `Candid::ChargeEntry::V1::Types::Hl7MessageType` — The HL7 message type that produced this write. Used to differentiate post-submission update behavior. Sent by HL7 producers; null for manual / script writes.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeEntry::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_entry.v_1.<a href="/lib/candid/charge_entry/v_1/client.rb">create_from_pre_encounter_patient</a>(request) -> Candid::ChargeEntry::V1::Types::ChargeEntry</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a Charge Entry from a pre-encounter patient and appointment. This endpoint is intended to be used by consumers who are managing
patients and appointments in the pre-encounter service. Consumers who are not taking advantage
of the pre-encounter service should use the standard create endpoint.

At encounter creation time, information from the provided patient and appointment objects will be populated
where applicable. In particular, the following fields are populated from the patient and appointment objects:
  - Patient
  - Referring Provider
  - Subscriber Primary
  - Subscriber Secondary
  - Referral Number
  - Responsible Party
  - Guarantor

Note that these fields should not be populated in the ChargeEntryData property of this endpoint, as they will be overwritten at encounter creation time.

Utilizing this endpoint opts you into automatic updating of the encounter when the patient or appointment is updated, assuming the
encounter has not already been submitted or adjudicated.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_entry.v_1.create_from_pre_encounter_patient(
  data: {},
  charge_external_id: "charge_external_id",
  pre_encounter_patient_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  pre_encounter_appointment_ids: %w[d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32 d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32],
  status: "planned"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**data:** `Candid::ChargeEntry::V1::Types::ChargeEntryData` — Charge Entry data contains all the fields needed to create a professional or institutional encounter, but listed as optional. Candid will use this data when attempting to bundle multiple Charge Entries into a single encounter.
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id:** `String` 

A client-specified unique ID to associate with this Charge Entry.
This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**pre_encounter_patient_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**pre_encounter_appointment_ids:** `Internal::Types::Array[String]` 
    
</dd>
</dl>

<dl>
<dd>

**submission_expectation:** `Candid::Encounters::V4::Types::EncounterSubmissionExpectation` — Determines whether the resulting claim is professional or institutional. Defaults to professional if not provided.
    
</dd>
</dl>

<dl>
<dd>

**status:** `Candid::ChargeEntry::V1::Types::ChargeEntryStatus` — The status of the Charge Entry.
    
</dd>
</dl>

<dl>
<dd>

**originating_system:** `String` — An optional string field denoting the originating system of the charge.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category:** `String` — An optional string field denoting the user defined category of the claim creation.
    
</dd>
</dl>

<dl>
<dd>

**ehr_source_url:** `String` — External URL reference that links to Charge Entry details within the external system (e.g. the EHR visit page). Send full URL format for the external link (e.g. https://emr_url.com/123).
    
</dd>
</dl>

<dl>
<dd>

**attachment_external_document_ids:** `Internal::Types::Array[String]` — Provide external attachment IDs which have been uploaded to Candid. They will be associated with the encounter at encounter creation time.
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaInstance]` 

Key-value pairs that adhere to metadata schemas, describing the Charge Entry itself.
Multiple metadata instances can be associated with a Charge Entry.
These are not applied to the resulting encounter; use data.schema_instances for encounter metadata.
    
</dd>
</dl>

<dl>
<dd>

**hl_7_message_type:** `Candid::ChargeEntry::V1::Types::Hl7MessageType` — The HL7 message type that produced this write. Used to differentiate post-submission update behavior. Sent by HL7 producers; null for manual / script writes.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeEntry::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_entry.v_1.<a href="/lib/candid/charge_entry/v_1/client.rb">update</a>(charge_entry_id, request) -> Candid::ChargeEntry::V1::Types::ChargeEntry</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a Charge Entry. The status of a Charge Entry cannot be changed through this endpoint; use set_status instead.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_entry.v_1.update(charge_entry_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charge_entry_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**data:** `Candid::ChargeEntry::V1::Types::ChargeEntryData` — Charge Entry data contains all the fields needed to create a professional or institutional encounter, but listed as optional. Candid will use this data when attempting to bundle multiple Charge Entries into a single encounter.
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id:** `String` 

A client-specified unique ID to associate with this Charge Entry.
This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` — The patient ID from the external EMR platform for the patient.
    
</dd>
</dl>

<dl>
<dd>

**submission_expectation:** `Candid::Encounters::V4::Types::EncounterSubmissionExpectation` — Determines whether the resulting claim is professional or institutional.
    
</dd>
</dl>

<dl>
<dd>

**originating_system:** `String` — An optional string field denoting the originating system of the charge.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category:** `String` — An optional string field denoting the user defined category of the claim creation.
    
</dd>
</dl>

<dl>
<dd>

**ehr_source_url:** `String` — External URL reference that links to Charge Entry details within the external system (e.g. the EHR visit page). Send full URL format for the external link (e.g. https://emr_url.com/123).
    
</dd>
</dl>

<dl>
<dd>

**attachment_external_document_ids:** `Internal::Types::Array[String]` — Provide external attachment IDs which have been uploaded to Candid. They will be associated with the encounter at encounter creation time.
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaInstance]` 

Key-value pairs that adhere to metadata schemas, describing the Charge Entry itself.
Multiple metadata instances can be associated with a Charge Entry.
These are not applied to the resulting encounter; use data.schema_instances for encounter metadata.
    
</dd>
</dl>

<dl>
<dd>

**hl_7_message_type:** `Candid::ChargeEntry::V1::Types::Hl7MessageType` — The HL7 message type that produced this write. Used to differentiate post-submission update behavior. Sent by HL7 producers; null for manual / script writes.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeEntry::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_entry.v_1.<a href="/lib/candid/charge_entry/v_1/client.rb">set_status</a>(charge_entry_id, request) -> Candid::ChargeEntry::V1::Types::ChargeEntry</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Set the status of a Charge Entry. Only Charge Entries in the billable status are eligible to become claims.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_entry.v_1.set_status(
  charge_entry_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  status: "planned"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charge_entry_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**status:** `Candid::ChargeEntry::V1::Types::ChargeEntryStatus` — The status to set on the Charge Entry.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeEntry::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_entry.v_1.<a href="/lib/candid/charge_entry/v_1/client.rb">get</a>(charge_entry_id) -> Candid::ChargeEntry::V1::Types::ChargeEntry</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_entry.v_1.get(charge_entry_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charge_entry_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeEntry::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_entry.v_1.<a href="/lib/candid/charge_entry/v_1/client.rb">get_all</a>() -> Candid::ChargeEntry::V1::Types::ChargeEntryPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_entry.v_1.get_all
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::ChargeEntry::V1::Types::ChargeEntrySortField` — Defaults to created_at.
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to descending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` — The patient ID from the external EMR platform for the patient.
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id:** `String` 

A client-specified unique ID to associate with this Charge Entry.
This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**status:** `Candid::ChargeEntry::V1::Types::ChargeEntryStatus` — The status of the Charge Entries.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_min:** `String` 

Date formatted as YYYY-MM-DD; eg: 2019-08-24.
This date must be the local date in the timezone where the service occurred.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_max:** `String` 

Date formatted as YYYY-MM-DD; eg: 2019-08-24.
This date must be the local date in the timezone where the service occurred.
    
</dd>
</dl>

<dl>
<dd>

**exclude_charges_linked_to_claims:** `Internal::Types::Boolean` — Whether to exclude Charge Entries which are part of a claim creation.
    
</dd>
</dl>

<dl>
<dd>

**claim_ids:** `String` — A list of claim IDs to filter by. This will return all Charge Entries that have a resulting claim with one of the IDs in this list.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_ids:** `String` — A list of Claim Creation IDs to filter by.
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_npis:** `String` — A list of billing provider NPIs to filter by. This will return all Charge Entries with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**service_facility_name:** `String` — A string to filter by. This will return all Charge Entries with this service facility name.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_ids:** `String` — A list of primary payer IDs to filter by. This will return all Charge Entries with one of the primary payer IDs in this list.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_names:** `String` — A list of primary payer names to filter by. This will return all Charge Entries with one of the names.
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_npis:** `String` — A list of rendering provider NPIs to filter by. This will return all Charge Entries with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_names:** `String` — A list of rendering provider names to filter by. This will return all Charge Entries with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**supervising_provider_npis:** `String` — A list of supervising provider NPIs to filter by. This will return all Charge Entries with one of the NPIs in this list.
    
</dd>
</dl>

<dl>
<dd>

**supervising_provider_names:** `String` — A list of supervising provider names to filter by. This will return all Charge Entries with one of the names in this list.
    
</dd>
</dl>

<dl>
<dd>

**claim_status:** `Candid::Claims::Types::ClaimStatus` — The status of the claim to filter by created from charge capture bundle.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category:** `String` — A list of claim creation categories to filter by. This will return all Charge Entries which are in a claim creation with one of the categories in this list.
    
</dd>
</dl>

<dl>
<dd>

**tags:** `String` — A list of tags to filter by. This will return all Charge Entries with one of the tags.
    
</dd>
</dl>

<dl>
<dd>

**patient_names:** `String` — A list of patient names to filter by. This will return all Charge Entries with one of the names.
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id_ranked_sort:** `String` — The patient ID from the external EMR platform for the patient to show first.
    
</dd>
</dl>

<dl>
<dd>

**status_ranked_sort:** `Candid::ChargeEntry::V1::Types::ChargeEntryStatus` — The Charge Entry status to show first.
    
</dd>
</dl>

<dl>
<dd>

**charge_external_id_ranked_sort:** `String` 

A client-specified unique ID to show first.
This field should not contain PHI.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_min_ranked_sort:** `String` 

Date formatted as YYYY-MM-DD; eg: 2019-08-24.
This date must be the local date in the timezone where the service occurred.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_max_ranked_sort:** `String` 

Date formatted as YYYY-MM-DD; eg: 2019-08-24.
This date must be the local date in the timezone where the service occurred.
    
</dd>
</dl>

<dl>
<dd>

**claim_ids_ranked_sort:** `String` — A list of claim IDs to show first. This will show all Charge Entries that have a resulting claim with one of the IDs in this list first.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_ids_ranked_sort:** `String` — A list of Claim Creation IDs to show first.
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_npis_ranked_sort:** `String` — A list of billing provider NPIs to show first. This will show all Charge Entries with one of the NPIs in this list first.
    
</dd>
</dl>

<dl>
<dd>

**service_facility_name_ranked_sort:** `String` — A string to show first. This will show all Charge Entries with this service facility name first.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_ids_ranked_sort:** `String` — A list of primary payer IDs to show first. This will show all Charge Entries with one of the primary payer IDs in this list first.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_names_ranked_sort:** `String` — A list of primary payer names to show first. This will show all Charge Entries with one of the names first.
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_npis_ranked_sort:** `String` — A list of rendering provider NPIs to show first. This will show all Charge Entries with one of the NPIs in this list first.
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_names_ranked_sort:** `String` — A list of rendering provider names to show first. This will show all Charge Entries with one of the names in this list first.
    
</dd>
</dl>

<dl>
<dd>

**supervising_provider_npis_ranked_sort:** `String` — A list of supervising provider NPIs to show first. This will show all Charge Entries with one of the NPIs in this list first.
    
</dd>
</dl>

<dl>
<dd>

**supervising_provider_names_ranked_sort:** `String` — A list of supervising provider names to show first. This will show all Charge Entries with one of the names in this list first.
    
</dd>
</dl>

<dl>
<dd>

**claim_creation_category_ranked_sort:** `String` — A list of claim creation categories to show first.
    
</dd>
</dl>

<dl>
<dd>

**tags_ranked_sort:** `String` — A list of tags to show first. This will show all Charge Entries with one of the tags first.
    
</dd>
</dl>

<dl>
<dd>

**patient_names_ranked_sort:** `String` — A list of patient names to show first. This will show all Charge Entries with one of the names first.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeEntry::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.charge_entry.v_1.<a href="/lib/candid/charge_entry/v_1/client.rb">find_by_metadata</a>(request) -> Candid::ChargeEntry::V1::Types::ChargeEntryPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.charge_entry.v_1.find_by_metadata(metadata: [{
  schema_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  content: {}
}, {
  schema_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  content: {}
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**metadata:** `Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaInstance]` 

Filter by metadata schema instances. This will return all Charge Entries whose top-level
metadata matches any of the provided schema instances. Encounter metadata in data.schema_instances
is not searched.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ChargeEntry::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Contracts V2
<details><summary><code>client.contracts.v_2.<a href="/lib/candid/contracts/v_2/client.rb">get</a>(contract_id) -> Candid::Contracts::V2::Types::ContractWithProviders</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

This API provides access to Professional Contracts. For Professional and Institutional Contracts use Contracts V3.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_2.get(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**organization_id:** `String` — Organization context for cross-org access. If not provided, defaults to the requesting user's organization.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_2.<a href="/lib/candid/contracts/v_2/client.rb">get_multi</a>() -> Candid::Contracts::V2::Types::ContractsPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

This API provides access to Professional Contracts. For Professional and Institutional Contracts use Contracts V3.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_2.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Max number of contracts returned. Defaults to 1000. Max is 1000.
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_ids:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_names:** `String` — Filter to contracts that include any of the included payer names.
    
</dd>
</dl>

<dl>
<dd>

**states:** `Candid::Commons::Types::State` 
    
</dd>
</dl>

<dl>
<dd>

**contract_status:** `Candid::Contracts::V2::Types::ContractStatus` — The status of the contract. Defaults to `pending`
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::Contracts::V2::Types::ContractSortField` — Potentially sort by a contract related attribute.  Defaults to created_at
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Direction of sort, defaulting to desc
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_2.<a href="/lib/candid/contracts/v_2/client.rb">create</a>(request) -> Candid::Contracts::V2::Types::ContractWithProviders</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new contract within the user's current organization
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_2.create(
  effective_date: "effective_date",
  commercial_insurance_types: {},
  medicare_insurance_types: {},
  medicaid_insurance_types: {},
  contracting_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  rendering_provider_ids: Set.new(["d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"]),
  payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contracting_provider_id:** `String` — The UUID of the provider under agreement to the contract
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_ids:** `Internal::Types::Array[String]` 

A rendering provider isn't contracted directly with the payer but can render
services under the contract held by the contracting provider.
Max items is 4000.
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` — The UUID of the insurance company under agreement to the contract
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_2.<a href="/lib/candid/contracts/v_2/client.rb">delete</a>(contract_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_2.delete(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_2.<a href="/lib/candid/contracts/v_2/client.rb">update</a>(contract_id, request) -> Candid::Contracts::V2::Types::ContractWithProviders</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_2.update(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_ids:** `Internal::Types::Array[String]` 

A rendering provider isn't contracted directly with the payer but can render
services under the contract held by the contracting provider.
Max items is 4000.
    
</dd>
</dl>

<dl>
<dd>

**effective_date:** `String` — The starting day upon which the contract is effective
    
</dd>
</dl>

<dl>
<dd>

**expiration_date:** `Candid::Contracts::V2::Types::DateUpdate` — An optional end day upon which the contract expires
    
</dd>
</dl>

<dl>
<dd>

**regions:** `Candid::Contracts::V2::Types::RegionsUpdate` 

If present, the contract's rendering providers will be patched to this exact
value, overriding what was set before.
    
</dd>
</dl>

<dl>
<dd>

**contract_status:** `Candid::Contracts::V2::Types::ContractStatus` 
    
</dd>
</dl>

<dl>
<dd>

**authorized_signatory:** `Candid::Contracts::V2::Types::AuthorizedSignatoryUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**commercial_insurance_types:** `Candid::Contracts::V2::Types::InsuranceTypes` 
    
</dd>
</dl>

<dl>
<dd>

**medicare_insurance_types:** `Candid::Contracts::V2::Types::InsuranceTypes` 
    
</dd>
</dl>

<dl>
<dd>

**medicaid_insurance_types:** `Candid::Contracts::V2::Types::InsuranceTypes` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Contracts V3
<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">get</a>(contract_id) -> Candid::Contracts::V3::Types::ContractWithProvidersUnion</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.get(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">get_multi</a>() -> Candid::Contracts::V3::Types::ContractsPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Max number of contracts returned. Defaults to 1000. Max is 1000.
    
</dd>
</dl>

<dl>
<dd>

**type:** `Candid::Contracts::V3::Types::ContractType` — The type of contract
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_ids:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_names:** `String` — Filter to contracts that include any of the included payer names.
    
</dd>
</dl>

<dl>
<dd>

**states:** `Candid::Commons::Types::State` 
    
</dd>
</dl>

<dl>
<dd>

**contract_status:** `Candid::Contracts::V2::Types::ContractStatus` — The status of the contract. Defaults to `pending`
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::Contracts::V2::Types::ContractSortField` — Potentially sort by a contract related attribute.  Defaults to created_at
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Direction of sort, defaulting to desc
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">create</a>(request) -> Candid::Contracts::V3::Types::ContractWithProvidersUnion</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new contract within the user's current organization
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.create
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::Contracts::V3::Types::ContractCreateUnion` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">delete</a>(contract_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.delete(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">update</a>(contract_id, request) -> Candid::Contracts::V3::Types::ContractWithProvidersUnion</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.update(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::Contracts::V3::Types::ContractUpdateUnion` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">get_contract_providers</a>(contract_id) -> Candid::Contracts::V3::Types::ContractProvidersPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.get_contract_providers(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Max number of providers returned per page. Defaults to 100. Max is 1000.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">get_contract_provider_credentialing_spans</a>(contract_id) -> Candid::Contracts::V3::Types::ContractProviderCredentialingPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns rendering providers linked to a contract with their credentialing spans, scoped to the contract's contracting provider and payer. Providers with no matching spans are included with an empty list.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.get_contract_provider_credentialing_spans(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Max number of providers returned per page. Defaults to 100. Max is 1000.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">add_contract_providers</a>(contract_id, request) -> Candid::Contracts::V3::Types::AddContractProvidersResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Appends a list of rendering provider IDs to the contract. Provider IDs already on the contract are silently ignored.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.add_contract_providers(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  rendering_provider_ids: Set.new(["d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"])
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_ids:** `Internal::Types::Array[String]` — Provider IDs to add to the contract. Max 100,000 per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">remove_contract_providers</a>(contract_id, request) -> Candid::Contracts::V3::Types::ContractProviderCount</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Removes the specified rendering provider IDs from the contract. Returns a 404 if any of the provided IDs are not currently in the contract.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.remove_contract_providers(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  rendering_provider_ids: Set.new(["d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"])
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_ids:** `Internal::Types::Array[String]` — Provider IDs to remove from the contract. Max 100,000 per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">create_contract_service_facility</a>(contract_id, request) -> Candid::Contracts::V3::Types::ContractServiceFacility</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.create_contract_service_facility(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  service_facility_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  provider_ids: Set.new(["d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"])
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_3.<a href="/lib/candid/contracts/v_3/client.rb">update_contract_service_facility</a>(contract_id, contract_service_facility_id, request) -> Candid::Contracts::V3::Types::ContractServiceFacility</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_3.update_contract_service_facility(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  contract_service_facility_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contract_service_facility_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**service_facility_id:** `String` — The UUID of the service facility
    
</dd>
</dl>

<dl>
<dd>

**provider_ids:** `Internal::Types::Array[String]` — The providers who are authorized under the contract
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Contracts V4
<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">get</a>(contract_id) -> Candid::Contracts::V4::Types::ContractWithProvidersUnion</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.get(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">get_multi</a>() -> Candid::Contracts::V4::Types::ContractsPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Max number of contracts returned. Defaults to 1000. Max is 1000.
    
</dd>
</dl>

<dl>
<dd>

**type:** `Candid::Contracts::V4::Types::ContractType` — The type of contract
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_ids:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_names:** `String` — Filter to contracts that include any of the included payer names.
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` — Filter to contracts where the EDI payer UUID or payer group ID matches the provided value.
    
</dd>
</dl>

<dl>
<dd>

**payer_group_id:** `String` — Filter to contracts for the provided payer group.
    
</dd>
</dl>

<dl>
<dd>

**states:** `Candid::Commons::Types::State` 
    
</dd>
</dl>

<dl>
<dd>

**contract_status:** `Candid::Contracts::V2::Types::ContractStatus` — The status of the contract. Defaults to `pending`
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::Contracts::V2::Types::ContractSortField` — Potentially sort by a contract related attribute.  Defaults to created_at
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Direction of sort, defaulting to desc
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">create</a>(request) -> Candid::Contracts::V4::Types::ContractWithProvidersUnion</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new contract within the user's current organization
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.create
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::Contracts::V4::Types::ContractCreateUnion` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">delete</a>(contract_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.delete(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">update</a>(contract_id, request) -> Candid::Contracts::V4::Types::ContractWithProvidersUnion</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.update(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::Contracts::V4::Types::ContractUpdateUnion` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">get_contract_providers</a>(contract_id) -> Candid::Contracts::V4::Types::ContractProvidersPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.get_contract_providers(contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**search_term:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Max number of providers returned per page. Defaults to 100. Max is 1000.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">add_contract_providers</a>(contract_id, request) -> Candid::Contracts::V4::Types::AddContractProvidersResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Appends a list of rendering provider IDs to the contract. Provider IDs already on the contract are silently ignored.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.add_contract_providers(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  rendering_provider_ids: Set.new(["d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"])
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_ids:** `Internal::Types::Array[String]` — Provider IDs to add to the contract. Max 100,000 per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">remove_contract_providers</a>(contract_id, request) -> Candid::Contracts::V4::Types::ContractProviderCount</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Removes the specified rendering provider IDs from the contract. Returns a 404 if any of the provided IDs are not currently in the contract.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.remove_contract_providers(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  rendering_provider_ids: Set.new(["d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"])
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**rendering_provider_ids:** `Internal::Types::Array[String]` — Provider IDs to remove from the contract. Max 100,000 per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">create_contract_service_facility</a>(contract_id, request) -> Candid::Contracts::V4::Types::ContractServiceFacility</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.create_contract_service_facility(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  service_facility_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  provider_ids: Set.new(["d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"])
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">update_contract_service_facility</a>(contract_id, contract_service_facility_id, request) -> Candid::Contracts::V4::Types::ContractServiceFacility</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated. This endpoint is a temporary holdover from Contracts V3 and will be removed in a future release.
Use the dedicated service facility provider endpoints to manage providers
(GET/POST/DELETE /api/contracts/v4/{contract_id}/service-facilities/{contract_service_facility_id}/providers).
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.update_contract_service_facility(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  contract_service_facility_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contract_service_facility_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**service_facility_id:** `String` — The UUID of the service facility
    
</dd>
</dl>

<dl>
<dd>

**provider_ids:** `Internal::Types::Array[String]` — The providers who are authorized under the contract
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">get_contract_service_facility_providers</a>(contract_id, contract_service_facility_id) -> Candid::Contracts::V4::Types::ContractProvidersPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a paginated list of providers associated with a contract service facility.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.get_contract_service_facility_providers(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  contract_service_facility_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contract_service_facility_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**search_term:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Max number of providers returned per page. Defaults to 100. Max is 1000.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">add_contract_service_facility_providers</a>(contract_id, contract_service_facility_id, request) -> Candid::Contracts::V4::Types::AddContractServiceFacilityProvidersResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Appends provider IDs to the contract service facility. Provider IDs already on the facility are silently ignored.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.add_contract_service_facility_providers(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  contract_service_facility_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  provider_ids: Set.new(["d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"])
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contract_service_facility_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**provider_ids:** `Internal::Types::Array[String]` — Provider IDs to add to the contract service facility. Max 100,000 per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contracts.v_4.<a href="/lib/candid/contracts/v_4/client.rb">remove_contract_service_facility_providers</a>(contract_id, contract_service_facility_id, request) -> Candid::Contracts::V4::Types::ContractServiceFacilityProviderCount</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Removes the specified provider IDs from the contract service facility. Returns a 404 if any of the provided IDs are not currently associated.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contracts.v_4.remove_contract_service_facility_providers(
  contract_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  contract_service_facility_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  provider_ids: Set.new(["d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"])
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contract_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contract_service_facility_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**provider_ids:** `Internal::Types::Array[String]` — Provider IDs to remove from the contract service facility. Max 100,000 per request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Contracts::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Credentialing V2
<details><summary><code>client.credentialing.v_2.<a href="/lib/candid/credentialing/v_2/client.rb">create_facility</a>(request) -> Candid::Credentialing::V2::Types::FacilityCredentialingSpan</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_2.create_facility(
  service_facility_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  contracting_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**service_facility_id:** `String` — The ID of the service facility covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` — The ID of the billing provider for which the rendering provider is covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` — The ID of the payer covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Start date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — End date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**submitted_date:** `String` — Date that the credential paperwork was submitted.
    
</dd>
</dl>

<dl>
<dd>

**payer_loaded_date:** `String` — Date that the payer loaded the credentialing span into their system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_2.<a href="/lib/candid/credentialing/v_2/client.rb">get_facility</a>(facility_credentialing_id) -> Candid::Credentialing::V2::Types::FacilityCredentialingSpan</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_2.get_facility(facility_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**facility_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_2.<a href="/lib/candid/credentialing/v_2/client.rb">get_all_facilities</a>() -> Candid::Credentialing::V2::Types::FacilityCredentialingSpanPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_2.get_all_facilities
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` — Filter by payer.
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` — Filter to a particular contracting provider.
    
</dd>
</dl>

<dl>
<dd>

**service_facility_id:** `String` — Filter to a particular service facility.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_2.<a href="/lib/candid/credentialing/v_2/client.rb">delete_facility</a>(facility_credentialing_id) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Soft deletes a credentialing span rate from the system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_2.delete_facility(facility_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**facility_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_2.<a href="/lib/candid/credentialing/v_2/client.rb">update_facility</a>(facility_credentialing_id, request) -> Candid::Credentialing::V2::Types::FacilityCredentialingSpan</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_2.update_facility(
  facility_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  contracting_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**facility_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` — The ID of the billing provider for which the rendering provider is covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` — The ID of the payer doing the credentialing.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Start date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — End date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**submitted_date:** `String` — Date that the credential paperwork was submitted.
    
</dd>
</dl>

<dl>
<dd>

**payer_loaded_date:** `String` — Date that the payer loaded the credentialing span into their system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_2.<a href="/lib/candid/credentialing/v_2/client.rb">create</a>(request) -> Candid::Credentialing::V2::Types::ProviderCredentialingSpan</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_2.create(
  rendering_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  contracting_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**rendering_provider_id:** `String` — The ID of the rendering provider covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` — The ID of the billing provider for which the rendering provider is covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` — The ID of the payer covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Start date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — End date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**regions:** `Candid::Commons::Types::Regions` — The states covered by the credentialing span. A span may be national and cover all states.
    
</dd>
</dl>

<dl>
<dd>

**submitted_date:** `String` — Date that the credential paperwork was submitted.
    
</dd>
</dl>

<dl>
<dd>

**payer_loaded_date:** `String` — Date that the payer loaded the credentialing span into their system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_2.<a href="/lib/candid/credentialing/v_2/client.rb">get</a>(provider_credentialing_id) -> Candid::Credentialing::V2::Types::ProviderCredentialingSpan</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_2.get(provider_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**provider_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_2.<a href="/lib/candid/credentialing/v_2/client.rb">get_all</a>() -> Candid::Credentialing::V2::Types::ProviderCredentialingSpanPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_2.get_all
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` — Filter by payer.
    
</dd>
</dl>

<dl>
<dd>

**provider_id:** `String` — Filter to a particular provider. Use in conjunction as_rendering_provider and as_contracting_provider.
    
</dd>
</dl>

<dl>
<dd>

**as_rendering_provider:** `Internal::Types::Boolean` — Filter to credentialing spans where the provider is a rendering provider. To use this filter provider_id is required.
    
</dd>
</dl>

<dl>
<dd>

**as_contracting_provider:** `Internal::Types::Boolean` — Filter to credentialing spans where the provider is a contracting provider. To use this filter provider_id is required.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_2.<a href="/lib/candid/credentialing/v_2/client.rb">delete</a>(provider_credentialing_id) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Soft deletes a credentialing span rate from the system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_2.delete(provider_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**provider_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_2.<a href="/lib/candid/credentialing/v_2/client.rb">update</a>(provider_credentialing_id, request) -> Candid::Credentialing::V2::Types::ProviderCredentialingSpan</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Partially updates a credentialing span. Only fields included in the request are changed; omitted fields keep their current values.
**Warning:** explicitly sending `null` for `start_date` clears that field in the database. Omit `start_date` entirely to leave it unchanged, and send a complete (PUT-style) representation in a single PATCH request rather than partial or empty field values.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_2.update(provider_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**provider_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` — The ID of the billing provider for which the rendering provider is covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` — The ID of the payer doing the credentialing.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Start date of the credentialing span. Sending `null` explicitly clears the existing start date; omit this field to leave it unchanged.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — End date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**regions:** `Candid::Commons::Types::Regions` — The states covered by the credentialing span. A span may be national and cover all states.
    
</dd>
</dl>

<dl>
<dd>

**submitted_date:** `String` — Date that the credential paperwork was submitted.
    
</dd>
</dl>

<dl>
<dd>

**payer_loaded_date:** `String` — Date that the payer loaded the credentialing span into their system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Credentialing V3
<details><summary><code>client.credentialing.v_3.<a href="/lib/candid/credentialing/v_3/client.rb">create_facility</a>(request) -> Candid::Credentialing::V3::Types::FacilityCredentialingSpan</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_3.create_facility(
  service_facility_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  contracting_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  credentialing_payer: {}
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**service_facility_id:** `String` — The ID of the service facility covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` — The ID of the billing provider for which the rendering provider is covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**credentialing_payer:** `Candid::Credentialing::V3::Types::CredentialingCreatePayer` — The payer doing the credentialing.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Start date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — End date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**submitted_date:** `String` — Date that the credential paperwork was submitted.
    
</dd>
</dl>

<dl>
<dd>

**payer_loaded_date:** `String` — Date that the payer loaded the credentialing span into their system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_3.<a href="/lib/candid/credentialing/v_3/client.rb">get_facility</a>(facility_credentialing_id) -> Candid::Credentialing::V3::Types::FacilityCredentialingSpan</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_3.get_facility(facility_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**facility_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_3.<a href="/lib/candid/credentialing/v_3/client.rb">get_all_facilities</a>() -> Candid::Credentialing::V3::Types::FacilityCredentialingSpanPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_3.get_all_facilities
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` — Filter by EDI payer.
    
</dd>
</dl>

<dl>
<dd>

**payer_group_id:** `String` — Filter by payer group.
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` — Filter to a particular contracting provider.
    
</dd>
</dl>

<dl>
<dd>

**service_facility_id:** `String` — Filter to a particular service facility.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_3.<a href="/lib/candid/credentialing/v_3/client.rb">delete_facility</a>(facility_credentialing_id) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Soft deletes a credentialing span rate from the system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_3.delete_facility(facility_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**facility_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_3.<a href="/lib/candid/credentialing/v_3/client.rb">update_facility</a>(facility_credentialing_id, request) -> Candid::Credentialing::V3::Types::FacilityCredentialingSpan</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_3.update_facility(facility_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**facility_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` — The ID of the billing provider for which the rendering provider is covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**credentialing_payer:** `Candid::Credentialing::V3::Types::CredentialingCreatePayer` — The payer doing the credentialing.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Start date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — End date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**submitted_date:** `String` — Date that the credential paperwork was submitted.
    
</dd>
</dl>

<dl>
<dd>

**payer_loaded_date:** `String` — Date that the payer loaded the credentialing span into their system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_3.<a href="/lib/candid/credentialing/v_3/client.rb">create</a>(request) -> Candid::Credentialing::V3::Types::ProviderCredentialingSpan</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_3.create(
  rendering_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  contracting_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  credentialing_payer: {}
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**rendering_provider_id:** `String` — The ID of the rendering provider covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` — The ID of the billing provider for which the rendering provider is covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**credentialing_payer:** `Candid::Credentialing::V3::Types::CredentialingCreatePayer` — The payer doing the credentialing.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Start date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — End date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**regions:** `Candid::Commons::Types::Regions` — The states covered by the credentialing span. A span may be national and cover all states.
    
</dd>
</dl>

<dl>
<dd>

**submitted_date:** `String` — Date that the credential paperwork was submitted.
    
</dd>
</dl>

<dl>
<dd>

**payer_loaded_date:** `String` — Date that the payer loaded the credentialing span into their system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_3.<a href="/lib/candid/credentialing/v_3/client.rb">get</a>(provider_credentialing_id) -> Candid::Credentialing::V3::Types::ProviderCredentialingSpan</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_3.get(provider_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**provider_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_3.<a href="/lib/candid/credentialing/v_3/client.rb">get_all</a>() -> Candid::Credentialing::V3::Types::ProviderCredentialingSpanPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_3.get_all
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` — Filter by EDI payer.
    
</dd>
</dl>

<dl>
<dd>

**payer_group_id:** `String` — Filter by payer group.
    
</dd>
</dl>

<dl>
<dd>

**provider_id:** `String` — Filter to a particular provider. Use in conjunction as_rendering_provider and as_contracting_provider.
    
</dd>
</dl>

<dl>
<dd>

**as_rendering_provider:** `Internal::Types::Boolean` — Filter to credentialing spans where the provider is a rendering provider. To use this filter provider_id is required.
    
</dd>
</dl>

<dl>
<dd>

**as_contracting_provider:** `Internal::Types::Boolean` — Filter to credentialing spans where the provider is a contracting provider. To use this filter provider_id is required.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_3.<a href="/lib/candid/credentialing/v_3/client.rb">delete</a>(provider_credentialing_id) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Soft deletes a credentialing span rate from the system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_3.delete(provider_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**provider_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.credentialing.v_3.<a href="/lib/candid/credentialing/v_3/client.rb">update</a>(provider_credentialing_id, request) -> Candid::Credentialing::V3::Types::ProviderCredentialingSpan</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Partially updates a credentialing span. Only fields included in the request are changed; omitted fields keep their current values.
**Warning:** explicitly sending `null` for `start_date` clears that field in the database. Omit `start_date` entirely to leave it unchanged, and send a complete (PUT-style) representation in a single PATCH request rather than partial or empty field values.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.credentialing.v_3.update(provider_credentialing_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**provider_credentialing_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contracting_provider_id:** `String` — The ID of the billing provider for which the rendering provider is covered by the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**credentialing_payer:** `Candid::Credentialing::V3::Types::CredentialingCreatePayer` — The payer doing the credentialing.
    
</dd>
</dl>

<dl>
<dd>

**start_date:** `String` — Start date of the credentialing span. Sending `null` explicitly clears the existing start date; omit this field to leave it unchanged.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` — End date of the credentialing span.
    
</dd>
</dl>

<dl>
<dd>

**regions:** `Candid::Commons::Types::Regions` — The states covered by the credentialing span. A span may be national and cover all states.
    
</dd>
</dl>

<dl>
<dd>

**submitted_date:** `String` — Date that the credential paperwork was submitted.
    
</dd>
</dl>

<dl>
<dd>

**payer_loaded_date:** `String` — Date that the payer loaded the credentialing span into their system.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Credentialing::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## CustomSchemas V1
<details><summary><code>client.custom_schemas.v_1.<a href="/lib/candid/custom_schemas/v_1/client.rb">get_multi</a>() -> Candid::CustomSchemas::V1::Types::SchemaGetMultiResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all custom schemas.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.custom_schemas.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_id:** `String` — Filter to a specific organization's schemas. If not provided, defaults to the requesting user's organization.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::CustomSchemas::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.custom_schemas.v_1.<a href="/lib/candid/custom_schemas/v_1/client.rb">get</a>(schema_id) -> Candid::CustomSchemas::V1::Types::Schema</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Return a custom schema with a given ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.custom_schemas.v_1.get(schema_id: "ec096b13-f80a-471d-aaeb-54b021c9d582")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**schema_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::CustomSchemas::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.custom_schemas.v_1.<a href="/lib/candid/custom_schemas/v_1/client.rb">create</a>(request) -> Candid::CustomSchemas::V1::Types::Schema</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create custom schema with a set of typed keys. Schema keys can be referenced as inputs in user-configurable rules in the Rules
Engine, and key-value pairs can be attached to claims via the Encounters API.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.custom_schemas.v_1.create(
  name: "General Medicine",
  description: "Values associated with a generic visit",
  fields: [{
    key: "provider_category",
    type: "STRING"
  }, {
    key: "is_urgent_care",
    type: "BOOLEAN"
  }, {
    key: "bmi",
    type: "DOUBLE"
  }, {
    key: "age",
    type: "INTEGER"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**fields:** `Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaField]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::CustomSchemas::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.custom_schemas.v_1.<a href="/lib/candid/custom_schemas/v_1/client.rb">update</a>(schema_id, request) -> Candid::CustomSchemas::V1::Types::Schema</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update the name, description, or keys on a preexisting schema.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.custom_schemas.v_1.update(
  schema_id: "ec096b13-f80a-471d-aaeb-54b021c9d582",
  name: "General Medicine and Health",
  description: "Values collected during all visits",
  fields_to_add: [{
    key: "visit_type",
    type: "STRING"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**schema_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**fields_to_add:** `Internal::Types::Array[Candid::CustomSchemas::V1::Types::SchemaField]` — A list of typed entries to add to schema. Only additive modifications are permitted.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::CustomSchemas::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Dashboarding V1
<details><summary><code>client.dashboarding.v_1.<a href="/lib/candid/dashboarding/v_1/client.rb">query_metrics</a>(request) -> Candid::Dashboarding::V1::Types::MetricsQueryResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves values for one or more metrics. Each metric is computed independently, so a
metric that cannot be resolved returns an `error` on its own result rather than failing
the request.

Each query reads current state by default. Count metrics also accept a `yesterday`
snapshot, so day-over-day change is computed by querying both and taking the difference.

See the [Metrics Reference](/docs/dashboarding-metrics) for the full catalog, including
value types and staleness SLAs.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.dashboarding.v_1.query_metrics(request: [{
  metric: "patient_total_balance_v1"
}, {
  metric: "patient_total_balance_v1"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Candid::Dashboarding::V1::Types::MetricQuery]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Dashboarding::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Eligibility V2
<details><summary><code>client.eligibility.v_2.<a href="/lib/candid/eligibility/v_2/client.rb">create_availity_eligibility_check</a>(request) -> String</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.eligibility.v_2.create_availity_eligibility_check(
  member_id: "member_id",
  payer_id: "payer_id",
  payer_name: "payer_name",
  provider_npi: "provider_npi",
  date_of_service: "2024-01-15T09:30:00Z",
  service_type_codes: %w[service_type_codes service_type_codes]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::Eligibility::V2::Types::EligibilityRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Eligibility::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.eligibility.v_2.<a href="/lib/candid/eligibility/v_2/client.rb">submit_eligibility_check_availity</a>() -> Object</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

<Tip>Candid is deprecating support for this endpoint. It is instead recommended to use [Candid's Stedi passthrough endpoint](https://docs.joincandidhealth.com/api-reference/pre-encounter/eligibility-checks/v-1/post).
For assistance with the transition, please reference the [Transitioning to Candid's New Eligibility Endpoint](https://support.joincandidhealth.com/hc/en-us/articles/34918552872980) document in the Candid Support Center.</Tip>

**Availity has transitioned their GET endpoint to a POST endpoint. Candid has updated their pass-through integration to enable backwards compatibility for the GET endpoint so that customers do not have to immediately update their integrations.**

**Candid recommends integrations with the [POST endpoint](https://docs.joincandidhealth.com/api-reference/eligibility/v-2/submit-eligibility-check-availity-post) to ensure the best possible integration experience. Given the transition, Availity’s documentation will be out of sync with this endpoint.**

If you'd like access to this endpoint, please reach out to support@joincandidhealth.com with the subject line "Action: Activate Availity Eligibility API Endpoint

This API is a wrapper around Availity's coverages API. Below are some helpful documentation links:

- [Availity - Coverages 1.0.0 API](https://developer.availity.com/partner/documentation#c_coverages_references)
- [Candid Availity Eligibility Integration Guide](https://support.joincandidhealth.com/hc/en-us/articles/24218441631892--Availity-Eligibility-Integration-Guide)

A schema of the response object can be found here: [Availity Docs](https://developer.availity.com/partner/product/191210/api/190898#/Coverages_100/operation/%2Fcoverages%2F{id}/get)
* Note Availity requires a free developer account to access this documentation.

Check connection status of Availity API and partners here:
- [Availity Trading Partner Connection Status](https://www.availity.com/status/)
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.eligibility.v_2.submit_eligibility_check_availity
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Candid::Eligibility::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.eligibility.v_2.<a href="/lib/candid/eligibility/v_2/client.rb">submit_eligibility_check_availity_post</a>(request) -> Object</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

<Tip>Candid is deprecating support for this endpoint. It is instead recommended to use [Candid's Stedi passthrough endpoint](https://docs.joincandidhealth.com/api-reference/pre-encounter/eligibility-checks/v-1/post).
For assistance with the transition, please reference the [Transitioning to Candid's New Eligibility Endpoint](https://support.joincandidhealth.com/hc/en-us/articles/34918552872980) document in the Candid Support Center.</Tip>

If you'd like access to this endpoint, please reach out to support@joincandidhealth.com with the subject line "Action: Activate Availity Eligibility API Endpoint

This API is a wrapper around Availity's coverages API. Below are some helpful documentation links:

- [Availity - Coverages 1.0.0 API](https://developer.availity.com/partner/documentation#c_coverages_references)
- [Candid Availity Eligibility Integration Guide](https://support.joincandidhealth.com/hc/en-us/articles/24218441631892--Availity-Eligibility-Integration-Guide)

A schema of the response object can be found here: [Availity Docs](https://developer.availity.com/partner/product/191210/api/190898#/Coverages_100/operation/%2Fcoverages%2F{id}/get)
* Note Availity requires a free developer account to access this documentation.

Check connection status of Availity API and partners here:
- [Availity Trading Partner Connection Status](https://www.availity.com/status/)
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.eligibility.v_2.submit_eligibility_check_availity_post
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Object` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Eligibility::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.eligibility.v_2.<a href="/lib/candid/eligibility/v_2/client.rb">find_availity_eligibility_results</a>(request) -> Candid::Eligibility::V2::Types::FindAvailityEligibilityResultsResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.eligibility.v_2.find_availity_eligibility_results(
  member_id: "member_id",
  payer_id: "payer_id",
  date_of_service: "2024-01-15T09:30:00Z",
  provider_npi: "provider_npi"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::Eligibility::V2::Types::FindAvailityEligibilityResultsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Eligibility::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.eligibility.v_2.<a href="/lib/candid/eligibility/v_2/client.rb">get_by_id</a>(eligibility_check_id) -> Candid::Eligibility::V2::Types::AvailityEligibilityResult</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.eligibility.v_2.get_by_id(eligibility_check_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**eligibility_check_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Eligibility::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## EncounterAttachments V1
<details><summary><code>client.encounter_attachments.v_1.<a href="/lib/candid/encounter_attachments/v_1/client.rb">get</a>(encounter_id) -> Internal::Types::Array[Candid::EncounterAttachments::V1::Types::EncounterAttachment]</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_attachments.v_1.get(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterAttachments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_attachments.v_1.<a href="/lib/candid/encounter_attachments/v_1/client.rb">get_by_charge_capture_external_id</a>(charge_capture_external_id) -> Internal::Types::Array[Candid::EncounterAttachments::V1::Types::ChargeCaptureAttachment]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all attachments associated with the given charge capture external ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_attachments.v_1.get_by_charge_capture_external_id(charge_capture_external_id: "charge_capture_external_id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charge_capture_external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterAttachments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_attachments.v_1.<a href="/lib/candid/encounter_attachments/v_1/client.rb">delete_by_charge_capture_external_id</a>(charge_capture_external_id, request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes an attachment associated with the given charge capture external ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_attachments.v_1.delete_by_charge_capture_external_id(
  charge_capture_external_id: "charge_capture_external_id",
  attachment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**charge_capture_external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**attachment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterAttachments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_attachments.v_1.<a href="/lib/candid/encounter_attachments/v_1/client.rb">delete</a>(encounter_id, request) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_attachments.v_1.delete(
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  attachment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**attachment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterAttachments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## EncounterProviders V2
<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">update_referring_provider</a>(encounter_id, request) -> Candid::EncounterProviders::V2::Types::EncounterProvider</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.update_referring_provider(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncounterProviders::V2::Types::ReferringProviderUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">update_initial_referring_provider</a>(encounter_id, request) -> Candid::EncounterProviders::V2::Types::EncounterProvider</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.update_initial_referring_provider(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncounterProviders::V2::Types::InitialReferringProviderUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">update_supervising_provider</a>(encounter_id, request) -> Candid::EncounterProviders::V2::Types::EncounterProvider</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.update_supervising_provider(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncounterProviders::V2::Types::SupervisingProviderUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">update_ordering_provider</a>(service_line_id, request) -> Candid::EncounterProviders::V2::Types::EncounterProvider</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.update_ordering_provider(service_line_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncounterProviders::V2::Types::OrderingProviderUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">create_referring_provider</a>(encounter_id, request) -> Candid::EncounterProviders::V2::Types::EncounterProvider</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.create_referring_provider(
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  npi: "npi"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncounterProviders::V2::Types::ReferringProvider` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">create_initial_referring_provider</a>(encounter_id, request) -> Candid::EncounterProviders::V2::Types::EncounterProvider</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.create_initial_referring_provider(
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  npi: "npi"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncounterProviders::V2::Types::InitialReferringProvider` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">create_supervising_provider</a>(encounter_id, request) -> Candid::EncounterProviders::V2::Types::EncounterProvider</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.create_supervising_provider(
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  npi: "npi"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncounterProviders::V2::Types::SupervisingProvider` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">create_ordering_provider</a>(service_line_id, request) -> Candid::EncounterProviders::V2::Types::EncounterProvider</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.create_ordering_provider(
  service_line_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  npi: "npi"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncounterProviders::V2::Types::OrderingProvider` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">delete_referring_provider</a>(encounter_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.delete_referring_provider(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">delete_initial_referring_provider</a>(encounter_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.delete_initial_referring_provider(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">delete_supervising_provider</a>(encounter_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.delete_supervising_provider(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_providers.v_2.<a href="/lib/candid/encounter_providers/v_2/client.rb">delete_ordering_provider</a>(service_line_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_providers.v_2.delete_ordering_provider(service_line_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterProviders::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## EncounterSupplementalInformation V1
<details><summary><code>client.encounter_supplemental_information.v_1.<a href="/lib/candid/encounter_supplemental_information/v_1/client.rb">get</a>(encounter_id) -> Internal::Types::Array[Candid::EncounterSupplementalInformation::V1::Types::SupplementalInformation]</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_supplemental_information.v_1.get(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterSupplementalInformation::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_supplemental_information.v_1.<a href="/lib/candid/encounter_supplemental_information/v_1/client.rb">create</a>(encounter_id, request) -> Candid::EncounterSupplementalInformation::V1::Types::SupplementalInformation</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_supplemental_information.v_1.create(
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  attachment_report_type_code: "03",
  attachment_transmission_code: "AA",
  attachment_inclusion: "not_included"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncounterSupplementalInformation::V1::Types::CreateSupplementalInformationRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterSupplementalInformation::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_supplemental_information.v_1.<a href="/lib/candid/encounter_supplemental_information/v_1/client.rb">update</a>(encounter_id, supplemental_information_id, request) -> Candid::EncounterSupplementalInformation::V1::Types::SupplementalInformation</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_supplemental_information.v_1.update(
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  supplemental_information_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**supplemental_information_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncounterSupplementalInformation::V1::Types::UpdateSupplementalInformationRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterSupplementalInformation::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounter_supplemental_information.v_1.<a href="/lib/candid/encounter_supplemental_information/v_1/client.rb">delete</a>(encounter_id, supplemental_information_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounter_supplemental_information.v_1.delete(
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  supplemental_information_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**supplemental_information_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::EncounterSupplementalInformation::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Encounters V4
<details><summary><code>client.encounters.v_4.<a href="/lib/candid/encounters/v_4/client.rb">get_all</a>() -> Candid::Encounters::V4::Types::EncounterPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounters.v_4.get_all(
  limit: 100,
  claim_status: "biller_received",
  sort: "created_at:asc",
  page_token: "eyJ0b2tlbiI6IjEiLCJwYWdlX3Rva2VuIjoiMiJ9",
  date_of_service_min: "2019-08-24",
  date_of_service_max: "2019-08-25",
  primary_payer_names: "Medicare,Medicaid",
  search_term: "doe",
  external_id: "123456",
  diagnoses_updated_since: "2019-08-24T14:15:22Z"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**claim_status:** `Candid::Claims::Types::ClaimStatus` — Indicates the current status of an insurance claim within the billing process.
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::Encounters::V4::Types::EncounterSortOptions` — Defaults to created_at:desc.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_min:** `String` — Date formatted as YYYY-MM-DD; eg: 2019-08-25.
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_max:** `String` — Date formatted as YYYY-MM-DD; eg: 2019-08-25.
    
</dd>
</dl>

<dl>
<dd>

**primary_payer_names:** `String` — Comma delimited string.
    
</dd>
</dl>

<dl>
<dd>

**search_term:** `String` 

Filter by any of the following fields: encounter_id, claim_id, patient external_id,
patient date of birth, patient first name, patient last name,
or encounter external id.
    
</dd>
</dl>

<dl>
<dd>

**external_id:** `String` — Filter to an exact match on encounter external_id, if one exists.
    
</dd>
</dl>

<dl>
<dd>

**diagnoses_updated_since:** `String` — ISO 8601 timestamp; ideally in UTC (although not required): 2019-08-24T14:15:22Z.
    
</dd>
</dl>

<dl>
<dd>

**tag_ids:** `String` — Filter by name of tags on encounters.
    
</dd>
</dl>

<dl>
<dd>

**work_queue_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**billable_status:** `Candid::Encounters::V4::Types::BillableStatusType` — Defines if the Encounter is to be billed by Candid to the responsible_party. Examples for when this should be set to NOT_BILLABLE include if the Encounter has not occurred yet or if there is no intention of ever billing the responsible_party.
    
</dd>
</dl>

<dl>
<dd>

**responsible_party:** `Candid::Encounters::V4::Types::ResponsiblePartyType` — Defines the party to be billed with the initial balance owed on the claim. Use SELF_PAY if you intend to bill self pay/cash pay.
    
</dd>
</dl>

<dl>
<dd>

**owner_of_next_action:** `Candid::Encounters::V4::Types::EncounterOwnerOfNextActionType` — The party who is responsible for taking the next action on an Encounter, as defined by ownership of open Tasks.
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` — The patient ID from the external EMR platform for the patient
    
</dd>
</dl>

<dl>
<dd>

**include_merged_patient_data:** `Internal::Types::Boolean` — If true and patient_external_id is set, then also include the encounters of all alternative patients.
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_npis:** `String` — Filter to encounters whose billing provider matches any of these NPIs.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Encounters::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounters.v_4.<a href="/lib/candid/encounters/v_4/client.rb">get</a>(encounter_id) -> Candid::Encounters::V4::Types::Encounter</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounters.v_4.get(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Encounters::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounters.v_4.<a href="/lib/candid/encounters/v_4/client.rb">create_universal</a>(request) -> Candid::Encounters::V4::Types::Encounter</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Notice: The UB-04 Data File, 2025, is copyrighted by American Hospital Association (AHA), Chicago, Illinois.
No portion of the THE UB-04 Data File, may be reproduced, stored in a retrieval system, or transmitted,
in any form or by any means, electronic, mechanical, photocopying, recording, or otherwise, without prior
express, written consent of AHA.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounters.v_4.create_universal(
  patient: {
    external_id: "external_id",
    date_of_birth: "2023-01-15",
    address: {
      address_1: "address1",
      city: "city",
      state: "AA",
      zip_code: "zip_code"
    },
    first_name: "first_name",
    last_name: "last_name",
    gender: "male"
  },
  responsible_party: "INSURANCE_PAY",
  external_id: "external_id",
  patient_authorized_release: true,
  benefits_assigned_to_provider: true,
  provider_accepts_assignment: true,
  billable_status: "BILLABLE",
  billing_provider: {
    address: {
      zip_plus_four_code: "zip_plus_four_code",
      address_1: "address1",
      city: "city",
      state: "AA",
      zip_code: "zip_code"
    },
    tax_id: "tax_id",
    npi: "npi"
  },
  submission_expectation: "TARGET_PROFESSIONAL"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::EncountersUniversal::Types::UniversalEncounterCreate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Encounters::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounters.v_4.<a href="/lib/candid/encounters/v_4/client.rb">create</a>(request) -> Candid::Encounters::V4::Types::Encounter</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounters.v_4.create(
  patient: {
    external_id: "external_id",
    date_of_birth: "2023-01-15",
    address: {
      address_1: "address1",
      city: "city",
      state: "AA",
      zip_code: "zip_code"
    },
    first_name: "first_name",
    last_name: "last_name",
    gender: "male"
  },
  responsible_party: "INSURANCE_PAY",
  external_id: "external_id",
  patient_authorized_release: true,
  benefits_assigned_to_provider: true,
  provider_accepts_assignment: true,
  billable_status: "BILLABLE",
  billing_provider: {
    address: {
      zip_plus_four_code: "zip_plus_four_code",
      address_1: "address1",
      city: "city",
      state: "AA",
      zip_code: "zip_code"
    },
    tax_id: "tax_id",
    npi: "npi"
  },
  diagnoses: [{
    code_type: "ABF",
    code: "code"
  }, {
    code_type: "ABF",
    code: "code"
  }],
  place_of_service_code: "01",
  rendering_provider: {
    npi: "npi"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::Encounters::V4::Types::EncounterCreate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Encounters::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounters.v_4.<a href="/lib/candid/encounters/v_4/client.rb">create_from_pre_encounter_patient_universal</a>(request) -> Candid::Encounters::V4::Types::Encounter</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create an encounter from a pre-encounter patient and appointment. This endpoint is intended to be used by consumers who are managing
patients and appointments in the pre-encounter service and is currently under development. Consumers who are not taking advantage
of the pre-encounter service should use the standard create endpoint.

The endpoint will create an encounter from the provided fields, pulling information from the provided patient and appointment objects
where applicable. In particular, the following fields are populated from the patient and appointment objects:
  - Patient
  - Referring Provider
  - Subscriber Primary
  - Subscriber Secondary
  - Referral Number
  - Responsible Party
  - Guarantor

Utilizing this endpoint opts you into automatic updating of the encounter when the patient or appointment is updated, assuming the
encounter has not already been submitted or adjudicated.

Notice: The UB-04 Data File, 2025, is copyrighted by American Hospital Association (AHA), Chicago, Illinois.
No portion of the THE UB-04 Data File, may be reproduced, stored in a retrieval system, or transmitted,
in any form or by any means, electronic, mechanical, photocopying, recording, or otherwise, without prior
express, written consent of AHA.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounters.v_4.create_from_pre_encounter_patient_universal(
  pre_encounter_patient_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  pre_encounter_appointment_ids: %w[d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32 d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32],
  billing_provider: {
    address: {
      zip_plus_four_code: "zip_plus_four_code",
      address_1: "address1",
      city: "city",
      state: "AA",
      zip_code: "zip_code"
    },
    tax_id: "tax_id",
    npi: "npi"
  },
  external_id: "external_id",
  patient_authorized_release: true,
  benefits_assigned_to_provider: true,
  provider_accepts_assignment: true,
  billable_status: "BILLABLE",
  submission_expectation: "TARGET_PROFESSIONAL"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::EncountersUniversal::Types::UniversalEncounterCreateFromPreEncounter` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Encounters::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounters.v_4.<a href="/lib/candid/encounters/v_4/client.rb">create_from_pre_encounter_patient</a>(request) -> Candid::Encounters::V4::Types::Encounter</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create an encounter from a pre-encounter patient and appointment. This endpoint is intended to be used by consumers who are managing
patients and appointments in the pre-encounter service and is currently under development. Consumers who are not taking advantage
of the pre-encounter service should use the standard create endpoint.

The endpoint will create an encounter from the provided fields, pulling information from the provided patient and appointment objects
where applicable. In particular, the following fields are populated from the patient and appointment objects:
  - Patient
  - Referring Provider
  - Subscriber Primary
  - Subscriber Secondary
  - Referral Number
  - Responsible Party
  - Guarantor

Utilizing this endpoint opts you into automatic updating of the encounter when the patient or appointment is updated, assuming the
encounter has not already been submitted or adjudicated.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounters.v_4.create_from_pre_encounter_patient(
  pre_encounter_patient_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  pre_encounter_appointment_ids: %w[d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32 d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32],
  billing_provider: {
    address: {
      zip_plus_four_code: "zip_plus_four_code",
      address_1: "address1",
      city: "city",
      state: "AA",
      zip_code: "zip_code"
    },
    tax_id: "tax_id",
    npi: "npi"
  },
  external_id: "external_id",
  patient_authorized_release: true,
  benefits_assigned_to_provider: true,
  provider_accepts_assignment: true,
  billable_status: "BILLABLE",
  rendering_provider: {
    npi: "npi"
  },
  place_of_service_code: "01",
  diagnoses: [{
    code_type: "ABF",
    code: "code"
  }, {
    code_type: "ABF",
    code: "code"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::Encounters::V4::Types::EncounterCreateFromPreEncounter` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Encounters::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounters.v_4.<a href="/lib/candid/encounters/v_4/client.rb">update_universal</a>(encounter_id, request) -> Candid::Encounters::V4::Types::Encounter</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Notice: The UB-04 Data File, 2025, is copyrighted by American Hospital Association (AHA), Chicago, Illinois.
No portion of the THE UB-04 Data File, may be reproduced, stored in a retrieval system, or transmitted,
in any form or by any means, electronic, mechanical, photocopying, recording, or otherwise, without prior
express, written consent of AHA.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounters.v_4.update_universal(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::EncountersUniversal::Types::UniversalEncounterUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Encounters::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.encounters.v_4.<a href="/lib/candid/encounters/v_4/client.rb">update</a>(encounter_id, request) -> Candid::Encounters::V4::Types::Encounter</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.encounters.v_4.update(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::Encounters::V4::Types::EncounterUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Encounters::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## EnterpriseConfig V1
<details><summary><code>client.enterprise_config.v_1.<a href="/lib/candid/enterprise_config/v_1/client.rb">get</a>() -> Candid::EnterpriseConfig::V1::Types::EnterprisePermissions</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.enterprise_config.v_1.get
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Candid::EnterpriseConfig::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Events V1
<details><summary><code>client.events.v_1.<a href="/lib/candid/events/v_1/client.rb">scan</a>() -> Candid::Events::V1::Types::EventScanPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Scans the last 30 days of events. All results are sorted by created date, descending.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.events.v_1.scan
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of events to return. Minimum value is 1, maximum is 100. Defaults to 10.
    
</dd>
</dl>

<dl>
<dd>

**event_types:** `String` 

Event types to filter on. Defaults to showing all event types.

| Event Type | Description |
|------------|-------------|
| `CandidApi.Encounter.Created` | When a new claim is created |
| `CandidApi.Encounter.StatusUpdated` | When a claim's status has been updated |
| `PreEncounter.Patient.Created` | When a new patient has been created |
| `PreEncounter.Patient.Updated` | When a patient's information has been updated |
| `PreEncounter.Coverage.Created` | When a new coverage has been created for a patient |
| `PreEncounter.Coverage.Updated` | When a patient's coverage has been updated |
| `PreEncounter.Tag.Created` | When a new tag has been created for a patient |
| `PreEncounter.Tag.Updated` | When a patient's tag has been updated |
| `CandidApi.OrganizationProvider.Created` | When a new organization provider has been created |
| `CandidApi.OrganizationProvider.Updated` | When an organization provider has been updated |
    
</dd>
</dl>

<dl>
<dd>

**created_before:** `String` — Filters for only events created before this time (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**created_after:** `String` — Filters for only events created after this time (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Events::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.events.v_1.<a href="/lib/candid/events/v_1/client.rb">get</a>(event_id) -> Candid::Events::V1::Types::Event</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.events.v_1.get(event_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**event_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Events::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Exports V3
<details><summary><code>client.exports.v_3.<a href="/lib/candid/exports/v_3/client.rb">get_exports</a>() -> Candid::Exports::V3::Types::GetExportsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

<Warning>
API-based exports are in the process of being deprecated in favor of Candid Data Share and are not being offered to new customers.
Please see the [Candid Data Share docs](https://docs.joincandidhealth.com/introduction/candid-data-share) for more information.
</Warning>

Retrieve CSV-formatted reports on claim submissions and outcomes. This endpoint returns Export objects that contain an
authenticated URL to a customer's reports with a 2min TTL. The schema for the CSV export can be found [here](https://app.joincandidhealth.com/files/exports_schema.csv).

**Schema changes:** Changing column order, removing columns, or changing the name of a column is considered a
[Breaking Change](../../../api-principles/breaking-changes). Adding new columns to the end of the Exports file is not considered a
Breaking Change and happens periodically. For this reason, it is important that any downstream automation or processes built on top
of Candid Health's export files be resilient to the addition of new columns at the end of the file.

**SLA guarantees:** Files for a given date are guaranteed to be available after 3 business days. For example, Friday's file will be
available by Wednesday at the latest. If file generation is still in progress upon request before 3 business days have passed, the
caller will receive a 422 response. If the file has already been generated, it will be served. Historic files should be available
up to 90 days in the past by default. Please email our [Support team](mailto:support@joincandidhealth.com) with any data requests
outside of these stated guarantees.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.exports.v_3.get_exports(
  start_date: "2023-10-01",
  end_date: "2023-10-02"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**start_date:** `String` 

Beginning date of claim versions returned in the export, ISO 8601 date e.g. 2019-08-24.
Must be at least 1 calendar day in the past. Cannot be earlier than 2022-10-07.
    
</dd>
</dl>

<dl>
<dd>

**end_date:** `String` 

Ending date of claim versions returned in the export, ISO 8601 date; e.g. 2019-08-24.
Must be within 30 days of start_date.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Exports::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ExternalConsolidatedRemit V1
<details><summary><code>client.external_consolidated_remit.v_1.<a href="/lib/candid/external_consolidated_remit/v_1/client.rb">get_era_payments</a>(consolidated_remit_id) -> Candid::ExternalConsolidatedRemit::V1::Types::ExternalConsolidatedRemitEraPaymentsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns metadata for every ERA payment (835 transaction set) associated with a
consolidated remit, including the source ERA document for each, and indicates which ERA
payment is currently elected as primary.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.external_consolidated_remit.v_1.get_era_payments(consolidated_remit_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**consolidated_remit_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ExternalConsolidatedRemit::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.external_consolidated_remit.v_1.<a href="/lib/candid/external_consolidated_remit/v_1/client.rb">get_transactions</a>(consolidated_remit_id) -> Candid::ExternalConsolidatedRemit::V1::Types::ExternalConsolidatedRemitTransactionPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Paginated, combined list of InsurancePayment and InsuranceAdjustment transactions posted
from a consolidated remit's ERA payments - covering service-payment-driven and
payment-bundle-driven activity of both kinds, and both the posted and voided sides of each
(see is_void). Each item is discriminated by type; fields common to both transaction types
are always present alongside the type-specific ones. One combined, single-cursor
pagination stream rather than two separate endpoints - filter to a single type with
transaction_type if you only care about one.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.external_consolidated_remit.v_1.get_transactions(consolidated_remit_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**consolidated_remit_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**era_payment_id:** `String` — Retrieve only transactions sourced from any of the given ERA payments (matches the transaction's remit_id).
    
</dd>
</dl>

<dl>
<dd>

**transaction_id:** `String` — Retrieve only the given transaction(s), regardless of type.
    
</dd>
</dl>

<dl>
<dd>

**transaction_type:** `Candid::ExternalConsolidatedRemit::V1::Types::TransactionType` — Retrieve only transactions of the given type(s). Defaults to both.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ExternalConsolidatedRemit::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ExternalPaymentAccountConfig V1
<details><summary><code>client.external_payment_account_config.v_1.<a href="/lib/candid/external_payment_account_config/v_1/client.rb">get_multi</a>() -> Candid::ExternalPaymentAccountConfig::V1::Types::ExternalPaymentAccountConfigPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.external_payment_account_config.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ExternalPaymentAccountConfig::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## FeeSchedules V3
<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">get_match</a>(service_line_id) -> Candid::FeeSchedules::V3::Types::MatchResult</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets the rate that matches a service line.  No result means no rate exists matching the service line's dimensions.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.get_match(service_line_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">test_match</a>(service_line_id, rate_id) -> Candid::FeeSchedules::V3::Types::MatchTestResult</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Tests a service line against a rate to see if it matches.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.test_match(
  service_line_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  rate_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**rate_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">batch_match</a>(request) -> Internal::Types::Array[Candid::FeeSchedules::V3::Types::BatchMatchResult]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets the rate that matches each of a list of dimension points, using the same matching as the service line match endpoint.
Useful for showing rates before a service line exists in Candid.

Results are returned in request order, one per point. A point with no matching rate has a null `match`.

An omitted optional dimension only matches rates that have no restriction on that dimension. CPT codes are matched
case-insensitively, and ZIP codes are matched on their first 5 digits.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.batch_match(request: [{
  payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  organization_billing_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  cpt_code: "cpt_code",
  date_of_service: "2023-01-15"
}, {
  payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  organization_billing_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  cpt_code: "cpt_code",
  date_of_service: "2023-01-15"
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Candid::FeeSchedules::V3::Types::BatchMatchPoint]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">get_multi</a>() -> Candid::FeeSchedules::V3::Types::RatesPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a list of dimensions with their rates. The rates returned will always be the most recent versions of those rates.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Max number of dimensions returned. Defaults to 100. Max is 100.
    
</dd>
</dl>

<dl>
<dd>

**active_date:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**organization_billing_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**states:** `Candid::Commons::Types::State` 
    
</dd>
</dl>

<dl>
<dd>

**zip_codes:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**license_types:** `Candid::OrganizationProviders::V2::Types::LicenseType` 
    
</dd>
</dl>

<dl>
<dd>

**facility_type_codes:** `Candid::Commons::Types::FacilityTypeCode` 
    
</dd>
</dl>

<dl>
<dd>

**network_types:** `Candid::Commons::Types::NetworkType` 
    
</dd>
</dl>

<dl>
<dd>

**payer_plan_group_ids:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**cpt_code:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**modifiers:** `Candid::Commons::Types::ProcedureModifier` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">get_unique_values_for_dimension</a>() -> Candid::FeeSchedules::V3::Types::DimensionsPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets unique values for a dimension based on other selection criteria. The response is a list of dimensions with your criteria and the unique values populated. This API is useful for driving pivots on dimension values.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.get_unique_values_for_dimension(pivot_dimension: "payer_uuid")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Max number of values returned. Defaults to 1000. Max is 1000.
    
</dd>
</dl>

<dl>
<dd>

**pivot_dimension:** `Candid::FeeSchedules::V3::Types::DimensionName` — The name of the dimension to fetch unique values for.
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**organization_billing_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**states:** `Candid::Commons::Types::State` 
    
</dd>
</dl>

<dl>
<dd>

**zip_codes:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**license_types:** `Candid::OrganizationProviders::V2::Types::LicenseType` 
    
</dd>
</dl>

<dl>
<dd>

**facility_type_codes:** `Candid::Commons::Types::FacilityTypeCode` 
    
</dd>
</dl>

<dl>
<dd>

**network_types:** `Candid::Commons::Types::NetworkType` 
    
</dd>
</dl>

<dl>
<dd>

**payer_plan_group_ids:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**cpt_code:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**modifiers:** `Candid::Commons::Types::ProcedureModifier` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">get_rate_history</a>(rate_id) -> Internal::Types::Array[Candid::FeeSchedules::V3::Types::Rate]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets every version of a rate.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.get_rate_history(rate_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**rate_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">upload_fee_schedule</a>(request) -> Internal::Types::Array[Candid::FeeSchedules::V3::Types::Rate]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Uploads a new fee schedule.

Each rate may either be totally new as qualified by its dimensions or a new version for an existing rate.

If adding a new version to an existing rate, the rate must be posted with the next version number (previous version + 1) or a EntityConflictError will
be returned.

Use the dry run flag to discover already existing rates and to run validations.  If validations for any rate fail, no rates will
be saved to the system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.upload_fee_schedule(
  dry_run: true,
  rates: []
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**dry_run:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**rates:** `Internal::Types::Array[Candid::FeeSchedules::V3::Types::RateUpload]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">delete_rate</a>(rate_id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Soft deletes a rate from the system.  Only the most recent version of a rate can be deleted.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.delete_rate(
  rate_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  version: 1
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**rate_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">get_payer_thresholds_default</a>() -> Candid::FeeSchedules::V3::Types::PayerThreshold</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets the default payer threshold
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.get_payer_thresholds_default
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">get_payer_thresholds</a>() -> Candid::FeeSchedules::V3::Types::PayerThresholdsPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a list of payers and thresholds by their uuids
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.get_payer_thresholds
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**payer_uuids:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">set_payer_threshold</a>(payer_uuid, request) -> Candid::FeeSchedules::V3::Types::PayerThreshold</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets the threshold information for a payer
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.set_payer_threshold(
  payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  disable_paid_incorrectly: true
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**payer_uuid:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::FeeSchedules::V3::Types::PayerThreshold` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">hard_delete_rates</a>(request) -> Integer</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Hard deletes rates from the system that match the provided dimensions.  This is a destructive operation and cannot be undone.  If an empty dimensions object is provided, all rates will be hard deleted.  The maximum number of rates this API will delete at a time is 10000.  Returns the number of rates deleted and if that number is the maximum, the caller should call this API again to continue deleting rates.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.hard_delete_rates(
  states: Set.new(["AA"]),
  zip_codes: Set.new(["zip_codes"]),
  license_types: Set.new(["MD"]),
  facility_type_codes: Set.new(["01"]),
  network_types: Set.new(["12"]),
  payer_plan_group_ids: Set.new(["d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"]),
  modifiers: Set.new(["AV"])
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::FeeSchedules::V3::Types::OptionalDimensions` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.fee_schedules.v_3.<a href="/lib/candid/fee_schedules/v_3/client.rb">hard_delete_rates_by_ids</a>(request) -> Integer</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Hard deletes specific rates from the system by their IDs. This is a destructive operation and cannot be undone. Limited to 100 rate IDs maximum per request. For bulk deletion of more than 100 rates, use the hard_delete_rates endpoint with dimension filters. Returns the number of rates deleted.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.fee_schedules.v_3.hard_delete_rates_by_ids(rate_ids: %w[d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32 d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**rate_ids:** `Internal::Types::Array[String]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::FeeSchedules::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Guarantor V1
<details><summary><code>client.guarantor.v_1.<a href="/lib/candid/guarantor/v_1/client.rb">create</a>(encounter_id, request) -> Candid::Guarantor::V1::Types::Guarantor</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new guarantor and returns the newly created Guarantor object.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.guarantor.v_1.create(
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  first_name: "first_name",
  last_name: "last_name",
  external_id: "external_id",
  address: {
    address_1: "address1",
    city: "city",
    state: "AA",
    zip_code: "zip_code"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::Guarantor::V1::Types::GuarantorCreate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Guarantor::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.guarantor.v_1.<a href="/lib/candid/guarantor/v_1/client.rb">get</a>(guarantor_id) -> Candid::Guarantor::V1::Types::Guarantor</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves a guarantor by its `guarantor_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.guarantor.v_1.get(guarantor_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**guarantor_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Guarantor::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.guarantor.v_1.<a href="/lib/candid/guarantor/v_1/client.rb">update</a>(guarantor_id, request) -> Candid::Guarantor::V1::Types::Guarantor</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a guarantor by its `guarantor_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.guarantor.v_1.update(guarantor_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**guarantor_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::Guarantor::V1::Types::GuarantorUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Guarantor::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## HealthCareCodeInformation V1
<details><summary><code>client.health_care_code_information.v_1.<a href="/lib/candid/health_care_code_information/v_1/client.rb">update</a>(encounter_id, request) -> Candid::HealthCareCodeInformation::V1::Types::HealthCareCodeInformationGetAllResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.health_care_code_information.v_1.update(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::HealthCareCodeInformation::V1::Types::HealthCareCodeInformationUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::HealthCareCodeInformation::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.health_care_code_information.v_1.<a href="/lib/candid/health_care_code_information/v_1/client.rb">get_all_for_encounter</a>(encounter_id) -> Candid::HealthCareCodeInformation::V1::Types::HealthCareCodeInformationGetAllResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.health_care_code_information.v_1.get_all_for_encounter(encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**encounter_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::HealthCareCodeInformation::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ImportInvoice V1
<details><summary><code>client.import_invoice.v_1.<a href="/lib/candid/import_invoice/v_1/client.rb">import_invoice</a>(request) -> Candid::ImportInvoice::V1::Types::ImportInvoice</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Import an existing invoice from a third party service to reflect state in Candid.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.import_invoice.v_1.import_invoice(
  external_payment_account_config_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  patient_external_id: "patient_external_id",
  external_customer_identifier: "external_customer_identifier",
  items: [{
    attribution: {},
    amount_cents: 1
  }, {
    attribution: {},
    amount_cents: 1
  }],
  status: "DRAFT",
  external_identifier: "external_identifier"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::ImportInvoice::V1::Types::CreateImportInvoiceRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ImportInvoice::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.import_invoice.v_1.<a href="/lib/candid/import_invoice/v_1/client.rb">get_multi</a>() -> Candid::ImportInvoice::V1::Types::ImportInvoicesPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all Invoices for the authenticated user's organization with all filters applied.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.import_invoice.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**encounter_external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**note:** `String` — partial match supported
    
</dd>
</dl>

<dl>
<dd>

**due_date_before:** `String` — all invoices whose due date is before this due date, not inclusive
    
</dd>
</dl>

<dl>
<dd>

**due_date_after:** `String` — all invoices whose due date is after this due date, not inclusive
    
</dd>
</dl>

<dl>
<dd>

**status:** `Candid::Invoices::V2::Types::InvoiceStatus` — all invoices that match any of the provided statuses
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::Invoices::V2::Types::InvoiceSortField` — Defaults to created_at
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to descending order
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ImportInvoice::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.import_invoice.v_1.<a href="/lib/candid/import_invoice/v_1/client.rb">get</a>(invoice_id) -> Candid::ImportInvoice::V1::Types::ImportInvoice</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieve and view an import invoice
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.import_invoice.v_1.get(invoice_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**invoice_id:** `String` — InvoiceId to be returned
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ImportInvoice::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.import_invoice.v_1.<a href="/lib/candid/import_invoice/v_1/client.rb">update</a>(invoice_id, request) -> Candid::ImportInvoice::V1::Types::ImportInvoice</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update the information on the imported invoice
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.import_invoice.v_1.update(invoice_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**invoice_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::ImportInvoice::V1::Types::ImportInvoiceUpdateRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ImportInvoice::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## InsuranceAdjudications V1
<details><summary><code>client.insurance_adjudications.v_1.<a href="/lib/candid/insurance_adjudications/v_1/client.rb">get</a>(insurance_adjudication_id) -> Candid::InsuranceAdjudications::V1::Types::InsuranceAdjudication</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves a previously created insurance adjudication by its `insurance_adjudication_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.insurance_adjudications.v_1.get(insurance_adjudication_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**insurance_adjudication_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::InsuranceAdjudications::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## InsuranceRefunds V1
<details><summary><code>client.insurance_refunds.v_1.<a href="/lib/candid/insurance_refunds/v_1/client.rb">get_multi</a>() -> Candid::InsuranceRefunds::V1::Types::InsuranceRefundsPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all insurance refunds satisfying the search criteria AND whose organization_id matches
the current organization_id of the authenticated user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.insurance_refunds.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100. The value must be greater than 0 and less than 1000.
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**claim_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::InsuranceRefunds::V1::Types::InsuranceRefundSortField` — Defaults to refund_timestamp
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to descending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::InsuranceRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.insurance_refunds.v_1.<a href="/lib/candid/insurance_refunds/v_1/client.rb">get</a>(insurance_refund_id) -> Candid::InsuranceRefunds::V1::Types::InsuranceRefund</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves a previously created insurance refund by its `insurance_refund_id`.
If the refund does not exist, a `403` will be thrown.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.insurance_refunds.v_1.get(insurance_refund_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**insurance_refund_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::InsuranceRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.insurance_refunds.v_1.<a href="/lib/candid/insurance_refunds/v_1/client.rb">create</a>(request) -> Candid::InsuranceRefunds::V1::Types::InsuranceRefund</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated: insurance refunds should come from the payer's ERA, so that every insurance allocation is linked
to the ERA service payment it records. This endpoint will be removed in a future release.

Creates a new insurance refund record and returns the newly created `InsuranceRefund` object.
The allocations can describe whether the refund is being applied toward a specific service line,
claim, or billing provider.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.insurance_refunds.v_1.create(
  amount_cents: 1,
  allocations: [{
    amount_cents: 1,
    target: {}
  }, {
    amount_cents: 1,
    target: {}
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::InsuranceRefunds::V1::Types::InsuranceRefundCreate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::InsuranceRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.insurance_refunds.v_1.<a href="/lib/candid/insurance_refunds/v_1/client.rb">update</a>(insurance_refund_id, request) -> Candid::InsuranceRefunds::V1::Types::InsuranceRefund</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the patient refund record matching the provided insurance_refund_id. If updating the refund amount,
then the allocations must be appropriately updated as well.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.insurance_refunds.v_1.update(insurance_refund_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**insurance_refund_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**refund_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**refund_note:** `Candid::Financials::Types::NoteUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**refund_reason:** `Candid::Financials::Types::RefundReasonUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::InsuranceRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.insurance_refunds.v_1.<a href="/lib/candid/insurance_refunds/v_1/client.rb">delete</a>(insurance_refund_id) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deprecated: deleting insurance refunds is not supported, and this endpoint will be removed in a future release.

Deletes the insurance refund record matching the provided `insurance_refund_id`.
If the matching record's organization_id does not match the authenticated user's
current organization_id, then a response code of `403` will be returned.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.insurance_refunds.v_1.delete(insurance_refund_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**insurance_refund_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::InsuranceRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## MedicationDispense V1
<details><summary><code>client.medication_dispense.v_1.<a href="/lib/candid/medication_dispense/v_1/client.rb">create</a>(request) -> Candid::Encounters::V4::Types::Encounter</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.medication_dispense.v_1.create(
  medication_dispense_external_id: "medication_dispense_external_id",
  patient_external_id: "patient_external_id",
  procedure_code: "procedure_code",
  quantity: "quantity",
  units: "MJ",
  date_of_service: "2023-01-15"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::MedicationDispense::V1::Types::MedicationDispenseCreate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::MedicationDispense::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## NonInsurancePayerPayments V1
<details><summary><code>client.non_insurance_payer_payments.v_1.<a href="/lib/candid/non_insurance_payer_payments/v_1/client.rb">get_multi</a>() -> Candid::NonInsurancePayerPayments::V1::Types::NonInsurancePayerPaymentsPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all non-insurance payer payments
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payer_payments.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100. The value must be greater than 0 and less than 1000.
    
</dd>
</dl>

<dl>
<dd>

**non_insurance_payer_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**check_number:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**invoice_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::NonInsurancePayerPayments::V1::Types::NonInsurancePayerPaymentSortField` — Defaults to refund_timestamp
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to descending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayerPayments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payer_payments.v_1.<a href="/lib/candid/non_insurance_payer_payments/v_1/client.rb">get</a>(non_insurance_payer_payment_id) -> Candid::NonInsurancePayerPayments::V1::Types::NonInsurancePayerPayment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves a previously created non-insurance payer payment by its `non_insurance_payer_payment_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payer_payments.v_1.get(non_insurance_payer_payment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**non_insurance_payer_payment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayerPayments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payer_payments.v_1.<a href="/lib/candid/non_insurance_payer_payments/v_1/client.rb">create</a>(request) -> Candid::NonInsurancePayerPayments::V1::Types::NonInsurancePayerPayment</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payer_payments.v_1.create(
  non_insurance_payer_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  amount_cents: 1,
  allocations: [{
    amount_cents: 1,
    target: {}
  }, {
    amount_cents: 1,
    target: {}
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::NonInsurancePayerPayments::V1::Types::NonInsurancePayerPaymentCreate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayerPayments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payer_payments.v_1.<a href="/lib/candid/non_insurance_payer_payments/v_1/client.rb">update</a>(non_insurance_payer_payment_id, request) -> Candid::NonInsurancePayerPayments::V1::Types::NonInsurancePayerPayment</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payer_payments.v_1.update(non_insurance_payer_payment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**non_insurance_payer_payment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payment_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payment_note:** `Candid::Financials::Types::NoteUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**invoice_id:** `Candid::Financials::Types::InvoiceUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayerPayments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payer_payments.v_1.<a href="/lib/candid/non_insurance_payer_payments/v_1/client.rb">delete</a>(non_insurance_payer_payment_id) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes the non-insurance payer payment record matching the provided `non_insurance_payer_payment_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payer_payments.v_1.delete(non_insurance_payer_payment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**non_insurance_payer_payment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayerPayments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## NonInsurancePayerRefunds V1
<details><summary><code>client.non_insurance_payer_refunds.v_1.<a href="/lib/candid/non_insurance_payer_refunds/v_1/client.rb">get_multi</a>() -> Candid::NonInsurancePayerRefunds::V1::Types::NonInsurancePayerRefundsPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all non-insurance payer refunds satisfying the search criteria
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payer_refunds.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100. The value must be greater than 0 and less than 1000.
    
</dd>
</dl>

<dl>
<dd>

**non_insurance_payer_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**check_number:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**invoice_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::NonInsurancePayerRefunds::V1::Types::NonInsurancePayerRefundSortField` — Defaults to refund_timestamp
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to descending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayerRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payer_refunds.v_1.<a href="/lib/candid/non_insurance_payer_refunds/v_1/client.rb">get</a>(non_insurance_payer_refund_id) -> Candid::NonInsurancePayerRefunds::V1::Types::NonInsurancePayerRefund</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves a previously created non-insurance payer refund by its `non_insurance_payer_refund_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payer_refunds.v_1.get(non_insurance_payer_refund_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**non_insurance_payer_refund_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayerRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payer_refunds.v_1.<a href="/lib/candid/non_insurance_payer_refunds/v_1/client.rb">create</a>(request) -> Candid::NonInsurancePayerRefunds::V1::Types::NonInsurancePayerRefund</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new non-insurance payer refund record and returns the newly created `NonInsurancePayerRefund` object.
The allocations can describe whether the refund is being applied toward a specific service line,
claim, or billing provider.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payer_refunds.v_1.create(
  non_insurance_payer_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  amount_cents: 1,
  allocations: [{
    amount_cents: 1,
    target: {}
  }, {
    amount_cents: 1,
    target: {}
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::NonInsurancePayerRefunds::V1::Types::NonInsurancePayerRefundCreate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayerRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payer_refunds.v_1.<a href="/lib/candid/non_insurance_payer_refunds/v_1/client.rb">update</a>(non_insurance_payer_refund_id, request) -> Candid::NonInsurancePayerRefunds::V1::Types::NonInsurancePayerRefund</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the non-insurance payer refund record matching the provided non_insurance_payer_refund_id. If updating the refund amount,
then the allocations must be appropriately updated as well.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payer_refunds.v_1.update(non_insurance_payer_refund_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**non_insurance_payer_refund_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**refund_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**refund_note:** `Candid::Financials::Types::NoteUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**refund_reason:** `Candid::Financials::Types::RefundReasonUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**invoice_id:** `Candid::Financials::Types::InvoiceUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayerRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payer_refunds.v_1.<a href="/lib/candid/non_insurance_payer_refunds/v_1/client.rb">delete</a>(non_insurance_payer_refund_id) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes the non-insurance payer refund record matching the provided `non_insurance_payer_refund_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payer_refunds.v_1.delete(non_insurance_payer_refund_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**non_insurance_payer_refund_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayerRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## NonInsurancePayers V1
<details><summary><code>client.non_insurance_payers.v_1.<a href="/lib/candid/non_insurance_payers/v_1/client.rb">create</a>(request) -> Candid::NonInsurancePayers::V1::Types::NonInsurancePayer</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payers.v_1.create(name: "name")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::NonInsurancePayers::V1::Types::CreateNonInsurancePayerRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayers::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payers.v_1.<a href="/lib/candid/non_insurance_payers/v_1/client.rb">toggle_enablement</a>(non_insurance_payer_id, request) -> Candid::NonInsurancePayers::V1::Types::NonInsurancePayer</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payers.v_1.toggle_enablement(
  non_insurance_payer_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  enabled: true
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**non_insurance_payer_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::NonInsurancePayers::V1::Types::ToggleNonInsurancePayerEnablementRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayers::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payers.v_1.<a href="/lib/candid/non_insurance_payers/v_1/client.rb">get_multi</a>() -> Candid::NonInsurancePayers::V1::Types::NonInsurancePayerPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payers.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**category:** `String` — Fuzzy-match category names of non-insurance payers.
    
</dd>
</dl>

<dl>
<dd>

**categories_exact:** `String` 

Filter by one or more categories by name.
When multiple are present, non-insurance payers with any of the specified
categories will be matched.
    
</dd>
</dl>

<dl>
<dd>

**clinical_trial_ids:** `String` 

Filter by one or more clinical trials by their `clinical_trial_id`.
When multiple are present, non-insurance payers with any of the specified
clinical trials will be matched.
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::NonInsurancePayers::V1::Types::NonInsurancePayerSortField` 
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**organization_id:** `String` — Filter to a specific organization's non-insurance payers. If not provided, defaults to the requesting user's organization.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayers::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payers.v_1.<a href="/lib/candid/non_insurance_payers/v_1/client.rb">get_categories</a>() -> Candid::NonInsurancePayers::V1::Types::NonInsurancePayerCategoriesPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a paginated list of all non-insurance payer categories.

Non-insurance payer categories are simply strings and are not stored as a
separate object in Candid. They are created when added to at least one
non-insurance payer's `category` field and are deleted when there are no
longer any non-insurance payers that contain them.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payers.v_1.get_categories
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**search_term:** `String` — Filters categories by fuzzy matching on name.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Limits the maximum number of categories that will be returned. Defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` — The page token to continue paging through a previous request.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayers::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payers.v_1.<a href="/lib/candid/non_insurance_payers/v_1/client.rb">get</a>(non_insurance_payer_id) -> Candid::NonInsurancePayers::V1::Types::NonInsurancePayer</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payers.v_1.get(non_insurance_payer_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**non_insurance_payer_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**organization_id:** `String` — Organization context for cross-org access. If not provided, defaults to the requesting user's organization.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayers::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payers.v_1.<a href="/lib/candid/non_insurance_payers/v_1/client.rb">update</a>(non_insurance_payer_id, request) -> Candid::NonInsurancePayers::V1::Types::NonInsurancePayer</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payers.v_1.update(non_insurance_payer_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**non_insurance_payer_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::NonInsurancePayers::V1::Types::NonInsurancePayerUpdateRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayers::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.non_insurance_payers.v_1.<a href="/lib/candid/non_insurance_payers/v_1/client.rb">delete</a>(non_insurance_payer_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.non_insurance_payers.v_1.delete(non_insurance_payer_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**non_insurance_payer_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::NonInsurancePayers::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## OrganizationProviders V3
<details><summary><code>client.organization_providers.v_3.<a href="/lib/candid/organization_providers/v_3/client.rb">get</a>(organization_provider_id) -> Candid::OrganizationProviders::V3::Types::OrganizationProviderV2</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_providers.v_3.get(organization_provider_id: "965A563A-0285-4910-9569-E3739C0F6EAB")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationProviders::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_providers.v_3.<a href="/lib/candid/organization_providers/v_3/client.rb">get_multi</a>() -> Candid::OrganizationProviders::V3::Types::OrganizationProviderPageV2</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_providers.v_3.get_multi(
  limit: 100,
  search_term: "john",
  npi: "1234567890",
  is_rendering: true,
  is_billing: true,
  page_token: "eyJ0b2tlbiI6IjEiLCJwYWdlX3Rva2VuIjoiMiJ9",
  sort: "provider_name:asc"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Limit the number of results returned. Defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**search_term:** `String` — Filter to a name or a part of a name.
    
</dd>
</dl>

<dl>
<dd>

**npi:** `String` — Filter to a specific NPI.
    
</dd>
</dl>

<dl>
<dd>

**is_rendering:** `Internal::Types::Boolean` — Filter to only rendering providers.
    
</dd>
</dl>

<dl>
<dd>

**is_billing:** `Internal::Types::Boolean` — Filter to only billing providers.
    
</dd>
</dl>

<dl>
<dd>

**organization_provider_ids:** `String` — Filter to the provided organization provider IDs.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` — The page token to continue paging through a previous request.
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::OrganizationProviders::V2::Types::OrganizationProviderSortOptions` — Defaults to PROVIDER_NAME_ASC.
    
</dd>
</dl>

<dl>
<dd>

**organization_id:** `String` — Filter to a specific organization's providers. If not provided, defaults to the requesting user's organization.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationProviders::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_providers.v_3.<a href="/lib/candid/organization_providers/v_3/client.rb">create</a>(request) -> Candid::OrganizationProviders::V3::Types::OrganizationProviderV2</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_providers.v_3.create(
  npi: "npi",
  is_rendering: true,
  is_billing: true,
  provider_type: "INDIVIDUAL",
  license_type: "MD",
  qualifications: [{
    identifier_code: "MCR"
  }, {
    identifier_code: "MCR"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::OrganizationProviders::V3::Types::OrganizationProviderCreateV2` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationProviders::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_providers.v_3.<a href="/lib/candid/organization_providers/v_3/client.rb">update</a>(organization_provider_id, request) -> Candid::OrganizationProviders::V3::Types::OrganizationProviderV2</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_providers.v_3.update(organization_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::OrganizationProviders::V3::Types::OrganizationProviderUpdateV2` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationProviders::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_providers.v_3.<a href="/lib/candid/organization_providers/v_3/client.rb">list_attachments</a>(organization_provider_id) -> Internal::Types::Array[Candid::OrganizationProviders::V3::Types::ProviderAttachment]</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_providers.v_3.list_attachments(organization_provider_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationProviders::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_providers.v_3.<a href="/lib/candid/organization_providers/v_3/client.rb">download_attachment</a>() -> Candid::OrganizationProviders::V3::Types::ProviderAttachmentResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_providers.v_3.download_attachment(attachment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**attachment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationProviders::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_providers.v_3.<a href="/lib/candid/organization_providers/v_3/client.rb">delete_attachment</a>(attachment_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_providers.v_3.delete_attachment(attachment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**attachment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationProviders::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## OrganizationServiceFacilities V2
<details><summary><code>client.organization_service_facilities.v_2.<a href="/lib/candid/organization_service_facilities/v_2/client.rb">get</a>(organization_service_facility_id) -> Candid::OrganizationServiceFacilities::V2::Types::OrganizationServiceFacility</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_service_facilities.v_2.get(organization_service_facility_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_service_facility_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationServiceFacilities::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_service_facilities.v_2.<a href="/lib/candid/organization_service_facilities/v_2/client.rb">get_multi</a>() -> Candid::OrganizationServiceFacilities::V2::Types::OrganizationServiceFacilityPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_service_facilities.v_2.get_multi(
  limit: 100,
  name: "Test Service Facility",
  page_token: "eyJ0b2tlbiI6IjEiLCJwYWdlX3Rva2VuIjoiMiJ9"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Limit the number of results returned. Defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — Filter to a name or a part of a name.
    
</dd>
</dl>

<dl>
<dd>

**organization_service_facility_ids:** `String` — Filter to the provided organization service facility IDs.
    
</dd>
</dl>

<dl>
<dd>

**external_ids:** `String` — Filter by one or more external_ids.
    
</dd>
</dl>

<dl>
<dd>

**place_of_service_code:** `Candid::Commons::Types::FacilityTypeCode` — Filter by Place of Service (POS) code.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` — The page token to continue paging through a previous request.
    
</dd>
</dl>

<dl>
<dd>

**organization_id:** `String` — Filter to a specific organization's service facilities. If not provided, defaults to the requesting user's organization.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationServiceFacilities::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_service_facilities.v_2.<a href="/lib/candid/organization_service_facilities/v_2/client.rb">get_by_external_id</a>(external_id) -> Candid::OrganizationServiceFacilities::V2::Types::OrganizationServiceFacility</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Looks up a single organization service facility by its `external_id` field. This can be useful
for finding service facilities within Candid which are associated with service facilities in
an external system.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_service_facilities.v_2.get_by_external_id(external_id: "external_id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationServiceFacilities::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_service_facilities.v_2.<a href="/lib/candid/organization_service_facilities/v_2/client.rb">create</a>(request) -> Candid::OrganizationServiceFacilities::V2::Types::OrganizationServiceFacility</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_service_facilities.v_2.create(
  name: "Test Service Facility",
  aliases: ["Test Service Facility Alias"],
  description: "Test Service Facility Description",
  status: "active",
  operational_status: "C",
  mode: "instance",
  type: "DX",
  physical_type: "si",
  telecoms: ["555-555-5555"],
  address: {
    address_1: "123 Main St",
    address_2: "Apt 1",
    city: "New York",
    state: "NY",
    zip_code: "10001",
    zip_plus_four_code: "1234"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::OrganizationServiceFacilities::V2::Types::OrganizationServiceFacilityCreate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationServiceFacilities::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_service_facilities.v_2.<a href="/lib/candid/organization_service_facilities/v_2/client.rb">update</a>(organization_service_facility_id, request) -> Candid::OrganizationServiceFacilities::V2::Types::OrganizationServiceFacility</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_service_facilities.v_2.update(
  organization_service_facility_id: "30F55EE6-8C0E-43FC-A7FC-DAC00D5BF569",
  name: "Test Service Facility",
  aliases: ["Test Service Facility Alias"],
  description: "Test Service Facility Description",
  status: "active",
  operational_status: "C",
  mode: "instance",
  type: "DX",
  physical_type: "si",
  telecoms: ["555-555-5555"],
  address: {
    address_1: "123 Main St",
    address_2: "Apt 1",
    city: "New York",
    state: "NY",
    zip_code: "10001",
    zip_plus_four_code: "1234"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_service_facility_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::OrganizationServiceFacilities::V2::Types::OrganizationServiceFacilityUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationServiceFacilities::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organization_service_facilities.v_2.<a href="/lib/candid/organization_service_facilities/v_2/client.rb">delete</a>(organization_service_facility_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organization_service_facilities.v_2.delete(organization_service_facility_id: "30F55EE6-8C0E-43FC-A7FC-DAC00D5BF569")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_service_facility_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::OrganizationServiceFacilities::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PatientAr V1
<details><summary><code>client.patient_ar.v_1.<a href="/lib/candid/patient_ar/v_1/client.rb">list_inventory</a>() -> Candid::PatientAr::V1::Types::ListInventoryPagedResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieve a list of inventory records based on the provided filters. Each inventory record provides the latest invoiceable status of the associated claim.
The response is paginated, and the `page_token` can be used to retrieve subsequent pages. Initial requests should not include `page_token`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_ar.v_1.list_inventory
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**since:** `String` — Timestamp to filter records since, inclusive
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of records to return, default is 100
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientAr::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.patient_ar.v_1.<a href="/lib/candid/patient_ar/v_1/client.rb">itemize</a>(claim_id) -> Candid::PatientAr::V1::Types::InvoiceItemizationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Provides detailed itemization of invoice data for a specific claim.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_ar.v_1.itemize(claim_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**claim_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientAr::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PatientPayments V4
<details><summary><code>client.patient_payments.v_4.<a href="/lib/candid/patient_payments/v_4/client.rb">get_multi</a>() -> Candid::PatientPayments::V4::Types::PatientPaymentsPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all patient payments satisfying the search criteria AND whose organization_id matches
the current organization_id of the authenticated user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_payments.v_4.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100. The value must be greater than 0 and less than 1000.
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**claim_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**unattributed:** `Internal::Types::Boolean` — returns payments with unattributed allocations if set to true
    
</dd>
</dl>

<dl>
<dd>

**invoice_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sources:** `Candid::Financials::Types::PatientTransactionSource` 
    
</dd>
</dl>

<dl>
<dd>

**source_internal_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::PatientPayments::V4::Types::PatientPaymentSortField` — Defaults to payment_timestamp
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to descending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientPayments::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.patient_payments.v_4.<a href="/lib/candid/patient_payments/v_4/client.rb">get</a>(patient_payment_id) -> Candid::PatientPayments::V4::Types::PatientPayment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves a previously created patient payment by its `patient_payment_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_payments.v_4.get(patient_payment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_payment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientPayments::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.patient_payments.v_4.<a href="/lib/candid/patient_payments/v_4/client.rb">create</a>(request) -> Candid::PatientPayments::V4::Types::PatientPayment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new patient payment record and returns the newly created PatientPayment object.
The allocations can describe whether the payment is being applied toward a specific service line,
claim, or billing provider.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_payments.v_4.create(
  amount_cents: 1,
  patient_external_id: "patient_external_id",
  allocations: [{
    amount_cents: 1,
    target: {}
  }, {
    amount_cents: 1,
    target: {}
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**amount_cents:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**payment_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payment_note:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**allocations:** `Internal::Types::Array[Candid::Financials::Types::AllocationCreate]` 
    
</dd>
</dl>

<dl>
<dd>

**invoice:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payment_method_detail:** `Candid::PatientPayments::V4::Types::PaymentMethodDetailCreate` 
    
</dd>
</dl>

<dl>
<dd>

**payment_source:** `Candid::Financials::Types::PatientPaymentCreateSource` 
    
</dd>
</dl>

<dl>
<dd>

**source_internal_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**allocation_restrictions:** `Internal::Types::Array[Candid::Financials::Types::AllocationRestrictionCreate]` 

Optional restrictions constraining which claims this payment's credit can be
auto-allocated to (e.g. billing provider NPI). Restriction (type, value) pairs must be
unique. When omitted, the payment is unrestricted.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientPayments::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.patient_payments.v_4.<a href="/lib/candid/patient_payments/v_4/client.rb">update</a>(patient_payment_id, request) -> Candid::PatientPayments::V4::Types::PatientPayment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the patient payment record matching the provided patient_payment_id.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_payments.v_4.update(patient_payment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_payment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payment_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payment_note:** `Candid::Financials::Types::NoteUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**invoice:** `Candid::Financials::Types::InvoiceUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientPayments::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.patient_payments.v_4.<a href="/lib/candid/patient_payments/v_4/client.rb">delete</a>(patient_payment_id) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes the patient payment record matching the provided patient_payment_id.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_payments.v_4.delete(patient_payment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_payment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientPayments::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PatientRefunds V1
<details><summary><code>client.patient_refunds.v_1.<a href="/lib/candid/patient_refunds/v_1/client.rb">get_multi</a>() -> Candid::PatientRefunds::V1::Types::PatientRefundsPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all patient refunds satisfying the search criteria AND whose organization_id matches
the current organization_id of the authenticated user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_refunds.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100. The value must be greater than 0 and less than 1000.
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**claim_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**unattributed:** `Internal::Types::Boolean` — returns payments with unattributed allocations if set to true
    
</dd>
</dl>

<dl>
<dd>

**invoice_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sources:** `Candid::Financials::Types::PatientTransactionSource` 
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::PatientRefunds::V1::Types::PatientRefundSortField` — Defaults to refund_timestamp
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to descending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.patient_refunds.v_1.<a href="/lib/candid/patient_refunds/v_1/client.rb">get</a>(patient_refund_id) -> Candid::PatientRefunds::V1::Types::PatientRefund</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves a previously created patient refund by its `patient_refund_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_refunds.v_1.get(patient_refund_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_refund_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.patient_refunds.v_1.<a href="/lib/candid/patient_refunds/v_1/client.rb">create</a>(request) -> Candid::PatientRefunds::V1::Types::PatientRefund</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new patient refund record and returns the newly created PatientRefund object.
The allocations can describe whether the refund is being applied toward a specific service line,
claim, or billing provider.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_refunds.v_1.create(
  amount_cents: 1,
  patient_external_id: "patient_external_id",
  allocations: [{
    amount_cents: 1,
    target: {}
  }, {
    amount_cents: 1,
    target: {}
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**amount_cents:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**refund_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**refund_note:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**allocations:** `Internal::Types::Array[Candid::Financials::Types::AllocationCreate]` 
    
</dd>
</dl>

<dl>
<dd>

**invoice:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**refund_reason:** `Candid::Financials::Types::RefundReason` 
    
</dd>
</dl>

<dl>
<dd>

**source_internal_id:** `String` 

The client's own identifier for this refund. When provided by an API client, a retry with the
same source_internal_id returns the original refund instead of creating a duplicate; a retry
with a different amount or patient is rejected with a 409. Voiding a refund frees its
source_internal_id for reuse.
    
</dd>
</dl>

<dl>
<dd>

**allocation_restrictions:** `Internal::Types::Array[Candid::Financials::Types::AllocationRestrictionCreate]` 

Optional restrictions constraining which claims this refund's credit can be
auto-allocated to (e.g. billing provider NPI). Restriction (type, value) pairs must be
unique. When omitted, the refund is unrestricted. Refunds created from an existing
payment inherit that payment's restrictions instead.
    
</dd>
</dl>

<dl>
<dd>

**raise_on_overdraft:** `Internal::Types::Boolean` — If true, the refund will be rejected if it would cause any account to be overdrafted. Defaults to false.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.patient_refunds.v_1.<a href="/lib/candid/patient_refunds/v_1/client.rb">update</a>(patient_refund_id, request) -> Candid::PatientRefunds::V1::Types::PatientRefund</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the patient refund record matching the provided patient_refund_id.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_refunds.v_1.update(patient_refund_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_refund_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**refund_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**refund_note:** `Candid::Financials::Types::NoteUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**invoice:** `Candid::Financials::Types::InvoiceUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**refund_reason:** `Candid::Financials::Types::RefundReasonUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.patient_refunds.v_1.<a href="/lib/candid/patient_refunds/v_1/client.rb">delete</a>(patient_refund_id) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes the patient refund record matching the provided patient_refund_id.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.patient_refunds.v_1.delete(patient_refund_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_refund_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PatientRefunds::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PayerGroups V1
<details><summary><code>client.payer_groups.v_1.<a href="/lib/candid/payer_groups/v_1/client.rb">get_multi</a>() -> Candid::PayerGroups::V1::Types::PayerGroupPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all payer groups matching filter criteria.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payer_groups.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_group_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_plan_group_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_payer_plan_count:** `Integer` — If provided, only returns payer groups that have at least this many active (non-deactivated) payer plans.
    
</dd>
</dl>

<dl>
<dd>

**include_archived:** `Internal::Types::Boolean` — If true, archived payer groups are included in the results. Defaults to false.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100. Cannot exceed 1000.
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to ascending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PayerGroups::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.payer_groups.v_1.<a href="/lib/candid/payer_groups/v_1/client.rb">get</a>(payer_group_id) -> Candid::PayerGroups::V1::Types::PayerGroup</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Return a payer group with a given ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payer_groups.v_1.get(payer_group_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**payer_group_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PayerGroups::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.payer_groups.v_1.<a href="/lib/candid/payer_groups/v_1/client.rb">create</a>(request) -> Candid::PayerGroups::V1::Types::PayerGroup</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a payer group. When `payer_plan_group_ids` is provided, moves those plans into
the new group atomically (same transaction). On any failure the group is not created
and no plans are moved.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payer_groups.v_1.create(name: "name")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PayerGroups::V1::Types::CreatePayerGroupRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PayerGroups::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.payer_groups.v_1.<a href="/lib/candid/payer_groups/v_1/client.rb">update</a>(payer_group_id, request) -> Candid::PayerGroups::V1::Types::PayerGroup</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update the name of a payer group
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payer_groups.v_1.update(
  payer_group_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  name: "name"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**payer_group_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PayerGroups::V1::Types::MutablePayerGroup` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PayerGroups::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.payer_groups.v_1.<a href="/lib/candid/payer_groups/v_1/client.rb">create_payer_plan</a>(payer_group_id, request) -> Candid::PayerPlanGroups::V1::Types::PayerPlanGroup</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a payer plan directly in the given payer group. The payer plan is immediately covered by any
contracts, credentialing, and fee schedules attached to the payer group.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payer_groups.v_1.create_payer_plan(
  payer_group_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  plan_group_name: "plan_group_name",
  payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  plan_type: "09"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**payer_group_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PayerPlanGroups::V1::Types::MutablePayerPlanGroup` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PayerGroups::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PayerPlanGroups V1
<details><summary><code>client.payer_plan_groups.v_1.<a href="/lib/candid/payer_plan_groups/v_1/client.rb">get_multi</a>() -> Candid::PayerPlanGroups::V1::Types::PayerPlanGroupPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all payer plans matching filter criteria.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payer_plan_groups.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**plan_group_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_group_id:** `String` — Filter to payer plans under the provided payer group.
    
</dd>
</dl>

<dl>
<dd>

**payer_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**plan_type:** `Candid::Commons::Types::SourceOfPaymentCode` 
    
</dd>
</dl>

<dl>
<dd>

**is_active:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**payer_plan_group_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100. Cannot exc
    
</dd>
</dl>

<dl>
<dd>

**sort_by_similarity:** `String` 

If this property is passed, the results will be ordered by those that contain a payer_id, payer_name, plan_group_name, or
payer_address most similar to the value passed. This will take precedence over the sort and sort_direction properties. This
will always sort in order of most similar to least similar.
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::PayerPlanGroups::V1::Types::PayerPlanGroupSortField` — Defaults to plan_group_name. If sort_by_similarity is passed, that sort will takes precedence over this property.
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to ascending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**organization_id:** `String` — Filter to a specific organization's payer plans. If not provided, defaults to the requesting user's organization.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PayerPlanGroups::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.payer_plan_groups.v_1.<a href="/lib/candid/payer_plan_groups/v_1/client.rb">get</a>(payer_plan_group_id) -> Candid::PayerPlanGroups::V1::Types::PayerPlanGroup</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Return a payer plan with a given ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payer_plan_groups.v_1.get(payer_plan_group_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**payer_plan_group_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PayerPlanGroups::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.payer_plan_groups.v_1.<a href="/lib/candid/payer_plan_groups/v_1/client.rb">create</a>(request) -> Candid::PayerPlanGroups::V1::Types::PayerPlanGroup</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a payer plan.

Note: If your org does not have access to Payer Plans, you cannot use APIs to create Payer Plans.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payer_plan_groups.v_1.create(
  plan_group_name: "plan_group_name",
  payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  plan_type: "09"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PayerPlanGroups::V1::Types::MutablePayerPlanGroup` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PayerPlanGroups::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.payer_plan_groups.v_1.<a href="/lib/candid/payer_plan_groups/v_1/client.rb">update</a>(payer_plan_group_id, request) -> Candid::PayerPlanGroups::V1::Types::PayerPlanGroup</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update any of the fields on a payer plan.

Note: If your org does not have access to Payer Plans, you cannot use APIs to update Payer Plans.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payer_plan_groups.v_1.update(
  payer_plan_group_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  plan_group_name: "plan_group_name",
  payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  plan_type: "09"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**payer_plan_group_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PayerPlanGroups::V1::Types::MutablePayerPlanGroup` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PayerPlanGroups::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.payer_plan_groups.v_1.<a href="/lib/candid/payer_plan_groups/v_1/client.rb">deactivate</a>(payer_plan_group_id) -> Candid::PayerPlanGroups::V1::Types::PayerPlanGroup</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Marks the payer plan as deactivated.

Note: If your org does not have access to Payer Plans, you cannot use APIs to deactivate Payer Plans.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payer_plan_groups.v_1.deactivate(payer_plan_group_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**payer_plan_group_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PayerPlanGroups::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Payers V3
<details><summary><code>client.payers.v_3.<a href="/lib/candid/payers/v_3/client.rb">get</a>(payer_uuid) -> Candid::Payers::V3::Types::Payer</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payers.v_3.get(payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**payer_uuid:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Payers::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.payers.v_3.<a href="/lib/candid/payers/v_3/client.rb">get_all</a>() -> Candid::Payers::V3::Types::PayerPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payers.v_3.get_all(
  limit: 100,
  search_term: "john",
  page_token: "eyJ0b2tlbiI6IjEiLCJwYWdlX3Rva2VuIjoiMiJ9"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**search_term:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Payers::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Payers V4
<details><summary><code>client.payers.v_4.<a href="/lib/candid/payers/v_4/client.rb">get</a>(payer_uuid) -> Candid::Payers::V4::Types::Payer</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payers.v_4.get(payer_uuid: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**payer_uuid:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Payers::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.payers.v_4.<a href="/lib/candid/payers/v_4/client.rb">get_all</a>() -> Candid::Payers::V4::Types::PayerPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.payers.v_4.get_all
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Maximum number of entities per page, defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**search_term:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Payers::V4::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreServiceRules V1
<details><summary><code>client.pre_service_rules.v_1.<a href="/lib/candid/pre_service_rules/v_1/client.rb">create_encounter_run</a>(request) -> String</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Submit a representation of an encounter to the Candid rules engine. Note that this encounter will not be created in Candid.
Returns a run_id that can be polled via GET /runs/{run_id} to retrieve the results once complete.

Retries:
- 503 Service Unavailable is temporary. Retry with exponential backoff and jitter, wait at least the number of seconds in the Retry-After header, and send the same idempotency_key so the retry is deduplicated. Stop after 5 attempts.
- 422 Unprocessable Entity means the request is invalid. Resending it unchanged returns the same error; fix the request first.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_service_rules.v_1.create_encounter_run(
  entity: {
    external_id: "enc-123",
    patient_authorized_release: true,
    benefits_assigned_to_provider: true,
    provider_accepts_assignment: true,
    responsible_party: "INSURANCE_PAY",
    submission_expectation: "TARGET_PROFESSIONAL",
    date_of_service: "2026-10-15",
    patient: {
      external_id: "p-456",
      first_name: "Jane",
      last_name: "Doe",
      gender: "female",
      date_of_birth: "1960-01-01",
      address: {
        address_1: "1 Main St",
        city: "Fairfax",
        state: "VA",
        zip_code: "22031"
      }
    },
    rendering_provider: {
      first_name: "Ada",
      last_name: "Lovelace",
      npi: "1234567893"
    },
    billing_provider: {
      npi: "1558375857",
      tax_id: "202265068",
      organization_name: "Example Clinic",
      address: {
        address_1: "1 Main St",
        city: "Fairfax",
        state: "VA",
        zip_code: "22031",
        zip_plus_four_code: "4634"
      }
    },
    subscriber_primary: {
      first_name: "Jane",
      last_name: "Doe",
      gender: "female",
      patient_relationship_to_subscriber_code: "18",
      insurance_card: {
        member_id: "123456789",
        payer_name: "Example Payer",
        payer_id: "12345"
      }
    },
    health_care_code_information: {
      principal_diagnosis: {
        primary_diagnosis_code: "Z01.411",
        principal_diagnosis_code_qualifier: "ABK"
      }
    },
    service_lines: [{
      procedure_code: "99213",
      quantity: "1",
      units: "UN",
      charge_amount_cents: 20600,
      diagnosis_pointers: [0]
    }]
  },
  pipeline_id: "pre-service-claim-athena",
  enabled_rule_ids: [],
  disabled_rule_ids: [],
  idempotency_key: "enc-123-run-1"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**entity:** `Candid::PreServiceRules::V1::Types::PreServiceEncounterCreate` — The encounter to evaluate against the rules engine.
    
</dd>
</dl>

<dl>
<dd>

**pipeline_id:** `String` — Identifies the set of rules to run against the encounter.
    
</dd>
</dl>

<dl>
<dd>

**enabled_rule_ids:** `Internal::Types::Array[String]` — IDs of disabled rules to force-enable for this run (e.g. for testing new rules).
    
</dd>
</dl>

<dl>
<dd>

**disabled_rule_ids:** `Internal::Types::Array[String]` — IDs of enabled rules to force-disable for this run (e.g., to "override" or skip certain rules).
    
</dd>
</dl>

<dl>
<dd>

**idempotency_key:** `String` — Prevents multiple rule runs from being dispatched in response to duplicate requests. A request whose key matches a completed run returns that run, and one that matches a run still in progress returns a 409 with a Retry-After header. If the earlier run failed, the request runs again and returns a new run ID. Reusing a key with a different request body returns a 422.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreServiceRules::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_service_rules.v_1.<a href="/lib/candid/pre_service_rules/v_1/client.rb">get_run</a>(run_id) -> Candid::PreServiceRules::V1::Types::PreServiceRun</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieve the result of a pre-service run. This endpoint supports long-polling.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_service_rules.v_1.get_run(run_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**run_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**include_initial_entity_state:** `Internal::Types::Boolean` — If true, the run result includes the entity exactly as it was submitted. Default = False
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreServiceRules::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_service_rules.v_1.<a href="/lib/candid/pre_service_rules/v_1/client.rb">get_pipelines</a>() -> Internal::Types::Array[Candid::PreServiceRules::V1::Types::PreServicePipelineSummary]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List the pre-service pipelines available to the authenticated organization.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_service_rules.v_1.get_pipelines
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Candid::PreServiceRules::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ServiceLines V2
<details><summary><code>client.service_lines.v_2.<a href="/lib/candid/service_lines/v_2/client.rb">create</a>(request) -> Candid::ServiceLines::V2::Types::ServiceLine</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.service_lines.v_2.create(
  procedure_code: "procedure_code",
  quantity: "quantity",
  units: "MJ",
  claim_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::ServiceLines::V2::Types::ServiceLineCreateStandalone` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ServiceLines::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.service_lines.v_2.<a href="/lib/candid/service_lines/v_2/client.rb">create_universal</a>(request) -> Candid::ServiceLines::V2::Types::ServiceLine</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.service_lines.v_2.create_universal(
  quantity: "quantity",
  units: "MJ",
  claim_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::ServiceLines::V2::Types::UniversalServiceLineCreateStandalone` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ServiceLines::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.service_lines.v_2.<a href="/lib/candid/service_lines/v_2/client.rb">update_universal</a>(service_line_id, request) -> Candid::ServiceLines::V2::Types::ServiceLine</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.service_lines.v_2.update_universal(service_line_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::ServiceLines::V2::Types::UniversalServiceLineUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ServiceLines::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.service_lines.v_2.<a href="/lib/candid/service_lines/v_2/client.rb">update</a>(service_line_id, request) -> Candid::ServiceLines::V2::Types::ServiceLine</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.service_lines.v_2.update(service_line_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::ServiceLines::V2::Types::ServiceLineUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ServiceLines::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.service_lines.v_2.<a href="/lib/candid/service_lines/v_2/client.rb">delete</a>(service_line_id) -> </code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.service_lines.v_2.delete(service_line_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::ServiceLines::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Superbills V1
<details><summary><code>client.superbills.v_1.<a href="/lib/candid/superbills/v_1/client.rb">create_superbill</a>(request) -> Candid::Superbills::V1::Types::SuperbillResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.superbills.v_1.create_superbill(
  patient_external_id: "patient_external_id",
  date_range_min: "2023-01-15",
  date_range_max: "2023-01-15"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_external_id:** `String` — Empty string not allowed
    
</dd>
</dl>

<dl>
<dd>

**date_range_min:** `String` — Minimum (inclusive) date selected for the superbill
    
</dd>
</dl>

<dl>
<dd>

**date_range_max:** `String` — Maximum (inclusive) date selected for the superbill
    
</dd>
</dl>

<dl>
<dd>

**pay_to_address:** `Candid::Commons::Types::StreetAddressShortZip` — Address that will be displayed on the superbill as the 'Pay to' Address. If not provided this value will be set from available encounter data.
    
</dd>
</dl>

<dl>
<dd>

**output_format:** `Candid::Superbills::V1::Types::SuperbillOutputFormat` — Output format for the superbill. Defaults to DOCX if not specified.
    
</dd>
</dl>

<dl>
<dd>

**include_merged_patient_data:** `Internal::Types::Boolean` — If true will include claims from any alternative patients the given patient_external_id has.
    
</dd>
</dl>

<dl>
<dd>

**include_unfinalized_claim_financials:** `Internal::Types::Boolean` — If true, adjustment, insurance paid, patient responsibility, and balance amounts are shown for claims that are not yet finalized, reflecting their current state. These amounts may change as remaining payers adjudicate. Defaults to false, which shows these amounts only for finalized claims.
    
</dd>
</dl>

<dl>
<dd>

**include_transaction_detail:** `Internal::Types::Boolean` — If true, each claim is followed by an itemized list of the payments and adjustments posted to it, in order by post date. Voided, reverted, and payer-reversed transactions are omitted. Only applies to claims whose financial amounts are shown (see include_unfinalized_claim_financials). Defaults to false.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Superbills::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Tasks V3
<details><summary><code>client.tasks.v_3.<a href="/lib/candid/tasks/v_3/client.rb">get_actions</a>(task_id) -> Candid::Tasks::V3::Types::TaskActions</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.v_3.get_actions(task_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Tasks::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tasks.v_3.<a href="/lib/candid/tasks/v_3/client.rb">get_multi</a>() -> Candid::Tasks::V3::Types::TaskPage</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.v_3.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**status:** `Candid::Tasks::Commons::Types::TaskStatus` 
    
</dd>
</dl>

<dl>
<dd>

**statuses:** `String` — Only return tasks with a status that matches one in this comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**task_type:** `Candid::Tasks::Commons::Types::TaskType` 
    
</dd>
</dl>

<dl>
<dd>

**task_types:** `String` — Only return tasks with a task_type that matches one in this comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**categories:** `String` — Only return tasks with categories that match one in this comma-separated list.
    
</dd>
</dl>

<dl>
<dd>

**updated_since:** `String` — Only return tasks updated on or after this date-time
    
</dd>
</dl>

<dl>
<dd>

**encounter_id:** `String` — Only return tasks associated with this encounter
    
</dd>
</dl>

<dl>
<dd>

**search_term:** `String` — Query tasks by encounter_id, claim_id, task_id, or external_id
    
</dd>
</dl>

<dl>
<dd>

**assigned_to_id:** `String` — Only return tasks assigned to this user
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_min:** `String` — The minimum date of service for the linked encounter
    
</dd>
</dl>

<dl>
<dd>

**date_of_service_max:** `String` — The maximum date of service for the linked encounter
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_npi:** `String` — The NPI of the billing provider associated with the task's claim
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::Tasks::V3::Types::TaskSortOptions` — Defaults to updated_at:desc
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Tasks::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tasks.v_3.<a href="/lib/candid/tasks/v_3/client.rb">get</a>(task_id) -> Candid::Tasks::V3::Types::Task</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.v_3.get(task_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Tasks::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tasks.v_3.<a href="/lib/candid/tasks/v_3/client.rb">create</a>(request) -> Candid::Tasks::V3::Types::Task</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.v_3.create(
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  task_type: "CUSTOMER_DATA_REQUEST",
  description: "description",
  work_queue_id: "work_queue_id"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::Tasks::V3::Types::TaskCreateV3` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Tasks::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tasks.v_3.<a href="/lib/candid/tasks/v_3/client.rb">update</a>(task_id, request) -> Candid::Tasks::V3::Types::Task</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.v_3.update(task_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::Tasks::V3::Types::TaskUpdateV3` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Tasks::V3::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Users V2
<details><summary><code>client.users.v_2.<a href="/lib/candid/users/v_2/client.rb">create_m_2_m_user_v_2</a>(request) -> Candid::Users::V2::Types::M2MUserResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Provisions a machine-to-machine (M2M) API user. Requires `organization_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.v_2.create_m_2_m_user_v_2(
  name: "name",
  organization_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::Users::V2::Types::M2MUserCreateV2` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Users::V2::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Views Dynamic V1
<details><summary><code>client.views.dynamic.v_1.<a href="/lib/candid/views/dynamic/v_1/client.rb">resolve</a>(claim_dynamic_view_id, request) -> Candid::EncounterSummaries::V1::Types::EncounterSummaryPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Resolves a dynamic view to the EncounterSummaries currently present in this view.
Body parameters can include sorting controls.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.views.dynamic.v_1.resolve(claim_dynamic_view_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**claim_dynamic_view_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Views::Dynamic::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## WriteOffs V1
<details><summary><code>client.write_offs.v_1.<a href="/lib/candid/write_offs/v_1/client.rb">get_multi</a>() -> Candid::WriteOffs::V1::Types::WriteOffsPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all write-offs satisfying the search criteria.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.write_offs.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100. The value must be greater than 0 and less than 1000.
    
</dd>
</dl>

<dl>
<dd>

**patient_external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_uuid:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**service_line_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**claim_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**billing_provider_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sort:** `Candid::WriteOffs::V1::Types::WriteOffSortField` — Defaults to write_off_timestamp
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::Commons::Types::SortDirection` — Sort direction. Defaults to descending order if not provided.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**account_types:** `Candid::Financials::Types::AccountType` — Filters the returned values to include only the provided account types.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::WriteOffs::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.write_offs.v_1.<a href="/lib/candid/write_offs/v_1/client.rb">get</a>(write_off_id) -> Candid::WriteOffs::V1::Types::WriteOff</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Retrieves a previously created write off by its `write_off_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.write_offs.v_1.get(write_off_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**write_off_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::WriteOffs::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.write_offs.v_1.<a href="/lib/candid/write_offs/v_1/client.rb">create</a>(request) -> Candid::WriteOffs::V1::Types::CreateWriteOffsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates one or many write-offs applied toward a specific service line,
claim, or billing provider.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.write_offs.v_1.create(write_offs: [])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**write_offs:** `Internal::Types::Array[Candid::WriteOffs::V1::Types::WriteOffCreate]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::WriteOffs::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.write_offs.v_1.<a href="/lib/candid/write_offs/v_1/client.rb">revert</a>(write_off_id) -> Candid::WriteOffs::V1::Types::WriteOff</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Reverts a write off given a `write_off_id`.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.write_offs.v_1.revert(write_off_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**write_off_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::WriteOffs::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.write_offs.v_1.<a href="/lib/candid/write_offs/v_1/client.rb">revert_insurance_balance_adjustment</a>(adjustment_id) -> Candid::WriteOffs::V1::Types::WriteOff</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Reverts an Insurance Balance Adjustment given an `adjustment_id`
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.write_offs.v_1.revert_insurance_balance_adjustment(adjustment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**adjustment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::WriteOffs::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.write_offs.v_1.<a href="/lib/candid/write_offs/v_1/client.rb">revert_era_originated_insurance_balance_adjustment</a>(adjustment_id) -> String</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Reverts an ERA-originated Insurance Balance Adjustment given an `adjustment_id`
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.write_offs.v_1.revert_era_originated_insurance_balance_adjustment(adjustment_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**adjustment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::WriteOffs::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter Appointments V1
<details><summary><code>client.pre_encounter.appointments.v_1.<a href="/lib/candid/pre_encounter/appointments/v_1/client.rb">create</a>(request) -> Candid::PreEncounter::Appointments::V1::Types::Appointment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Adds an appointment.  VersionConflictError is returned when the placer_appointment_id is already in use.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.appointments.v_1.create(
  patient_id: "patient_id",
  start_timestamp: "2024-01-15T09:30:00Z",
  service_duration: 1,
  services: [{}, {}]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::Appointments::V1::Types::MutableAppointment` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Appointments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.appointments.v_1.<a href="/lib/candid/pre_encounter/appointments/v_1/client.rb">get_visits</a>() -> Candid::PreEncounter::Appointments::V1::Types::VisitsPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets all Visits within a given time range. The return list is ordered by start_time ascending.

**IMPORTANT:** This endpoint requires a date filter on `appointment.startTimestamp` to ensure acceptable query performance.
Without date filtering, the query can take 50+ seconds on large datasets due to grouping and aggregation operations.

Example filters:
- `appointment.startTimestamp|gt|2024-01-01` - appointments after January 1, 2024
- `appointment.startTimestamp|eq|2024-12-08` - appointments on December 8, 2024
- `appointment.startTimestamp|lt|2024-12-31` - appointments before December 31, 2024

You can combine the date filter with other filters using commas:
- `appointment.startTimestamp|gt|2024-01-01,appointment.status|eq|PENDING`
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.appointments.v_1.get_visits
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**sort_field:** `String` — Defaults to appointment.start_time.
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::PreEncounter::Common::Types::SortDirection` — Defaults to ascending.
    
</dd>
</dl>

<dl>
<dd>

**filters:** `String` 

**Required:** Must include a date filter on appointment.startTimestamp (using gt, lt, or eq operators).
Example: appointment.startTimestamp|gt|2024-01-01
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Appointments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.appointments.v_1.<a href="/lib/candid/pre_encounter/appointments/v_1/client.rb">get_counts</a>() -> Candid::PreEncounter::Appointments::V1::Types::CountsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets aggregate counts for the visits matching the given filters.

The counts respect all provided filters but are independent of pagination, so this can be fetched
once when filters change instead of on every page of `get_visits`.

**IMPORTANT:** Like `get_visits`, this endpoint requires a date filter on `appointment.startTimestamp`
to ensure acceptable query performance.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.appointments.v_1.get_counts
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**filters:** `String` 

**Required:** Must include a date filter on appointment.startTimestamp (using gt, lt, or eq operators).
Example: appointment.startTimestamp|gt|2024-01-01
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Appointments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.appointments.v_1.<a href="/lib/candid/pre_encounter/appointments/v_1/client.rb">get</a>(id) -> Candid::PreEncounter::Appointments::V1::Types::Appointment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets an appointment.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.appointments.v_1.get(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Appointments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.appointments.v_1.<a href="/lib/candid/pre_encounter/appointments/v_1/client.rb">get_history</a>(id) -> Internal::Types::Array[Candid::PreEncounter::Appointments::V1::Types::Appointment]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets an appointment along with it's full history.  The return list is ordered by version ascending.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.appointments.v_1.get_history(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Appointments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.appointments.v_1.<a href="/lib/candid/pre_encounter/appointments/v_1/client.rb">update</a>(id, version, request) -> Candid::PreEncounter::Appointments::V1::Types::Appointment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates an appointment. The path must contain the next version number to prevent race conditions. For example, if the current version of the appointment is n, you will need to send a request to this endpoint with `/{id}/n+1` to update the appointment. Updating historic versions is not supported.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.appointments.v_1.update(
  id: "id",
  version: "version",
  patient_id: "patient_id",
  start_timestamp: "2024-01-15T09:30:00Z",
  service_duration: 1,
  services: [{}, {}]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::Appointments::V1::Types::MutableAppointment` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Appointments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.appointments.v_1.<a href="/lib/candid/pre_encounter/appointments/v_1/client.rb">scan</a>() -> Internal::Types::Array[Candid::PreEncounter::Appointments::V1::Types::Appointment]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Scans up to 100 appointment updates.  The since query parameter is inclusive, and the result list is ordered by updatedAt ascending.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.appointments.v_1.scan(since: "2024-01-15T09:30:00Z")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**since:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Appointments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.appointments.v_1.<a href="/lib/candid/pre_encounter/appointments/v_1/client.rb">deactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets an appointment as deactivated.  The path must contain the most recent version to prevent race conditions.  Deactivating historic versions is not supported. Subsequent updates via PUT to the appointment will "reactivate" the appointment, set the deactivated flag to false, and clear the cancellation reason.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.appointments.v_1.deactivate(
  id: "id",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**cancellation_reason:** `String` — The reason the appointment is being cancelled.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Appointments::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter Coverages V1
<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">create</a>(request) -> Candid::PreEncounter::Coverages::V1::Types::Coverage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new Coverage. A Coverage provides the high-level identifiers and descriptors of a specific insurance plan for a specific individual - typically the information you can find on an insurance card. Additionally a coverage will include detailed benefits information covered by the specific plan for the individual.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.create(
  status: "ACTIVE",
  subscriber: {
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    biological_sex: "FEMALE"
  },
  relationship: "SELF",
  patient: "patient",
  insurance_plan: {
    member_id: "member_id",
    payer_id: "payer_id",
    payer_name: "payer_name"
  },
  verified: true
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::Coverages::V1::Types::MutableCoverage` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">update</a>(id, version, request) -> Candid::PreEncounter::Coverages::V1::Types::Coverage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a Coverage. The path must contain the next version number to prevent race conditions. For example, if the current version of the coverage is n, you will need to send a request to this endpoint with `/{id}/n+1` to update the coverage. Updating historic versions is not supported.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.update(
  id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  version: "version",
  status: "ACTIVE",
  subscriber: {
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    biological_sex: "FEMALE"
  },
  relationship: "SELF",
  patient: "patient",
  insurance_plan: {
    member_id: "member_id",
    payer_id: "payer_id",
    payer_name: "payer_name"
  },
  verified: true
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::Coverages::V1::Types::MutableCoverage` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">get_multi_paginated</a>() -> Candid::PreEncounter::Coverages::V1::Types::CoveragesPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a page of Coverages based on the search criteria.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.get_multi_paginated
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**payer_plan_group_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Must be between 0 and 1000. Defaults to 100
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">get</a>(id) -> Candid::PreEncounter::Coverages::V1::Types::Coverage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

gets a specific Coverage
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.get(id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">get_history</a>(id) -> Internal::Types::Array[Candid::PreEncounter::Coverages::V1::Types::Coverage]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a coverage's history. Full history is returned if no filters are 
defined. The return list is ordered by version, defaulting to ascending.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.get_history(id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**end_:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**non_auto_updated_coverages_only:** `Internal::Types::Boolean` — If true, only returns coverages that have NOT been auto-updated by the system.
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::PreEncounter::Common::Types::SortDirection` — Defaults to ascending. Sorts by version.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Must be between 0 and 1000. No default.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">get_multi</a>() -> Internal::Types::Array[Candid::PreEncounter::Coverages::V1::Types::Coverage]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a list of Coverages based on the search criteria.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">scan</a>() -> Internal::Types::Array[Candid::PreEncounter::Coverages::V1::Types::Coverage]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Scans up to 100 coverage updates. The since query parameter is inclusive, and the result list is ordered by updatedAt ascending.

**Polling Pattern:**
To continuously poll for updates without gaps:
1. Make your initial request with a `since` timestamp (e.g., `since=2020-01-01T13:00:00.000Z`)
2. The API returns up to 100 coverage records, sorted by `updated_at` ascending
3. Find the `updated_at` value from the last record in the response
4. Use that `updated_at` value as the `since` parameter in your next request
5. Repeat steps 2-4 to ingest updates until you receive an empty list

**Important Notes:**
- The `since` parameter is inclusive, so you may receive the last record from the previous batch again (you can deduplicate by ID and version)
- All coverage records include `updated_at`, `id`, `version`, `deactivated`, and `updating_user` fields for tracking changes
- Timestamps have millisecond resolution for precise ordering
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.scan(since: "2024-01-15T09:30:00Z")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**since:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">batch_update_ppg</a>(ppg_id, request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Finds all coverages associated with the given ppg_id and updates the ppg_fields for each coverage.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.batch_update_ppg(
  ppg_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  payer_plan_group_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  payer_id: "payer_id",
  payer_name: "payer_name",
  plan_type: "09"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ppg_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::Coverages::V1::Types::PayerPlanGroupFields` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">check_eligibility</a>(id, request) -> Candid::PreEncounter::EligibilityChecks::V1::Types::EligibilityCheckMetadata</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Initiates an eligibility check. Returns the metadata of the check if successfully initiated.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.check_eligibility(
  id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  service_code: "1",
  date_of_service: "2023-01-15",
  npi: "npi"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**service_code:** `Candid::PreEncounter::Coverages::V1::Types::ServiceTypeCode` 
    
</dd>
</dl>

<dl>
<dd>

**date_of_service:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**npi:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">get_eligibility</a>(id, check_id) -> Candid::PreEncounter::Coverages::V1::Types::CoverageEligibilityCheckResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets the eligibility of a patient for a specific coverage if successful.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.get_eligibility(
  id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  check_id: "check_id"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**check_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">check_insurance_discovery</a>(request) -> Candid::PreEncounter::EligibilityChecks::V1::Types::InsuranceDiscoveryCheckMetadata</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Initiates an insurance discovery check via patientId. Returns the metadata of the check if successfully initiated.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.check_insurance_discovery(
  patient_id: "patient_id",
  date_of_service: "2023-01-15",
  npi: "npi"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**date_of_service:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**npi:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">check_insurance_discovery_passthrough</a>(request) -> Candid::PreEncounter::EligibilityChecks::V1::Types::InsuranceDiscoveryCheckMetadata</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Initiates an insurance discovery check. Returns the metadata of the check if successfully initiated. We recommend using this API over the eligibilityChecks insurance-discovery API, as it allows long-running discovery requests to complete.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.check_insurance_discovery_passthrough(
  provider: {
    npi: "npi"
  },
  subscriber: {
    first_name: "first_name",
    last_name: "last_name"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::EligibilityChecks::V1::Types::InsuranceDiscoveryRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">get_insurance_discovery_check_metadata</a>() -> Internal::Types::Array[Candid::PreEncounter::EligibilityChecks::V1::Types::InsuranceDiscoveryCheckMetadata]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns insurance discovery check metadata, filterable by patient.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.get_insurance_discovery_check_metadata(patient_id: "patient_id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.coverages.v_1.<a href="/lib/candid/pre_encounter/coverages/v_1/client.rb">get_insurance_discovery</a>(check_id) -> Candid::PreEncounter::EligibilityChecks::V1::Types::AsyncInsuranceDiscoveryCheckResult</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets the insurance discovery of a check id if successful.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.coverages.v_1.get_insurance_discovery(check_id: "check_id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**check_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Coverages::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter EligibilityChecks V1
<details><summary><code>client.pre_encounter.eligibility_checks.v_1.<a href="/lib/candid/pre_encounter/eligibility_checks/v_1/client.rb">post</a>(request) -> Candid::PreEncounter::EligibilityChecks::V1::Types::EligibilityCheck</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sends real-time eligibility checks to payers through Stedi.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.eligibility_checks.v_1.post(
  payer_id: "payer_id",
  provider: {
    npi: "npi"
  },
  subscriber: {
    first_name: "first_name",
    last_name: "last_name"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::EligibilityChecks::V1::Types::EligibilityRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::EligibilityChecks::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.eligibility_checks.v_1.<a href="/lib/candid/pre_encounter/eligibility_checks/v_1/client.rb">batch</a>(request) -> Candid::PreEncounter::EligibilityChecks::V1::Types::BatchEligibilityResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sends a batch of eligibility checks to payers through Stedi.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.eligibility_checks.v_1.batch(request: [{
  payer_id: "payer_id",
  provider: {
    npi: "npi"
  },
  subscriber: {
    first_name: "first_name",
    last_name: "last_name"
  }
}, {
  payer_id: "payer_id",
  provider: {
    npi: "npi"
  },
  subscriber: {
    first_name: "first_name",
    last_name: "last_name"
  }
}])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[Candid::PreEncounter::EligibilityChecks::V1::Types::EligibilityRequest]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::EligibilityChecks::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.eligibility_checks.v_1.<a href="/lib/candid/pre_encounter/eligibility_checks/v_1/client.rb">poll_batch</a>(batch_id) -> Candid::PreEncounter::EligibilityChecks::V1::Types::EligibilityCheckPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Polls the status of a batch eligibility check.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.eligibility_checks.v_1.poll_batch(batch_id: "batch_id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**batch_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::EligibilityChecks::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.eligibility_checks.v_1.<a href="/lib/candid/pre_encounter/eligibility_checks/v_1/client.rb">payer_search</a>() -> Candid::PreEncounter::EligibilityChecks::V1::Types::PayerSearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Searches for payers that match the query parameters.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.eligibility_checks.v_1.payer_search
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page_size:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::EligibilityChecks::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.eligibility_checks.v_1.<a href="/lib/candid/pre_encounter/eligibility_checks/v_1/client.rb">recommendation</a>() -> Internal::Types::Array[Candid::PreEncounter::EligibilityChecks::V1::Types::EligibilityRecommendation]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets recommendation for eligibility checks based on filters. This endpoint will retrieve all the latest eligibility recommendations for each 
eligibility recommendation type for the given filters. If you want to get a specific recommendation type, you can use the `type` query parameter.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.eligibility_checks.v_1.recommendation
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**filters:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::EligibilityChecks::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.eligibility_checks.v_1.<a href="/lib/candid/pre_encounter/eligibility_checks/v_1/client.rb">vote_recommendation</a>(recommendation_id, version, request) -> Candid::PreEncounter::EligibilityChecks::V1::Types::EligibilityRecommendation</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Submit user feedback on an eligibility recommendation. The path must contain the next version number to prevent race conditions. For example, if the current version of the recommendation is n, you will need to send a request to this endpoint with `/{recommendation_id}/{n+1}/vote` to update the vote.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.eligibility_checks.v_1.vote_recommendation(
  recommendation_id: "recommendation_id",
  version: "version",
  user_id: "user_id",
  value: "UPVOTE"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**recommendation_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::EligibilityChecks::V1::Types::Vote` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::EligibilityChecks::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.eligibility_checks.v_1.<a href="/lib/candid/pre_encounter/eligibility_checks/v_1/client.rb">insurance_discovery</a>(request) -> Candid::PreEncounter::EligibilityChecks::V1::Types::InsuranceDiscoveryResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sends an insurance discovery check to find potential coverage matches for a patient through Stedi.
Given patient demographics, this endpoint discovers what insurance coverages exist for the patient.
We recommend using the coverages check_insurance_discovery_passthrough API, as it allows long-running discovery requests to complete.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.eligibility_checks.v_1.insurance_discovery(
  provider: {
    npi: "npi"
  },
  subscriber: {
    first_name: "first_name",
    last_name: "last_name"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::EligibilityChecks::V1::Types::InsuranceDiscoveryRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::EligibilityChecks::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.eligibility_checks.v_1.<a href="/lib/candid/pre_encounter/eligibility_checks/v_1/client.rb">coordination_of_benefits</a>(request) -> Candid::PreEncounter::EligibilityChecks::V1::Types::CoordinationOfBenefitsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sends a coordination of benefits check through Stedi to determine whether a patient has
coverage overlap across multiple payers and, if so, which payer is primary.
Medicare and Medicare Advantage plans are not supported.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.eligibility_checks.v_1.coordination_of_benefits(
  trading_partner_service_id: "trading_partner_service_id",
  provider: {
    npi: "npi"
  },
  subscriber: {
    first_name: "first_name",
    last_name: "last_name",
    date_of_birth: "date_of_birth"
  },
  encounter: {}
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::EligibilityChecks::V1::Types::CoordinationOfBenefitsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::EligibilityChecks::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.eligibility_checks.v_1.<a href="/lib/candid/pre_encounter/eligibility_checks/v_1/client.rb">mbi_lookup</a>(request) -> Candid::PreEncounter::EligibilityChecks::V1::Types::MbiLookupResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Looks up a patient's Medicare Beneficiary Identifier (MBI) from demographics via a 270/271
sent to one of Stedi's dedicated MBI lookup payer IDs. Requires enrollment with Stedi for
the payer ID used (MBILU with SSN, MBILUNOSSN without) before real lookups will succeed.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.eligibility_checks.v_1.mbi_lookup(
  provider: {
    npi: "npi"
  },
  subscriber: {
    first_name: "first_name",
    last_name: "last_name",
    date_of_birth: "date_of_birth"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::EligibilityChecks::V1::Types::MbiLookupRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::EligibilityChecks::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter Images V1
<details><summary><code>client.pre_encounter.images.v_1.<a href="/lib/candid/pre_encounter/images/v_1/client.rb">create</a>(request) -> Candid::PreEncounter::Images::V1::Types::Image</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Adds an image.  VersionConflictError is returned if a front or back of this coverage already exists.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.images.v_1.create(
  file_name: "file_name",
  display_name: "display_name",
  file_type: "file_type",
  status: "PENDING"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::Images::V1::Types::MutableImage` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Images::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.images.v_1.<a href="/lib/candid/pre_encounter/images/v_1/client.rb">get</a>(id) -> Candid::PreEncounter::Images::V1::Types::Image</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets an image by imageId.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.images.v_1.get(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Images::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.images.v_1.<a href="/lib/candid/pre_encounter/images/v_1/client.rb">update</a>(id, version, request) -> Candid::PreEncounter::Images::V1::Types::Image</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates an Image.  The path must contain the most recent version to prevent races.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.images.v_1.update(
  id: "id",
  version: "version",
  file_name: "file_name",
  display_name: "display_name",
  file_type: "file_type",
  status: "PENDING"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::Images::V1::Types::MutableImage` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Images::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.images.v_1.<a href="/lib/candid/pre_encounter/images/v_1/client.rb">deactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets an Image as deactivated.  The path must contain the most recent version to prevent races.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.images.v_1.deactivate(
  id: "id",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Images::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.images.v_1.<a href="/lib/candid/pre_encounter/images/v_1/client.rb">get_multi</a>() -> Internal::Types::Array[Candid::PreEncounter::Images::V1::Types::Image]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Searches for images that match the query parameters.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.images.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**patient_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**coverage_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**file_type:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**patient_notes:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sort_field:** `Candid::PreEncounter::Images::V1::Types::ImageSortField` — The field to order by. Defaults to updatedAt.
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::PreEncounter::Common::Types::SortDirection` — The direction to order by. Defaults to desc.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Images::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter Lists V1
<details><summary><code>client.pre_encounter.lists.v_1.<a href="/lib/candid/pre_encounter/lists/v_1/client.rb">get_patient_list</a>() -> Candid::PreEncounter::Lists::V1::Types::PatientListPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets patients with dependent objects for patients that match the query parameters.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.lists.v_1.get_patient_list
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**sort_field:** `String` — Defaults to patient.updatedAt.
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::PreEncounter::Common::Types::SortDirection` — Defaults to ascending.
    
</dd>
</dl>

<dl>
<dd>

**filters:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**include_deactivated:** `Internal::Types::Boolean` — If true, includes deactivated patients in the results. Defaults to false.
    
</dd>
</dl>

<dl>
<dd>

**redirect_to_primary:** `Internal::Types::Boolean` — If true, and filtering by mrn equals, then only return the primary version of the patient requested
    
</dd>
</dl>

<dl>
<dd>

**hide_alternatives:** `Internal::Types::Boolean` — If true, then do not show alternative patients
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Lists::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.lists.v_1.<a href="/lib/candid/pre_encounter/lists/v_1/client.rb">get_appointment_list</a>() -> Candid::PreEncounter::Lists::V1::Types::AppointmentListPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Searches for appointments that match the query parameters.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.lists.v_1.get_appointment_list
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**sort_field:** `String` — Defaults to appointment.startTimestamp.
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::PreEncounter::Common::Types::SortDirection` — Defaults to asc.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Defaults to 100.
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**filters:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**include_deactivated:** `Internal::Types::Boolean` — If true, includes deactivated appointments in the results. Defaults to false.
    
</dd>
</dl>

<dl>
<dd>

**include_merged_patient_data:** `Internal::Types::Boolean` — If true and a patient id is specified, then also include appointments from any alternative patients that are merged into this patient. Defaults to false.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Lists::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter MetadataSchemas V1
<details><summary><code>client.pre_encounter.metadata_schemas.v_1.<a href="/lib/candid/pre_encounter/metadata_schemas/v_1/client.rb">get</a>(id) -> Candid::PreEncounter::MetadataSchemas::V1::Types::MetadataSchema</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a custom metadata schema by MetadataSchemaId.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.metadata_schemas.v_1.get(id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::MetadataSchemas::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.metadata_schemas.v_1.<a href="/lib/candid/pre_encounter/metadata_schemas/v_1/client.rb">get_all</a>() -> Candid::PreEncounter::MetadataSchemas::V1::Types::MetadataSchemaPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets all custom metadata schemas for the organization, ordered by name. Defaults to page size of 100.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.metadata_schemas.v_1.get_all
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**filters:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::MetadataSchemas::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.metadata_schemas.v_1.<a href="/lib/candid/pre_encounter/metadata_schemas/v_1/client.rb">create</a>(request) -> Candid::PreEncounter::MetadataSchemas::V1::Types::MetadataSchema</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new custom metadata schema. Schema names must be unique within an organization.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.metadata_schemas.v_1.create(
  name: "name",
  fields: [{
    key: "key",
    type: "STRING"
  }, {
    key: "key",
    type: "STRING"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::MetadataSchemas::V1::Types::MutableMetadataSchema` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::MetadataSchemas::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.metadata_schemas.v_1.<a href="/lib/candid/pre_encounter/metadata_schemas/v_1/client.rb">update</a>(id, version, request) -> Candid::PreEncounter::MetadataSchemas::V1::Types::MetadataSchema</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a custom metadata schema. Updates are additive only: new fields may be added but existing fields may not be removed or have their type changed, and ENUM field value lists may be extended but not shrunk. The path must contain the most recent version to prevent races.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.metadata_schemas.v_1.update(
  id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  version: "version",
  name: "name",
  fields: [{
    key: "key",
    type: "STRING"
  }, {
    key: "key",
    type: "STRING"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::MetadataSchemas::V1::Types::MutableMetadataSchema` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::MetadataSchemas::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.metadata_schemas.v_1.<a href="/lib/candid/pre_encounter/metadata_schemas/v_1/client.rb">deactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets a custom metadata schema as deactivated. The path must contain the most recent version to prevent races.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.metadata_schemas.v_1.deactivate(
  id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::MetadataSchemas::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.metadata_schemas.v_1.<a href="/lib/candid/pre_encounter/metadata_schemas/v_1/client.rb">reactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Removes the deactivated flag for a custom metadata schema. The path must contain the most recent version to prevent races.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.metadata_schemas.v_1.reactivate(
  id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::MetadataSchemas::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter Notes V1
<details><summary><code>client.pre_encounter.notes.v_1.<a href="/lib/candid/pre_encounter/notes/v_1/client.rb">get</a>(id) -> Candid::PreEncounter::Notes::V1::Types::Note</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a note by NoteId.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.notes.v_1.get(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Notes::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.notes.v_1.<a href="/lib/candid/pre_encounter/notes/v_1/client.rb">create</a>(request) -> Candid::PreEncounter::Notes::V1::Types::Note</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Adds a new note.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.notes.v_1.create(value: "value")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::Notes::V1::Types::MutableNote` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Notes::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.notes.v_1.<a href="/lib/candid/pre_encounter/notes/v_1/client.rb">update</a>(id, version, request) -> Candid::PreEncounter::Notes::V1::Types::Note</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a note. The path must contain the most recent version to prevent races.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.notes.v_1.update(
  id: "id",
  version: "version",
  value: "value"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::Notes::V1::Types::MutableNote` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Notes::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.notes.v_1.<a href="/lib/candid/pre_encounter/notes/v_1/client.rb">deactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets a note as deactivated.  The path must contain the most recent version to prevent races.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.notes.v_1.deactivate(
  id: "id",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Notes::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter OrganizationExternalProviders V1
<details><summary><code>client.pre_encounter.organization_external_providers.v_1.<a href="/lib/candid/pre_encounter/organization_external_providers/v_1/client.rb">get</a>(id) -> Candid::PreEncounter::OrganizationExternalProviders::V1::Types::OrganizationExternalProvider</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets an organization external provider by ID.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.organization_external_providers.v_1.get(id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::OrganizationExternalProviders::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.organization_external_providers.v_1.<a href="/lib/candid/pre_encounter/organization_external_providers/v_1/client.rb">get_multi</a>() -> Candid::PreEncounter::OrganizationExternalProviders::V1::Types::OrganizationExternalProviderPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Searches for organization external providers that match the query parameters.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.organization_external_providers.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sort_field:** `String` — Defaults to name.family.
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::PreEncounter::Common::Types::SortDirection` — Defaults to ascending.
    
</dd>
</dl>

<dl>
<dd>

**npi:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**type:** `Candid::PreEncounter::OrganizationExternalProviders::V1::Types::OrganizationExternalProviderType` 
    
</dd>
</dl>

<dl>
<dd>

**first_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**last_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::OrganizationExternalProviders::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.organization_external_providers.v_1.<a href="/lib/candid/pre_encounter/organization_external_providers/v_1/client.rb">create</a>(request) -> Candid::PreEncounter::OrganizationExternalProviders::V1::Types::OrganizationExternalProvider</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new organization external provider. BadRequestError is returned when the NPI is already in use.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.organization_external_providers.v_1.create(
  name: {
    family: "family",
    given: %w[given given],
    use: "USUAL"
  },
  types: %w[REFERRING REFERRING]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::OrganizationExternalProviders::V1::Types::MutableOrganizationExternalProvider` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::OrganizationExternalProviders::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.organization_external_providers.v_1.<a href="/lib/candid/pre_encounter/organization_external_providers/v_1/client.rb">update</a>(id, version, request) -> Candid::PreEncounter::OrganizationExternalProviders::V1::Types::OrganizationExternalProvider</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates an organization external provider. The path must contain the next version number to prevent race conditions. For example, if the current version of the provider is n, you will need to send a request to this endpoint with `/{id}/n+1` to update the provider. Updating historic versions is not supported. BadRequestError is returned when the NPI is already in use by another provider.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.organization_external_providers.v_1.update(
  id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  version: "version",
  name: {
    family: "family",
    given: %w[given given],
    use: "USUAL"
  },
  types: %w[REFERRING REFERRING]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::OrganizationExternalProviders::V1::Types::MutableOrganizationExternalProvider` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::OrganizationExternalProviders::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.organization_external_providers.v_1.<a href="/lib/candid/pre_encounter/organization_external_providers/v_1/client.rb">deactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets an organization external provider as deactivated. The path must contain the most recent version plus 1 to prevent race conditions. Deactivating historic versions is not supported.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.organization_external_providers.v_1.deactivate(
  id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::OrganizationExternalProviders::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.organization_external_providers.v_1.<a href="/lib/candid/pre_encounter/organization_external_providers/v_1/client.rb">reactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Removes the deactivated flag for an organization external provider. The path must contain the most recent version plus 1 to prevent race conditions. Reactivating historic versions is not supported. BadRequestError is returned when the NPI is already in use by another active provider.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.organization_external_providers.v_1.reactivate(
  id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::OrganizationExternalProviders::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.organization_external_providers.v_1.<a href="/lib/candid/pre_encounter/organization_external_providers/v_1/client.rb">scan</a>() -> Internal::Types::Array[Candid::PreEncounter::OrganizationExternalProviders::V1::Types::OrganizationExternalProvider]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Scans up to 1000 organization external provider updates. The since query parameter is inclusive, and the result list is ordered by updatedAt ascending.

**Polling Pattern:**
To continuously poll for updates without gaps:
1. Make your initial request with a `since` timestamp (e.g., `since=2020-01-01T13:00:00.000Z`)
2. The API returns 100 by default and up to 1000 records, sorted by `updated_at` ascending
3. Find the `updated_at` value from the last record in the response
4. Use that `updated_at` value as the `since` parameter in your next request
5. Repeat steps 2-4 to ingest updates until you receive an empty list

**Important Notes:**
- The `since` parameter is inclusive, so you may receive the last record from the previous batch again (you can deduplicate by ID and version)
- All records include `updated_at`, `id`, `version`, `deactivated`, and `updating_user` fields for tracking changes
- Timestamps have millisecond resolution for precise ordering
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.organization_external_providers.v_1.scan(since: "2024-01-15T09:30:00Z")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**since:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_results:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::OrganizationExternalProviders::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter PatientMerges V1
<details><summary><code>client.pre_encounter.patient_merges.v_1.<a href="/lib/candid/pre_encounter/patient_merges/v_1/client.rb">create</a>(request) -> Candid::PreEncounter::PatientMerges::V1::Types::PatientMerge</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new patient merge record.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patient_merges.v_1.create(
  alternative_patient_mrn: "alternative_patient_mrn",
  primary_patient_mrn: "primary_patient_mrn"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::PatientMerges::V1::Types::MutablePatientMerge` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::PatientMerges::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patient_merges.v_1.<a href="/lib/candid/pre_encounter/patient_merges/v_1/client.rb">get_status</a>(mrn_or_id) -> Candid::PreEncounter::PatientMerges::V1::Types::PatientMergeStatus</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets the merge status for a patient by patient ID or mrn. If the provided value is a valid UUID, it will be treated as a patient ID. Otherwise, it will be treated as an MRN.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patient_merges.v_1.get_status(mrn_or_id: "mrn_or_id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mrn_or_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::PatientMerges::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patient_merges.v_1.<a href="/lib/candid/pre_encounter/patient_merges/v_1/client.rb">get_all_by_mrn</a>(mrn) -> Internal::Types::Array[Candid::PreEncounter::PatientMerges::V1::Types::PatientMerge]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets all patient merge records that have the given mrn.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patient_merges.v_1.get_all_by_mrn(mrn: "mrn")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mrn:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::PatientMerges::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patient_merges.v_1.<a href="/lib/candid/pre_encounter/patient_merges/v_1/client.rb">deactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deactivates a patient merge record. Path must contain next version.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patient_merges.v_1.deactivate(
  id: "id",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::PatientMerges::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patient_merges.v_1.<a href="/lib/candid/pre_encounter/patient_merges/v_1/client.rb">scan</a>() -> Internal::Types::Array[Candid::PreEncounter::PatientMerges::V1::Types::PatientMerge]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Scans up to 1000 patient merge updates. The since query parameter is inclusive, and the result list is ordered by updatedAt ascending.

**Polling Pattern:**
To continuously poll for updates without gaps:
1. Make your initial request with a `since` timestamp (e.g., `since=2020-01-01T13:00:00.000Z`)
2. The API returns 100 by default and up to 1000 patient merge records, sorted by `updated_at` ascending
3. Find the `updated_at` value from the last record in the response
4. Use that `updated_at` value as the `since` parameter in your next request
5. Repeat steps 2-4 to ingest updates until you receive an empty list

**Important Notes:**
- The `since` parameter is inclusive, so you may receive the last record from the previous batch again (you can deduplicate by ID and version)
- All patient merge records include `updated_at`, `id`, `version`, `deactivated`, and `updating_user` fields for tracking changes
- Timestamps have millisecond resolution for precise ordering
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patient_merges.v_1.scan(since: "2024-01-15T09:30:00Z")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**since:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_results:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::PatientMerges::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patient_merges.v_1.<a href="/lib/candid/pre_encounter/patient_merges/v_1/client.rb">search</a>(request) -> Candid::PreEncounter::PatientMerges::V1::Types::PatientMergePage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a page of patient merge records for the given MRNs. A merge is included
when the MRN matches either the alternative or the primary patient MRN.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patient_merges.v_1.search(mrns: %w[mrns mrns])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::PatientMerges::V1::Types::PatientMergeSearchRequest` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::PatientMerges::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter Patients V1
<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">create</a>(request) -> Candid::PreEncounter::Patients::V1::Types::Patient</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Adds a patient.  VersionConflictError is returned when the patient's external ID is already in use.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.create(
  name: {
    family: "family",
    given: %w[given given],
    use: "USUAL"
  },
  other_names: [{
    family: "family",
    given: %w[given given],
    use: "USUAL"
  }, {
    family: "family",
    given: %w[given given],
    use: "USUAL"
  }],
  birth_date: "2023-01-15",
  biological_sex: "FEMALE",
  primary_address: {
    use: "HOME",
    line: %w[line line],
    city: "city",
    state: "state",
    postal_code: "postal_code",
    country: "country"
  },
  other_addresses: [{
    use: "HOME",
    line: %w[line line],
    city: "city",
    state: "state",
    postal_code: "postal_code",
    country: "country"
  }, {
    use: "HOME",
    line: %w[line line],
    city: "city",
    state: "state",
    postal_code: "postal_code",
    country: "country"
  }],
  other_telecoms: [{
    value: "value",
    use: "HOME"
  }, {
    value: "value",
    use: "HOME"
  }],
  contacts: [{
    relationship: %w[SELF SELF],
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }],
    addresses: [{
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }, {
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }]
  }, {
    relationship: %w[SELF SELF],
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }],
    addresses: [{
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }, {
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }]
  }],
  general_practitioners: [{
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }]
  }, {
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }]
  }],
  filing_order: {
    coverages: %w[d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32 d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32]
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**skip_duplicate_check:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::Patients::V1::Types::MutablePatient` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">create_with_mrn</a>(request) -> Candid::PreEncounter::Patients::V1::Types::Patient</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Adds a patient and hydrates their MRN with a pre-existing MRN.  Once this patient is created their MRN will not be editable. BadRequestError is returned when the MRN is greater than 20 characters. VersionConflictError is returned when the patient's external ID is already in use.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.create_with_mrn(
  name: {
    family: "family",
    given: %w[given given],
    use: "USUAL"
  },
  other_names: [{
    family: "family",
    given: %w[given given],
    use: "USUAL"
  }, {
    family: "family",
    given: %w[given given],
    use: "USUAL"
  }],
  birth_date: "2023-01-15",
  biological_sex: "FEMALE",
  primary_address: {
    use: "HOME",
    line: %w[line line],
    city: "city",
    state: "state",
    postal_code: "postal_code",
    country: "country"
  },
  other_addresses: [{
    use: "HOME",
    line: %w[line line],
    city: "city",
    state: "state",
    postal_code: "postal_code",
    country: "country"
  }, {
    use: "HOME",
    line: %w[line line],
    city: "city",
    state: "state",
    postal_code: "postal_code",
    country: "country"
  }],
  other_telecoms: [{
    value: "value",
    use: "HOME"
  }, {
    value: "value",
    use: "HOME"
  }],
  contacts: [{
    relationship: %w[SELF SELF],
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }],
    addresses: [{
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }, {
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }]
  }, {
    relationship: %w[SELF SELF],
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }],
    addresses: [{
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }, {
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }]
  }],
  general_practitioners: [{
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }]
  }, {
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }]
  }],
  filing_order: {
    coverages: %w[d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32 d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32]
  },
  mrn: "mrn"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**skip_duplicate_check:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::Patients::V1::Types::MutablePatientWithMrn` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">get_multi</a>() -> Candid::PreEncounter::Patients::V1::Types::PatientPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Searches for patients that match the query parameters.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.get_multi
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**mrn:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sort_field:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**sort_direction:** `Candid::PreEncounter::Common::Types::SortDirection` — Defaults to ascending.
    
</dd>
</dl>

<dl>
<dd>

**redirect_to_primary:** `Internal::Types::Boolean` — If true, then only return the primary version of any patients requested
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">search_providers</a>() -> Internal::Types::Array[Candid::PreEncounter::Common::Types::ExternalProvider]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Searches for referring providers that match the query parameters.  The search is case-insensitive, supports fuzzy matching, and matches against provider name and NPI. The search criteria must be an alphanumeric string, and the search is limited to the first 20 results.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.search_providers(search_criteria: "search_criteria")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**search_criteria:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">get</a>(id) -> Candid::PreEncounter::Patients::V1::Types::Patient</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a patient.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.get(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">get_by_mrn</a>(mrn) -> Candid::PreEncounter::Patients::V1::Types::Patient</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a patient by mrn.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.get_by_mrn(mrn: "mrn")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mrn:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">get_history</a>(id) -> Internal::Types::Array[Candid::PreEncounter::Patients::V1::Types::Patient]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a patient along with it's full history.  The return list is ordered by version ascending.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.get_history(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">get_coverage_snapshot</a>(id) -> Candid::PreEncounter::Patients::V1::Types::PatientCoverageSnapshot</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a patient along with their coverages at a specific point in time. Note that the date passed in is only used to determine what the filing order was for that patient during that time. The actual data returned will always be the latest version of the patient and coverages.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.get_coverage_snapshot(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**date:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">get_eligibility_timeline</a>(id) -> Candid::PreEncounter::Patients::V1::Types::EligibilityTimelinePage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a patient's eligibility audit timeline, newest-first.  Org-scoped and keyset-paginated.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.get_eligibility_timeline(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**event_types:** `Candid::PreEncounter::Patients::V1::Types::EligibilityAuditEventType` 
    
</dd>
</dl>

<dl>
<dd>

**coverage_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**appointment_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">update</a>(id, version, request) -> Candid::PreEncounter::Patients::V1::Types::Patient</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a patient. The path must contain the next version number to prevent race conditions. For example, if the current version of the patient is n, you will need to send a request to this endpoint with `/{id}/n+1` to update the patient. Updating historic versions is not supported.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.update(
  id: "id",
  version: "version",
  name: {
    family: "family",
    given: %w[given given],
    use: "USUAL"
  },
  other_names: [{
    family: "family",
    given: %w[given given],
    use: "USUAL"
  }, {
    family: "family",
    given: %w[given given],
    use: "USUAL"
  }],
  birth_date: "2023-01-15",
  biological_sex: "FEMALE",
  primary_address: {
    use: "HOME",
    line: %w[line line],
    city: "city",
    state: "state",
    postal_code: "postal_code",
    country: "country"
  },
  other_addresses: [{
    use: "HOME",
    line: %w[line line],
    city: "city",
    state: "state",
    postal_code: "postal_code",
    country: "country"
  }, {
    use: "HOME",
    line: %w[line line],
    city: "city",
    state: "state",
    postal_code: "postal_code",
    country: "country"
  }],
  other_telecoms: [{
    value: "value",
    use: "HOME"
  }, {
    value: "value",
    use: "HOME"
  }],
  contacts: [{
    relationship: %w[SELF SELF],
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }],
    addresses: [{
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }, {
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }]
  }, {
    relationship: %w[SELF SELF],
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }],
    addresses: [{
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }, {
      use: "HOME",
      line: %w[line line],
      city: "city",
      state: "state",
      postal_code: "postal_code",
      country: "country"
    }]
  }],
  general_practitioners: [{
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }]
  }, {
    name: {
      family: "family",
      given: %w[given given],
      use: "USUAL"
    },
    telecoms: [{
      value: "value",
      use: "HOME"
    }, {
      value: "value",
      use: "HOME"
    }]
  }],
  filing_order: {
    coverages: %w[d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32 d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32]
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::Patients::V1::Types::MutablePatient` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">deactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets a patient as deactivated.  The path must contain the most recent version plus 1 to prevent race conditions.  Deactivating historic versions is not supported.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.deactivate(
  id: "id",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">reactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Removes the deactivated flag for a patient.  The path must contain the most recent version plus 1 to prevent race conditions.  Reactivating historic versions is not supported.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.reactivate(
  id: "id",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">search</a>() -> Internal::Types::Array[Candid::PreEncounter::Patients::V1::Types::Patient]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a list of Patients based on the search criteria.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.search
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mrn:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**similar_name_ordering:** `String` — A string that is used to order similar names in search results.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.patients.v_1.<a href="/lib/candid/pre_encounter/patients/v_1/client.rb">scan</a>() -> Internal::Types::Array[Candid::PreEncounter::Patients::V1::Types::Patient]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Scans up to 1000 patient updates. The since query parameter is inclusive, and the result list is ordered by updatedAt ascending.

**Polling Pattern:**
To continuously poll for updates without gaps:
1. Make your initial request with a `since` timestamp (e.g., `since=2020-01-01T13:00:00.000Z`)
2. The API returns 100 by default and up to 1000 patient records, sorted by `updated_at` ascending
3. Find the `updated_at` value from the last record in the response
4. Use that `updated_at` value as the `since` parameter in your next request
5. Repeat steps 2-4 to ingest updates until you receive an empty list

**Important Notes:**
- The `since` parameter is inclusive, so you may receive the last record from the previous batch again (you can deduplicate by ID and version)
- All patient records include `updated_at`, `id`, `version`, `deactivated`, and `updating_user` fields for tracking changes
- Timestamps have millisecond resolution for precise ordering
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.patients.v_1.scan(since: "2024-01-15T09:30:00Z")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**since:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_results:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Patients::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## PreEncounter Tags V1
<details><summary><code>client.pre_encounter.tags.v_1.<a href="/lib/candid/pre_encounter/tags/v_1/client.rb">get</a>(id) -> Candid::PreEncounter::Tags::V1::Types::Tag</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets a tag by TagId.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.tags.v_1.get(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Tags::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.tags.v_1.<a href="/lib/candid/pre_encounter/tags/v_1/client.rb">get_all</a>() -> Candid::PreEncounter::Tags::V1::Types::TagPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Gets all tags. Defaults to page size of 1000.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.tags.v_1.get_all
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Tags::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.tags.v_1.<a href="/lib/candid/pre_encounter/tags/v_1/client.rb">create</a>(request) -> Candid::PreEncounter::Tags::V1::Types::Tag</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Adds a new tag if it does not already exist, otherwise, returns the existing tag.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.tags.v_1.create(value: "value")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::PreEncounter::Tags::V1::Types::MutableTag` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Tags::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.tags.v_1.<a href="/lib/candid/pre_encounter/tags/v_1/client.rb">update</a>(id, version, request) -> Candid::PreEncounter::Tags::V1::Types::Tag</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a tag. The path must contain the most recent version to prevent races.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.tags.v_1.update(
  id: "id",
  version: "version",
  value: "value"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Candid::PreEncounter::Tags::V1::Types::MutableTag` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Tags::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pre_encounter.tags.v_1.<a href="/lib/candid/pre_encounter/tags/v_1/client.rb">deactivate</a>(id, version) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets a tag as deactivated.  The path must contain the most recent version to prevent races.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pre_encounter.tags.v_1.deactivate(
  id: "id",
  version: "version"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**version:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::PreEncounter::Tags::V1::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Diagnoses
<details><summary><code>client.diagnoses.<a href="/lib/candid/diagnoses/client.rb">create</a>(request) -> Candid::Diagnoses::Types::Diagnosis</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a new diagnosis for an encounter
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.diagnoses.create(
  encounter_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32",
  code_type: "ABF",
  code: "code"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Candid::Diagnoses::Types::StandaloneDiagnosisCreate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Diagnoses::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.diagnoses.<a href="/lib/candid/diagnoses/client.rb">update</a>(diagnosis_id, request) -> Candid::Diagnoses::Types::Diagnosis</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the diagnosis record matching the provided `diagnosis_id`
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.diagnoses.update(diagnosis_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**diagnosis_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — Empty string not allowed.
    
</dd>
</dl>

<dl>
<dd>

**code_type:** `Candid::Diagnoses::Types::DiagnosisTypeCode` — Typically, providers submitting claims to Candid are using ICD-10 diagnosis codes. If you are using ICD-10 codes, the primary diagnosis code listed on the claim should use the ABK code_type. If more than one diagnosis is being submitted on a claim, please use ABF for the rest of the listed diagnoses. If you are using ICD-9 diagnosis codes, use BK and BF for the principal and following diagnosis code(s) respectively.
    
</dd>
</dl>

<dl>
<dd>

**code:** `String` 

Empty string not allowed.
Should be of the appropriate format for the provided `code_type`.
Must obey the ICD-10 format if an ICD-10 code_type is provided, specifically:
  - Letter
  - Digit
  - Digit or the letter `A` or `B`
  - (Optional) Period `.`
  - Up to 4 (or as few as 0) letters and digits
    
</dd>
</dl>

<dl>
<dd>

**present_on_admission_indicator:** `Candid::YesNoIndicator::Types::YesNoIndicator` 

For Institutional claims only.
A "Y" indicates that the onset occurred prior to admission to the hospital.
An "N" indicates that the onset did NOT occur prior to admission to the hospital.
A "U" indicates that it is unknown whether the onset occurred prior to admission to the hospital or not.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Diagnoses::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.diagnoses.<a href="/lib/candid/diagnoses/client.rb">delete</a>(diagnosis_id) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes the diagnosis record associated with the provided `diagnosis_id`
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.diagnoses.delete(diagnosis_id: "d5e9c84f-c2b2-4bf4-b4b0-7ffd7a9ffc32")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**diagnosis_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Candid::Diagnoses::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

