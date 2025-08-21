DROP VIEW IF EXISTS vw_all_documents;

CREATE OR REPLACE VIEW vw_all_documents AS
SELECT 
    a.tran_mst_id    AS TRAN_MST_ID,
    a.project_code   AS PROJECT_CODE,
    c.project_name   AS PROJECT_NAME,
    a.branch_id      AS BRANCH_ID,
    d.branch_name    AS BRANCH_NAME,
    a.dept_id        AS DEPT_ID,
    e.dept_name      AS DEPT_NAME,
    a.file_name      AS FILE_NAME,
    a.policy_no      AS POLICY_NO,
    a.doc_type       AS DOC_TYPE,
    a.user_id        AS USER_ID,
    b.file_name      AS DTLS_FILE_NM,
    b.file_path      AS FILE_PATH,
    b.accessibility  AS ACCESSIBILITY,
    b.entry_date     AS ENTRY_DATE
FROM doa_file_master a
LEFT JOIN doa_file_details b 
       ON a.tran_mst_id = b.tran_mst_id
LEFT JOIN hrm_project_info c 
       ON a.project_code = c.project_code
LEFT JOIN hrm_branch_info d 
       ON a.branch_id = d.branch_id
LEFT JOIN hrm_department_info e 
       ON a.dept_id = e.dept_id
LEFT JOIN doa_document_type f 
       ON a.doc_type = f.doc_no
ORDER BY a.tran_mst_id DESC;


DROP VIEW IF EXISTS vw_category_wise_files;

CREATE OR REPLACE VIEW vw_category_wise_files AS
SELECT 
    DOC_TYPE,
    DOC_TYPE_NAME,
    SUM(NO_OF_FILES) AS NO_OF_FILES,
    USER_ID
FROM (
    SELECT 
        a.doc_type        AS DOC_TYPE,
        c.doc_type        AS DOC_TYPE_NAME,
        COUNT(b.file_path) AS NO_OF_FILES,
        a.user_id         AS USER_ID
    FROM doa_file_master a
    JOIN doa_file_details b 
         ON a.tran_mst_id = b.tran_mst_id
    JOIN doa_document_type c 
         ON a.doc_type = c.doc_no
    GROUP BY a.doc_type, c.doc_type, a.user_id
    LIMIT 10
) t
GROUP BY DOC_TYPE, DOC_TYPE_NAME, USER_ID
ORDER BY DOC_TYPE ASC;


DROP VIEW IF EXISTS vw_dashboard_details;

CREATE OR REPLACE VIEW vw_dashboard_details AS
SELECT 
    SUM(NO_OF_ACTIVE_USERS)  AS NO_OF_ACTIVE_USERS,
    SUM(TOT_NO_OF_FILES)     AS TOT_NO_OF_FILES,
    SUM(TOT_NO_OF_VIEW)      AS TOT_NO_OF_VIEW,
    SUM(TOT_NO_OF_DOWNLOAD)  AS TOT_NO_OF_DOWNLOAD
FROM (
    SELECT 
        0 AS NO_OF_ACTIVE_USERS,
        0 AS TOT_NO_OF_FILES,
        COUNT(view_yn) AS TOT_NO_OF_VIEW,
        0 AS TOT_NO_OF_DOWNLOAD
    FROM doa_dashboard_view
    WHERE view_yn = 'Y'

    UNION ALL

    SELECT 
        0 AS NO_OF_ACTIVE_USERS,
        0 AS TOT_NO_OF_FILES,
        0 AS TOT_NO_OF_VIEW,
        COUNT(download_yn) AS TOT_NO_OF_DOWNLOAD
    FROM doa_dashboard_view
    WHERE download_yn = 'Y'

    UNION ALL

    SELECT 
        0 AS NO_OF_ACTIVE_USERS,
        COUNT(tran_dtl_id) AS TOT_NO_OF_FILES,
        0 AS TOT_NO_OF_VIEW,
        0 AS TOT_NO_OF_DOWNLOAD
    FROM doa_file_details
    WHERE file_path IS NOT NULL

    UNION ALL

    SELECT 
        COUNT(DISTINCT user_name) AS NO_OF_ACTIVE_USERS,
        0 AS TOT_NO_OF_FILES,
        0 AS TOT_NO_OF_VIEW,
        0 AS TOT_NO_OF_DOWNLOAD
    FROM usr_audit_trail
    WHERE access_time >= (NOW() - INTERVAL 15 MINUTE)
      AND exit_time IS NULL
) t;


