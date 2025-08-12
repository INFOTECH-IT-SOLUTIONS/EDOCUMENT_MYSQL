const { executeQuery } = require("../Config/db");
const bcrypt = require("bcryptjs");

// get method
module.exports.getDepartmentData = () => {
  return executeQuery(`SELECT * FROM hrm_department_info ORDER BY DEPT_ID DESC`);
};
module.exports.getDesignationData = () => {
  return executeQuery(`SELECT * FROM hrm_designation_info ORDER BY DESIG_ID DESC`);
};
module.exports.getDocumentTypeData = () => {
  return executeQuery(`SELECT * FROM doa_document_type ORDER BY DOC_NO DESC`);
};
module.exports.getDeshboardDataData = () => {
  return executeQuery(`SELECT * FROM vw_dashboard_details`);
};
module.exports.getUserDeshboardDataData = (id) => {
  return executeQuery(
    `SELECT * FROM vw_user_dashboard_details WHERE USER_ID=${parseInt(id)}`
  );
};
module.exports.getDeshboardDepPie = () => {
  return executeQuery(`SELECT * FROM vw_department_wise_files `);
};
module.exports.getDeshboardUserDepPie = (id) => {
  return executeQuery(
    `SELECT * FROM vw_department_wise_files WHERE USER_ID=${parseInt(id)}`
  );
};
module.exports.getDeshboardCatGraph = () => {
  return executeQuery(`SELECT * FROM vw_category_wise_files  `);
};
module.exports.getDeshboardUserCatGraph = (id) => {
  return executeQuery(
    `SELECT * FROM vw_category_wise_files WHERE USER_ID=${parseInt(id)} `
  );
};
module.exports.getDeshboardRecentData = () => {
  return executeQuery(`SELECT * FROM vw_recently_added_documents`);
};
module.exports.getUserDeshboardRecentData = (id) => {
  return executeQuery(
    `SELECT * FROM vw_recently_added_documents WHERE USER_ID=${parseInt(id)}`
  );
};
module.exports.getDeshboardMostViewData = () => {
  return executeQuery(`SELECT * FROM vw_mostly_viewed_document `);
};
module.exports.getUserDeshboardMostViewData = (id) => {
  return executeQuery(
    `SELECT * FROM vw_mostly_viewed_document WHERE USER_ID=${parseInt(id)}`
  );
};
module.exports.getDeshboardDownloadData = () => {
  return executeQuery(`SELECT * FROM vw_mostly_downloaded_document`);
};
module.exports.getUserDeshboardDownloadData = (id) => {
  return executeQuery(
    `SELECT * FROM vw_mostly_downloaded_document WHERE USER_ID=${parseInt(id)}`
  );
};

