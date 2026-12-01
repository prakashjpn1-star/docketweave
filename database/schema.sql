PRAGMA foreign_keys = ON;
BEGIN;

CREATE TABLE specification_revision (
  revision_id TEXT PRIMARY KEY,
  predecessor_id TEXT REFERENCES specification_revision,
  content_sha256 TEXT NOT NULL,
  commit_sequence INTEGER NOT NULL
);
CREATE TABLE clause (
  specification_id TEXT NOT NULL REFERENCES specification_revision,
  clause_id TEXT NOT NULL,
  parent_id TEXT,
  display_order INTEGER NOT NULL,
  body TEXT NOT NULL,
  body_sha256 TEXT NOT NULL,
  PRIMARY KEY(specification_id, clause_id),
  FOREIGN KEY(specification_id, parent_id) REFERENCES clause(specification_id, clause_id)
    DEFERRABLE INITIALLY DEFERRED
);
CREATE TABLE amendment (
  amendment_id TEXT NOT NULL,
  revision INTEGER NOT NULL CHECK(revision>0),
  specification_id TEXT NOT NULL,
  clause_id TEXT NOT NULL,
  base_sha256 TEXT NOT NULL,
  kind TEXT NOT NULL CHECK(kind IN ('INSERT','REPLACE','DELETE')),
  start_cp INTEGER NOT NULL CHECK(start_cp>=0),
  end_cp INTEGER NOT NULL CHECK(end_cp>=start_cp),
  replacement TEXT NOT NULL,
  author_id TEXT NOT NULL,
  PRIMARY KEY(amendment_id, revision),
  FOREIGN KEY(specification_id, clause_id) REFERENCES clause(specification_id, clause_id)
);
CREATE TABLE dependency (
  amendment_id TEXT NOT NULL, amendment_revision INTEGER NOT NULL,
  prerequisite_id TEXT NOT NULL, prerequisite_revision INTEGER NOT NULL,
  PRIMARY KEY(amendment_id, amendment_revision, prerequisite_id),
  FOREIGN KEY(amendment_id, amendment_revision) REFERENCES amendment,
  FOREIGN KEY(prerequisite_id, prerequisite_revision) REFERENCES amendment,
  CHECK(amendment_id<>prerequisite_id)
);
CREATE TABLE ballot (
  ballot_id TEXT PRIMARY KEY,
  amendment_id TEXT NOT NULL, amendment_revision INTEGER NOT NULL,
  state TEXT NOT NULL CHECK(state IN ('DRAFT','OPEN','CLOSED','CERTIFIED')),
  revision INTEGER NOT NULL CHECK(revision>0),
  quorum_n INTEGER NOT NULL CHECK(quorum_n>=0),
  quorum_d INTEGER NOT NULL CHECK(quorum_d>0 AND quorum_n<=quorum_d),
  approval_n INTEGER NOT NULL CHECK(approval_n>=0),
  approval_d INTEGER NOT NULL CHECK(approval_d>0 AND approval_n<=approval_d),
  closed_sequence INTEGER,
  FOREIGN KEY(amendment_id, amendment_revision) REFERENCES amendment
);
CREATE TABLE roster_member (
  ballot_id TEXT NOT NULL REFERENCES ballot,
  member_id TEXT NOT NULL,
  PRIMARY KEY(ballot_id, member_id)
);
CREATE TABLE vote_version (
  ballot_id TEXT NOT NULL,
  member_id TEXT NOT NULL,
  revision INTEGER NOT NULL CHECK(revision>0),
  choice TEXT NOT NULL CHECK(choice IN ('YES','NO','ABSTAIN')),
  commit_sequence INTEGER NOT NULL,
  PRIMARY KEY(ballot_id, member_id, revision),
  FOREIGN KEY(ballot_id, member_id) REFERENCES roster_member
);
CREATE INDEX vote_asof ON vote_version(ballot_id, member_id, commit_sequence);
CREATE TABLE ballot_decision (
  ballot_id TEXT PRIMARY KEY REFERENCES ballot,
  eligible INTEGER NOT NULL CHECK(eligible>0), yes_count INTEGER NOT NULL CHECK(yes_count>=0),
  no_count INTEGER NOT NULL CHECK(no_count>=0), abstain_count INTEGER NOT NULL CHECK(abstain_count>=0),
  outcome TEXT NOT NULL CHECK(outcome IN ('ACCEPTED','QUORUM_FAILED','APPROVAL_FAILED','NO_DECISIVE_VOTE')),
  certified_sequence INTEGER NOT NULL,
  CHECK(yes_count+no_count+abstain_count<=eligible)
);
CREATE TABLE agenda_item (
  item_id TEXT PRIMARY KEY,
  amendment_id TEXT NOT NULL, amendment_revision INTEGER NOT NULL,
  display_order INTEGER NOT NULL, record_revision INTEGER NOT NULL CHECK(record_revision>0),
  FOREIGN KEY(amendment_id, amendment_revision) REFERENCES amendment
);
CREATE TABLE disposition (
  decision_id TEXT PRIMARY KEY,
  predecessor_id TEXT UNIQUE REFERENCES disposition,
  agenda_item_id TEXT NOT NULL REFERENCES agenda_item,
  ballot_id TEXT REFERENCES ballot_decision,
  action TEXT NOT NULL, actor_id TEXT NOT NULL, reason TEXT NOT NULL,
  commit_sequence INTEGER NOT NULL
);
CREATE TABLE publication (
  publication_id TEXT PRIMARY KEY,
  base_id TEXT NOT NULL REFERENCES specification_revision,
  result_id TEXT NOT NULL REFERENCES specification_revision,
  manifest_sha256 TEXT NOT NULL,
  export_status TEXT NOT NULL CHECK(export_status IN ('PENDING','COMPLETE','FAILED')),
  commit_sequence INTEGER NOT NULL
);
CREATE TABLE applied_patch (
  publication_id TEXT NOT NULL REFERENCES publication,
  ordinal INTEGER NOT NULL CHECK(ordinal>=0),
  amendment_id TEXT NOT NULL, amendment_revision INTEGER NOT NULL,
  decision_id TEXT REFERENCES disposition,
  PRIMARY KEY(publication_id, ordinal),
  FOREIGN KEY(amendment_id, amendment_revision) REFERENCES amendment
);
CREATE TABLE command_receipt (
  command_id TEXT PRIMARY KEY, actor_id TEXT NOT NULL, payload_sha256 TEXT NOT NULL,
  result_json TEXT NOT NULL, commit_sequence INTEGER NOT NULL UNIQUE
);
CREATE TABLE audit_event (
  commit_sequence INTEGER PRIMARY KEY,
  command_id TEXT NOT NULL UNIQUE REFERENCES command_receipt,
  recorded_ms INTEGER NOT NULL, payload_json TEXT NOT NULL
);
PRAGMA user_version = 1;
COMMIT;
