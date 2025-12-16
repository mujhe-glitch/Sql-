DECLARE
	f NUMBER := &bigno;
	l NUMBER := &smallno;
	d NUMBER := &dif;
BEGIN 
	LOOP 
		IF d > 0 THEN 
			DBMS_OUTPUT.PUT(f || ' ');
			EXIT WHEN f <= l;
			f := f + d;
		ELSIF d < 0 THEN  
			DBMS_OUTPUT.PUT(l || ' ');
			EXIT WHEN l >= f;
			l := l - d;
		END IF;
	END LOOP;
	DBMS_OUTPUT.PUT_LINE(' ');
END;
/