module.exports.getModuleInfoData = () => {
  return executeQuery(`SELECT * FROM usr_module_mst ORDER BY MODULE_MST_ID DESC`);
};
module.exports.getAllDocData = () => {
  return executeQuery(`SELECT * FROM vw_all_documents`);
};
module.exports.getSubModuleInfoData = (id) => {
  return executeQuery(
    `SELECT * FROM usr_module_dtl WHERE MODULE_MST_ID=${parseInt(id)}`
  );
};
module.exports.getAddDocumentData = (user_type, user_id) => {
  if (user_type == "ADMIN") {
    return executeQuery(
      `SELECT * FROM vw_doa_file_details  ORDER BY TRAN_MST_ID DESC`
    );
  } else {
    return executeQuery(
      `SELECT * FROM vw_doa_file_details WHERE USER_ID= ${user_id}  ORDER BY TRAN_MST_ID DESC`
    );
  }
};
module.exports.getAllDocumentData = () => {
  return executeQuery(
    `SELECT * FROM vw_doa_file_details  ORDER BY TRAN_MST_ID DESC`
  );
};
module.exports.getProjectDocData = (id) => {
  return executeQuery(
    `SELECT * FROM vw_doa_file_details WHERE PROJECT_CODE=${parseInt(id)}`
  );
};
module.exports.getRoleAccessData = () => {
  return executeQuery(`SELECT * FROM usr_role_master ORDER BY ROLE_ID DESC`);
};
module.exports.getRoleAccessViewByIdData = (id) => {
  return executeQuery(`SELECT * FROM usr_role_master WHERE ROLE_ID=${parseInt(id)}`);
};
module.exports.getRoleAccessViewByIdDetails = (id) => {
  let idList;
  if (Array.isArray(id)) {
    idList = id.map(val => isNaN(val) ? `'${val}'` : Number(val)).join(',');
  } else if (typeof id === 'string' && id.startsWith('[')) {
    try {
      const arr = JSON.parse(id);
      idList = arr.map(val => isNaN(val) ? `'${val}'` : Number(val)).join(',');
    } catch (e) {
      idList = isNaN(id) ? `'${id}'` : Number(id);
    }
  } else {
    idList = isNaN(id) ? `'${id}'` : Number(id);
  }
  return executeQuery(
    `SELECT * FROM vw_user_module_access WHERE ROLE_ID in (${idList})`
  );
};
module.exports.getBranchDocData = (id) => {
  return executeQuery(
    `SELECT * FROM vw_doa_file_details WHERE BRANCH_ID=${parseInt(id)}`
  );
};
module.exports.getDepartmentDocData = (id) => {
  return executeQuery(
    `SELECT * FROM vw_doa_file_details WHERE DEPT_ID=${parseInt(id)}`
  );
};
module.exports.getUserDocData = (id) => {
  return executeQuery(
    `SELECT * FROM vw_doa_file_details WHERE USER_ID=${parseInt(id)}`
  );
};
module.exports.getProjectData = () => {
  return executeQuery(`SELECT * FROM hrm_project_info ORDER BY PROJECT_CODE DESC`);
};
module.exports.getBranchData = () => {
  return executeQuery(`SELECT * FROM hrm_branch_info ORDER BY BRANCH_ID DESC`);
};
module.exports.getCompanyInfoData = () => {
  return executeQuery(`SELECT * FROM hrm_company_info ORDER BY COM_ID DESC`);
};

module.exports.getEmployeeData = () => {
  return executeQuery(`SELECT * FROM hrm_employee_info EMP
LEFT OUTER JOIN hrm_department_info DEPT
ON EMP.DEPT_ID = DEPT.DEPT_ID
LEFT OUTER JOIN hrm_designation_info DEG
ON EMP.DESIG_ID = DEG.DESIG_ID`);
};
module.exports.getUserCreationData = () => {
  return executeQuery(`select 
  ui.*, 
  emp.* 
from usr_users_info ui
left outer join hrm_employee_info emp
on ui.employee_id = emp.employee_id 
order by ui.id desc
`);
};
module.exports.getEmployeeByIdData = (id) => {
  return executeQuery(`SELECT * FROM hrm_employee_info EMP
LEFT OUTER JOIN hrm_department_info DEPT
ON EMP.DEPT_ID = DEPT.DEPT_ID
LEFT OUTER JOIN hrm_designation_info DEG
ON EMP.DESIG_ID = DEG.DESIG_ID
LEFT OUTER JOIN hrm_company_info CI
ON EMP.COM_ID = CI.COM_ID
WHERE EMP.EMPLOYEE_ID = ${id}`);
};

// post method
module.exports.postloginCheckdata = (data) => {

  return executeQuery(`SELECT * FROM usr_users_info WHERE EMAIL='${data}'`);
};
module.exports.getUserDatabyId = (id) => {
  return executeQuery(`SELECT * FROM usr_users_info WHERE EMAIL='${id}'`);
};

