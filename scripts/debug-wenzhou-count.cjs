const { execFileSync } = require("node:child_process");

const exe = "C:/Program Files/MySQL/MySQL Server 8.4/bin/mysql.exe";
const base = [
  "-h192.168.2.29",
  "-P3306",
  "-ualarm_readonly",
  "-pHuaiye@2020**",
  "-Dvideopool",
  "--batch",
  "--raw",
  "--skip-column-names",
];

function run(sql) {
  return execFileSync(exe, base.concat(["-e", sql]), { encoding: "utf8" });
}

const q1 = `
WITH RECURSIVE rt AS (
  SELECT CODE, NAME, PCODE
  FROM district_dic
  WHERE NAME='温州市' OR NAME LIKE '%温州市%'
  UNION ALL
  SELECT d.CODE, d.NAME, d.PCODE
  FROM district_dic d
  INNER JOIN rt ON d.PCODE=rt.CODE
)
SELECT CODE, NAME, PCODE
FROM rt
ORDER BY CODE
LIMIT 80;
`;

const q2 = `
SELECT AREA_CODE, COUNT(1) AS c
FROM vp_ai_device_alarm_202407051317_bak
WHERE ALARM_TIME>='2024-01-01 00:00:00'
  AND ALARM_TIME<'2025-01-01 00:00:00'
  AND AREA_CODE LIKE '3303%'
GROUP BY AREA_CODE
ORDER BY c DESC
LIMIT 30;
`;

const q3 = `
SELECT AREA_CODE, COUNT(1) AS c
FROM vp_ai_device_alarm_202407051317_bak
WHERE ALARM_TIME>='2024-01-01 00:00:00'
  AND ALARM_TIME<'2025-01-01 00:00:00'
GROUP BY AREA_CODE
ORDER BY c DESC
LIMIT 30;
`;

const q4 = `
SELECT COUNT(1)
FROM vp_ai_device_alarm_202407051317_bak
WHERE ALARM_TIME>='2024-01-01 00:00:00'
  AND ALARM_TIME<'2025-01-01 00:00:00'
  AND CHANNEL_NAME LIKE '%温州%';
`;

const q5 = `
SELECT COUNT(1)
FROM vp_ai_device_alarm_202407051317_bak
WHERE ALARM_TIME>='2024-01-01 00:00:00'
  AND ALARM_TIME<'2025-01-01 00:00:00'
  AND DEV_NAME LIKE '%温州%';
`;

console.log("--- matched district codes for 温州市 ---");
console.log(run(q1));
console.log("--- alarm rows with AREA_CODE like 3303% in 2024 ---");
console.log(run(q2));
console.log("--- top AREA_CODE rows in 2024 ---");
console.log(run(q3));
console.log("--- CHANNEL_NAME contains 温州 (2024) ---");
console.log(run(q4));
console.log("--- DEV_NAME contains 温州 (2024) ---");
console.log(run(q5));