DROP VIEW IF EXISTS vw_department_wise_files;

CREATE OR REPLACE VIEW vw_department_wise_files AS
SELECT 
    DEPT_ID,
    DEPT_NAME,
    SUM(NO_OF_FILES) AS NO_OF_FILES,
    USER_ID
FROM (
    SELECT 
        a.dept_id       AS DEPT_ID,
        c.dept_name     AS DEPT_NAME,
        COUNT(b.file_path) AS NO_OF_FILES,
        a.user_id       AS USER_ID
    FROM doa_file_master a
    JOIN doa_file_details b 
         ON a.tran_mst_id = b.tran_mst_id
    JOIN hrm_department_info c 
         ON a.dept_id = c.dept_id
    GROUP BY a.dept_id, c.dept_name, a.user_id
    LIMIT 10
) t
GROUP BY DEPT_ID, DEPT_NAME, USER_ID
ORDER BY DEPT_ID ASC;


DROP VIEW IF EXISTS vw_doa_file_details;

CREATE OR REPLACE VIEW vw_doa_file_details AS
SELECT 
    a.tran_mst_id      AS TRAN_MST_ID,
    b.tran_dtl_id      AS TRAN_DTL_ID,
    a.project_code     AS PROJECT_CODE,
    c.project_name     AS PROJECT_NAME,
    a.branch_id        AS BRANCH_ID,
    d.branch_name      AS BRANCH_NAME,
    a.dept_id          AS DEPT_ID,
    e.dept_name        AS DEPT_NAME,
    a.doc_type         AS DOC_TYPE,
    f.doc_type         AS DOC_CAT,
    a.user_id          AS USER_ID,
    a.policy_no        AS POLICY_NO,
    a.file_name        AS FILE_NAME,
    b.accessibility    AS ACCESSIBILITY,
    b.file_name        AS DTLS_FILE_NAME,
    b.file_path        AS FILE_PATH
FROM doa_file_master a
LEFT JOIN doa_file_details b 
       ON a.tran_mst_id = b.tran_mst_id
LEFT JOIN hrm_project_info c 
       ON a.project_code = c.project_code
LEFT JOIN hrm_branch_info d 
       ON a.branch_id = d.branch_id
LEFT JOIN hrm_department_info e 
       ON a.dept_id = e.dept_id
LEFT JOIN doa_document_type f 
       ON a.doc_type = f.doc_no
ORDER BY a.tran_mst_id, b.tran_dtl_id;


DROP VIEW IF EXISTS vw_mostly_downloaded_document;

CREATE OR REPLACE VIEW vw_mostly_downloaded_document AS
SELECT 
    TRAN_DTL_ID,
    FILE_NAME,
    FILE_PATH,
    MAX_DOWNLOAD,
    NO_OF_VIEW,
    USER_ID
FROM (
    SELECT 
        b.tran_dtl_id         AS TRAN_DTL_ID,
        a.file_name           AS FILE_NAME,
        b.file_path           AS FILE_PATH,
        MAX(a.download_yn)    AS MAX_DOWNLOAD,
        COUNT(a.download_yn)  AS NO_OF_VIEW,
        c.user_id             AS USER_ID
    FROM doa_dashboard_view a
    JOIN doa_file_details b 
         ON a.file_id = b.tran_dtl_id
    JOIN doa_file_master c 
         ON b.tran_mst_id = c.tran_mst_id
    WHERE a.download_yn = 'Y'
    GROUP BY b.tran_dtl_id, a.file_name, b.file_path, c.user_id
    ORDER BY MAX_DOWNLOAD DESC
    LIMIT 5
) t;


DROP VIEW IF EXISTS vw_mostly_viewed_document;

CREATE OR REPLACE VIEW vw_mostly_viewed_document AS
SELECT 
    b.tran_dtl_id     AS TRAN_DTL_ID,
    a.file_name       AS FILE_NAME,
    b.file_path       AS FILE_PATH,
    MAX(a.view_yn)    AS MAX_VIEWS,
    COUNT(a.view_yn)  AS NO_OF_VIEW,
    MAX(c.user_id)    AS USER_ID