module.exports.postUserCreationdata = async (data) => {
  const hashedPassword = await bcrypt.hash(data.PASSWORD, 10);

  // Convert roles array to JSON string
  const rolesJson = JSON.stringify(data.ROLES);

  return executeQuery(
    `INSERT INTO usr_users_info 
     (NAME, EMAIL, PASSWORD, PHONE_NUMBER, USER_STATUS, USER_TYPE, EMPLOYEE_ID, ROLES) 
     VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,  // Parameterized query
    [
      data.NAME,
      data.EMAIL,
      hashedPassword,
      data.PHONE_NUMBER,
      data.USER_STATUS,
      data.USER_TYPE,
      data.EMPLOYEE_ID,
      rolesJson  // Serialized JSON string
    ]
  );
};
module.exports.postDepartmentData = async (data) => {
  return executeQuery(
    `INSERT INTO hrm_department_info (DEPT_NAME) VALUES ('${data.DEPT_NAME}')`
  );
};
module.exports.postDesignationData = async (data) => {
  return executeQuery(
    `INSERT INTO hrm_designation_info (DESIG_NAME) VALUES ('${data.DESIG_NAME}')`
  );
};
module.exports.postDocumentTypeData = async (data) => {
  return executeQuery(
    `INSERT INTO doa_document_type (DOC_TYPE) VALUES ('${data.DOC_TYPE}')`
  );
};
module.exports.postChangePasswordTable = async (
  email,
  hashedPassword,
  employeeId,
  oldpassword
) => {
  return executeQuery(
    `INSERT INTO usr_change_password (USER_NAME,OLD_PASSWORD,NEW_PASSWORD,login_name) VALUES ('${email}','${oldpassword}','${hashedPassword}',${parseInt(
      employeeId
    )})`
  );
};
module.exports.postlogAudit = async (
  employeeId,
  username,
  token,
  ip,
  browser,
  platform,
  device
) => {
  // MySQL: Use NOW() for ACCESS_TIME
  const sql = `
    INSERT INTO usr_audit_trail (USER_NAME, ACCESS_TIME, USER_ID, DEVICE_TYPE, IP_ADDRESS, BROWSER_INFO, LOG_SESSION, PLATFORM)
    VALUES (?, NOW(), ?, ?, ?, ?, ?, ?)
  `;
  const params = [
    username,
    employeeId,
    device,
    ip,
    browser,
    token,
    platform
  ];
  return executeQuery(sql, params);
};
module.exports.putlogoutSessionData = async (data) => {
  // MySQL: Use NOW() for current datetime
  const sql = `
    UPDATE usr_audit_trail SET EXIT_TIME = NOW() WHERE LOG_SESSION = ?
  `;
  const params = [data.LOG_SESSION];
  return executeQuery(sql, params);
};
module.exports.postProjectData = async (data) => {
  return executeQuery(
    `INSERT INTO hrm_project_info (PROJECT_NAME) VALUES ('${data.PROJECT_NAME}')`
  );
};
module.exports.postBranchData = async (data) => {
  return executeQuery(
    `INSERT INTO hrm_branch_info (BRANCH_NAME) VALUES ('${data.BRANCH_NAME}')`
  );
};
module.exports.postTotalViewDownloadCountData = async (data) => {
  return executeQuery(
    `INSERT INTO doa_dashboard_view (FILE_ID,FILE_NAME,VIEW_YN,DOWNLOAD_YN) VALUES (${data.FILE_ID},'${data.FILE_NAME}','${data.VIEW_YN}','${data.DOWNLOAD_YN}')`
  );
};
module.exports.postCompanyInfoData = async (data, file) => {
  return executeQuery(
    `INSERT INTO hrm_company_info (COMP_ADD,COMP_ADD2,COMP_EMAIL,COMP_NAME,COMP_PHONE,COMP_WEB,FAX,LOGO) VALUES ('${data.COMP_ADD}','${data.COMP_ADD2}','${data.COMP_EMAIL}','${data.COMP_NAME}','${data.COMP_PHONE}','${data.COMP_WEB}','${data.FAX}','${file}')`
  );
};
module.exports.postAddDocumentData = async (data, logInfo) => {
  // MySQL: Use ? placeholders and pass params array
  const sql = `
    INSERT INTO doa_file_master 
    (PROJECT_CODE, BRANCH_ID, POLICY_NO, FILE_NAME, DOC_TYPE, DEPT_ID, USER_ID, TERMINAL_NAME, TERMINAL_IP) 
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
  `;
  const params = [
    data.PROJECT_CODE ? parseInt(data.PROJECT_CODE) : null,
    data.BRANCH_ID ? parseInt(data.BRANCH_ID) : null,
    data.POLICY_NO || "",
    data.FILE_NAME || "",
    data.DOC_TYPE ? parseInt(data.DOC_TYPE) : null,
    data.DEPT_ID ? parseInt(data.DEPT_ID) : null,
    data.employe_id ? parseInt(data.employe_id) : null,
    logInfo.device || "",
    logInfo.ip || ""
  ];
  return executeQuery(sql, params);
};
module.exports.postRoleAccessCreateData = async (data) => {
  // MySQL: Use ? placeholders and pass params array
  // console.log("postRoleAccessCreateData", data);
  const sql = `
    INSERT INTO usr_role_master 
    (ROLE_NAME, ROLE_DESC, USER_ID) 
    VALUES (?, ?, ?)
  `;
  const params = [
    data.ROLE_NAME,
    data.ROLE_DESC,
    parseInt(data.USER_ID)
  ];
  return executeQuery(sql, params);
};

module.exports.postAddDocumentDataDetails = async (
  data,
  id,
  file,
  type,
  name
) => {
  // console.log(data, id, file, name);
  return executeQuery(
    `INSERT INTO doa_file_details (TRAN_MST_ID,FILE_PATH,ACCESSIBILITY,FILE_NAME,FILE_TYPE) VALUES ('${parseInt(
      id
    )}','${file}','${data}','${name}','${type}')`
  );
};

