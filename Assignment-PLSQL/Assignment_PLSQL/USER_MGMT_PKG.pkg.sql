CREATE OR REPLACE PACKAGE USER_MGMT_PKG AS
 
    PROCEDURE activate_user(
        p_user_id IN NUMBER, 
        p_IS_ACTIVE IN VARCHAR2
    );
    PROCEDURE update_user(
        p_user_id       IN NUMBER,
        p_first_name    IN VARCHAR2,
        p_last_name     IN VARCHAR2,
        p_contact_email IN VARCHAR2,
        p_contact_phone IN VARCHAR2,
        p_modified_by   IN VARCHAR2
    );
    PROCEDURE upsert_user(
        p_user_id        IN NUMBER,
        p_first_name     IN VARCHAR2,
        p_last_name      IN VARCHAR2,
        p_contact_email  IN VARCHAR2,
        p_contact_phone  IN VARCHAR2,
        p_is_active      IN VARCHAR2 DEFAULT 'Y'
    );

END USER_MGMT_PKG;
/


CREATE OR REPLACE PACKAGE BODY user_mgmt_pkg AS
 
    PROCEDURE activate_user(p_user_id IN NUMBER, p_IS_ACTIVE IN VARCHAR2) IS
    BEGIN
        UPDATE pacs_user
        SET is_active = p_IS_ACTIVE,
            modified_by = USER,
            modified_dt = SYSDATE
        WHERE user_id = p_user_id;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20001, 'User not found for activation.');
        END IF;
    END activate_user;

    PROCEDURE update_user(
        p_user_id       IN NUMBER,
        p_first_name    IN VARCHAR2,
        p_last_name     IN VARCHAR2,
        p_contact_email IN VARCHAR2,
        p_contact_phone IN VARCHAR2,
        p_modified_by   IN VARCHAR2
    ) IS
    BEGIN
        UPDATE pacs_user
        SET first_name    = p_first_name,
            last_name     = p_last_name,
            contact_email = p_contact_email,
            contact_phone = p_contact_phone,
            modified_by   = p_modified_by,
            modified_dt   = SYSDATE
        WHERE user_id = p_user_id;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20002, 'User not found for update.');
        END IF;
    END update_user;

    PROCEDURE upsert_user(
        p_user_id        IN NUMBER,
        p_first_name     IN VARCHAR2,
        p_last_name      IN VARCHAR2,
        p_contact_email  IN VARCHAR2,
        p_contact_phone  IN VARCHAR2,
        p_is_active      IN VARCHAR2 DEFAULT 'Y'
    ) IS
    BEGIN
        -- Try inserting
        INSERT INTO pacs_user (
            user_id, first_name, last_name, contact_email, contact_phone,
            is_active, created_by, created_dt
        ) VALUES (
            p_user_id, p_first_name, p_last_name, p_contact_email, p_contact_phone,
            p_is_active, USER, SYSDATE
        );

        DBMS_OUTPUT.PUT_LINE('Inserted new user with ID: ' || p_user_id);

    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            -- User already exists, update instead
            UPDATE pacs_user
            SET first_name    = p_first_name,
                last_name     = p_last_name,
                contact_email = p_contact_email,
                contact_phone = p_contact_phone,
                is_active     = p_is_active,
                modified_by   = USER,
                modified_dt   = SYSDATE
            WHERE user_id = p_user_id;

            IF SQL%ROWCOUNT = 0 THEN
                RAISE_APPLICATION_ERROR(-20003, 'User not found for update after insert failed.');
            END IF;

            DBMS_OUTPUT.PUT_LINE('Updated existing user with ID: ' || p_user_id);

        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error in UPSERT_USER: ' || SQLERRM);
            RAISE;
    END upsert_user;

END user_mgmt_pkg;
/
