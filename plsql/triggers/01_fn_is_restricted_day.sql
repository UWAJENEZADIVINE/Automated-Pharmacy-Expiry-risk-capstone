/*
Name: Uwajeneza Divine
Student ID: 20251SEN234
Group: D Friday
Project: Automated Pharmacy Supply Chain and Expiry Risk Monitoring
Script: 01_fn_is_restricted_day.sql
Purpose: Check registered public holidays and weekdays.
*/

CREATE OR REPLACE FUNCTION DIVINE_ADMIN.FN_IS_RESTRICTED_DAY (
    P_CHECK_DATE IN DATE DEFAULT SYSDATE
)
RETURN VARCHAR2
AUTHID DEFINER
IS
    V_DAY VARCHAR2(3);
    V_HOLIDAY_COUNT NUMBER;
BEGIN
    -- Check registered public holidays first
    SELECT COUNT(*)
    INTO V_HOLIDAY_COUNT
    FROM DIVINE_ADMIN.HOLIDAYS
    WHERE HOLIDAY_DATE >= TRUNC(P_CHECK_DATE)
      AND HOLIDAY_DATE < TRUNC(P_CHECK_DATE) + 1;

    IF V_HOLIDAY_COUNT > 0 THEN
        RETURN 'PUBLIC_HOLIDAY';
    END IF;

    -- Check weekdays
    V_DAY := TO_CHAR(
        TRUNC(P_CHECK_DATE),
        'DY',
        'NLS_DATE_LANGUAGE=ENGLISH'
    );

    IF V_DAY IN ('MON', 'TUE', 'WED', 'THU', 'FRI') THEN
        RETURN 'WEEKDAY';
    END IF;

    RETURN 'ALLOWED_DAY';
END;
/