module.exports.postRoleAccessCreateDataDetails = async (data, roleid) => {
  const results = [];

  for (const record of data) {
    const statement = `
     INSERT INTO usr_role_detail (ROLE_ID,MODULE_DTL_ID,VISIBLE_FLAG,WRITE_FLAG,EDIT_FLAG,READ_FLAG) VALUES (
        ${parseInt(roleid)}, ${parseInt(record.module_dtl_id)}, '${record.VISIBLE_FLAG
      }','${record.WRITE_FLAG}','${record.EDIT_FLAG}','${record.READ_FLAG}')
    `;

    try {
      const result = await executeQuery(statement);
      results.push({ record, result });
    } catch (err) {
      if (err.errorNum === 1) {
        // ORA-00001: unique constraint violated
        console.log(
          `Record with MODULE_DTL_ID ${record.MODULE_DTL_ID} already exists. Skipping...`
        );
        results.push({ record, error: "Unique constraint violated" });
      } else {
        throw err;
      }
    }
  }

  // return results;
};
module.exports.postRoleAccessUpdateDataDetails = async (data, roleid) => {
  const results = [];

  for (const record of data) {
    const statement = `
     INSERT INTO usr_role_detail (ROLE_ID,MODULE_DTL_ID,VISIBLE_FLAG,WRITE_FLAG,EDIT_FLAG,READ_FLAG) VALUES (
        ${parseInt(roleid)}, ${parseInt(record.MODULE_DTL_ID)}, '${record.VISIBLE_FLAG
      }','${record.WRITE_FLAG}','${record.EDIT_FLAG}','${record.READ_FLAG}')
    `;

    try {
      const result = await executeQuery(statement);
      results.push({ record, result });
    } catch (err) {
      if (err.errorNum === 1) {
        // ORA-00001: unique constraint violated
        console.log(
          `Record with MODULE_DTL_ID ${record.MODULE_DTL_ID} already exists. Skipping...`
        );
        results.push({ record, error: "Unique constraint violated" });
      } else {
        throw err;
      }
    }
  }
  // return results;
};