FROM doa_dashboard_view a
JOIN doa_file_details b 
     ON a.file_id = b.tran_dtl_id
JOIN doa_file_master c 
     ON b.tran_mst_id = c.tran_mst_id
WHERE a.view_yn = 'Y'
GROUP BY b.tran_dtl_id, a.file_name, b.file_path
ORDER BY COUNT(a.view_yn) DESC
LIMIT 5;


DROP VIEW IF EXISTS vw_recently_added_documents;

CREATE OR REPLACE VIEW vw_recently_added_documents AS
SELECT 
    TRAN_DTL_ID,
    TRAN_MST_ID,
    FILE_PATH,
    FILE_SIZE,
    ACCESSIBILITY,
    ENTRY_DATE,
    FILE_NAME,
    USER_ID
FROM (
    SELECT 
        a.tran_dtl_id    AS TRAN_DTL_ID,
        a.tran_mst_id    AS TRAN_MST_ID,
        a.file_path      AS FILE_PATH,
        a.file_size      AS FILE_SIZE,
        a.accessibility  AS ACCESSIBILITY,
        a.entry_date     AS ENTRY_DATE,
        a.file_name      AS FILE_NAME,
        b.user_id        AS USER_ID
    FROM doa_file_details a
    LEFT JOIN doa_file_master b 
           ON a.tran_mst_id = b.tran_mst_id
    ORDER BY a.tran_dtl_id DESC
    LIMIT 5
) t;


DROP VIEW IF EXISTS vw_user_dashboard_details;

CREATE OR REPLACE VIEW vw_user_dashboard_details AS
SELECT 
    SUM(NO_OF_ACTIVE_USERS) AS NO_OF_ACTIVE_USERS,
    SUM(TOT_NO_OF_FILES)    AS TOT_NO_OF_FILES,
    SUM(TOT_NO_OF_VIEW)     AS TOT_NO_OF_VIEW,
    SUM(TOT_NO_OF_DOWNLOAD) AS TOT_NO_OF_DOWNLOAD,
    USER_ID
FROM (
    SELECT 
        0 AS NO_OF_ACTIVE_USERS,
        0 AS TOT_NO_OF_FILES,
        COUNT(a.view_yn) AS TOT_NO_OF_VIEW,
        0 AS TOT_NO_OF_DOWNLOAD,
        c.user_id AS USER_ID
    FROM doa_dashboard_view a
    JOIN doa_file_details b 
         ON a.file_id = b.tran_dtl_id
    JOIN doa_file_master c 
         ON b.tran_mst_id = c.tran_mst_id
    WHERE a.view_yn = 'Y'
    GROUP BY c.user_id

    UNION ALL

    SELECT 
        0 AS NO_OF_ACTIVE_USERS,
        0 AS TOT_NO_OF_FILES,
        0 AS TOT_NO_OF_VIEW,
        COUNT(download_yn) AS TOT_NO_OF_DOWNLOAD,
        c.user_id AS USER_ID
    FROM doa_dashboard_view a
    JOIN doa_file_details b 
         ON a.file_id = b.tran_dtl_id
    JOIN doa_file_master c 
         ON b.tran_mst_id = c.tran_mst_id
    WHERE a.download_yn = 'Y'
    GROUP BY c.user_id

    UNION ALL

    SELECT 
        0 AS NO_OF_ACTIVE_USERS,
        COUNT(b.tran_dtl_id) AS TOT_NO_OF_FILES,
        0 AS TOT_NO_OF_VIEW,
        0 AS TOT_NO_OF_DOWNLOAD,
        c.user_id AS USER_ID
    FROM doa_file_details b
    JOIN doa_file_master c 
         ON b.tran_mst_id = c.tran_mst_id
    GROUP BY c.user_id

    UNION ALL

    SELECT 
        COUNT(DISTINCT user_name) AS NO_OF_ACTIVE_USERS,
        0 AS TOT_NO_OF_FILES,
        0 AS TOT_NO_OF_VIEW,
        0 AS TOT_NO_OF_DOWNLOAD,
        USER_ID
    FROM usr_audit_trail
    WHERE access_time >= (NOW() - INTERVAL 15 MINUTE)
      AND exit_time IS NULL
    GROUP BY USER_ID
) t
GROUP BY USER_ID;
