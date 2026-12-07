-- Raw-evidence retirement checks this edge repeatedly while holding the writer.
CREATE INDEX IF NOT EXISTS idx_quality_issues_raw_ref
    ON monitoring_quality_issues(raw_frame_id) WHERE raw_frame_id IS NOT NULL;

-- The station list cache version counts only open issues.
CREATE INDEX IF NOT EXISTS idx_quality_issues_open_id
    ON monitoring_quality_issues(id) WHERE status = 'open';