module.exports.postEmployeeData = async (data, path) => {
  console.log(data, path);
  // MySQL: Use ? placeholders and pass params array
  const sql = `
    INSERT INTO hrm_employee_info (
      CARD_NO,
      EMP_NAME,
      FATHER_NAME,
      MOTHER_NAME,
      PERMANENT_ADDRESS,
      SEX,
      JOINING_DATE,
      EMP_MOBILE,
      EMP_EMAIL,
      BLOOD_GROUP,
      PASSPORT_NO,
      PRESENT_ADDRESS,
      RELIGION,
      DATE_OF_BIRTH,
      CONFIRMATION_DATE,
      DESIG_ID,
      DEPT_ID,
      PHOTO,
      COM_ID,
      EMP_STATUS,
      MARITAL_STATUE
    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
  `;
  const params = [
    data.CARD_NO,
    data.EMP_NAME,
    data.FATHER_NAME,
    data.MOTHER_NAME,
    data.PERMANENT_ADDRESS,
    data.SEX,
    data.JOINING_DATE, // Should be YYYY-MM-DD string for MySQL DATE
    data.MOBILE,
    data.EMAIL,
    data.BLOOD_GROUP,
    data.PASSPORT_NO,
    data.PRESENT_ADDRESS,
    data.RELIGION,
    data.DATE_OF_BIRTH, // Should be YYYY-MM-DD string for MySQL DATE
    data.CONFIRMATION_DATE, // Should be YYYY-MM-DD string for MySQL DATE
    parseInt(data.DESIG_ID),
    parseInt(data.DEPT_ID),
    path,
    parseInt(data.COM_ID),
    data.EMP_STATUS,
    data.MARITAL_STATUE
  ];
  return executeQuery(sql, params);
};
module.exports.putDepartmentData = async (data) => {
  return executeQuery(
    `UPDATE hrm_department_info SET DEPT_NAME = '${data.DEPT_NAME}' WHERE DEPT_ID = ${data.DEPT_ID}`
  );
};
module.exports.putUserCreationData = async (data) => {
  console.log("put data", data);
  const rolesJson = JSON.stringify(data.roles);
  return executeQuery(
    `UPDATE usr_users_info SET EMAIL = '${data.EMAIL}',USER_STATUS = '${data.USER_STATUS}',USER_TYPE = '${data.USER_TYPE}',ROLES = '${rolesJson}' WHERE ID = '${data.id}'`
  );
};
module.exports.putRoleAccessUpdateData = async (data) => {
  return executeQuery(
    `UPDATE usr_role_master SET ROLE_NAME = '${data.ROLE_NAME}',ROLE_DESC = '${data.ROLE_DESC}',USER_ID = '${data.USER_ID}' WHERE ROLE_ID = '${data.ROLE_ID}'`
  );
};
module.exports.putDesignationData = async (data) => {
  return executeQuery(
    `UPDATE hrm_designation_info SET DESIG_NAME = '${data.DESIG_NAME}' WHERE DESIG_ID = ${data.DESIG_ID}`
  );
};
module.exports.putDocumentTypeData = async (data) => {
  return executeQuery(
    `UPDATE doa_document_type SET DOC_TYPE = '${data.DOC_TYPE}' WHERE DOC_NO = ${data.DOC_NO}`
  );
};
module.exports.putAddDocumentData = async (data) => {
  return executeQuery(
    `UPDATE doa_file_master SET DOC_TYPE = '${data.DOC_TYPE}',PROJECT_CODE = '${data.PROJECT_CODE}',BRANCH_ID = '${data.BRANCH_ID}',POLICY_NO = '${data.POLICY_NO}',FILE_NAME = '${data.FILE_NAME}',DEPT_ID = '${data.DEPT_ID}' WHERE TRAN_MST_ID = ${data.TRAN_MST_ID}`
  );
};
module.exports.putAddDocumentDetailsFileData = async (id, file, type, data) => {
  return executeQuery(
    `UPDATE doa_file_details SET FILE_PATH = '${file}',FILE_NAME = '${data}',FILE_TYPE='${type}' WHERE TRAN_DTL_ID = ${parseInt(
      id
    )}`
  );
};
module.exports.putProjectData = async (data) => {
  return executeQuery(
    `UPDATE hrm_project_info SET PROJECT_NAME = '${data.PROJECT_NAME}' WHERE PROJECT_CODE = ${data.PROJECT_CODE}`
  );
};
module.exports.putBranchData = async (data) => {
  return executeQuery(
    `UPDATE hrm_branch_info SET BRANCH_NAME = '${data.BRANCH_NAME}' WHERE BRANCH_ID = ${data.BRANCH_ID}`
  );
};
module.exports.putChangePasswordData = async (id, password) => {
  // console.log(id, password);
  return executeQuery(
    `UPDATE usr_users_info SET PASSWORD = '${password}' WHERE EMAIL = '${id}'`
  );
};
module.exports.putCompanyInfoData = async (data, file) => {
  // console.log(data, file);

  return executeQuery(
    `UPDATE hrm_company_info SET COMP_NAME = '${data.COMP_NAME}',SHORT_NAME = '${data.SHORT_NAME}',COMP_ADD = '${data.COMP_ADD}',COMP_PHONE = '${data.COMP_PHONE}',COMP_EMAIL = '${data.COMP_EMAIL}',COMP_WEB = '${data.COMP_WEB}',FAX = '${data.FAX}',COMP_ADD2 = '${data.COMP_ADD2}',LOGO='${file}' WHERE COM_ID = ${data.COM_ID}`
  );
};
module.exports.putCompanyInfowithoutFileData = async (data) => {
  return executeQuery(
    `UPDATE hrm_company_info SET COMP_NAME = '${data.COMP_NAME}', SHORT_NAME = '${data.SHORT_NAME}',COMP_ADD = '${data.COMP_ADD}',COMP_PHONE = '${data.COMP_PHONE}',COMP_EMAIL = '${data.COMP_EMAIL}',COMP_WEB = '${data.COMP_WEB}',FAX = '${data.FAX}',COMP_ADD2 = '${data.COMP_ADD2}' WHERE COM_ID = ${data.COM_ID}`
  );
};

