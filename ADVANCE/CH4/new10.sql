DECLARE 
	x VARCHAR2(50):='&strn';
	cs NUMBER;
	ca NUMBER;
	cn NUMBER;
BEGIN 
	ca := LENGTH(TRANSLATE(x,'#1234567890','#'))-1;
	cn := LENGTH(TRANSLATE(x,'#QWERTYUIOPASDFGHJKLZXCVBNMqwertyuiopasdfhjklzxcvbnm','#'))-1;
	cs := LENGTH(x) - (ca+cn);
	DBMS_OUTPUT.PUT(x);
	DBMS_OUTPUT.PUT(' contains ');
	DBMS_OUTPUT.PUT(case when ca!=0 then ca || ' alphabets ' end);
	DBMS_OUTPUT.PUT(case when cn!=0 then cn ||' numbers ' end);
	DBMS_OUTPUT.PUT(case when cs!=0 then cs ||' special characters' end);
	DBMS_OUTPUT.PUT_LINE(NULL);
END;
/
	