module.exports.putEmployeeData = async (data) => {
  // MySQL: Use ? placeholders and pass params array
  const sql = `
    UPDATE hrm_employee_info SET
      CARD_NO = ?,
      EMP_NAME = ?,
      FATHER_NAME = ?,
      MOTHER_NAME = ?,
      EMP_STATUS = ?,
      PERMANENT_ADDRESS = ?,
      SEX = ?,
      JOINING_DATE = ?,
      EMP_MOBILE = ?,
      EMP_EMAIL = ?,
      BLOOD_GROUP = ?,
      PASSPORT_NO = ?,
      PRESENT_ADDRESS = ?,
      RELIGION = ?,
      DATE_OF_BIRTH = ?,
      CONFIRMATION_DATE = ?,
      DESIG_ID = ?,
      DEPT_ID = ?,
      PHOTO = ?
    WHERE EMPLOYEE_ID = ?
  `;
  const params = [
    data.CARD_NO,
    data.EMP_NAME,
    data.FATHER_NAME,
    data.MOTHER_NAME,
    data.EMP_STATUS,
    data.PERMANENT_ADDRESS,
    data.SEX,
    data.JOINING_DATE, // YYYY-MM-DD
    data.EMP_MOBILE,
    data.EMP_EMAIL,
    data.BLOOD_GROUP,
    data.PASSPORT_NO,
    data.PRESENT_ADDRESS,
    data.RELIGION,
    data.DATE_OF_BIRTH, // YYYY-MM-DD
    data.CONFIRMATION_DATE, // YYYY-MM-DD
    data.DESIG_ID,
    data.DEPT_ID,
    data.PHOTO,
    data.EMPLOYEE_ID
  ];
  return executeQuery(sql, params);
};

module.exports.deleteRoleAccessUpdateData = (role_ID) =>
  executeQuery(`DELETE FROM usr_role_detail WHERE ROLE_ID = ${role_ID}`);
