*** Settings ***
Library			RemoteSwingLibrary	debug=True
Library			String


*** Keywords ***
Reset Calculator
	Select Window   	Calculator
	Push Button     	button_C
	
Display should show
	[Arguments]		${expected_text}
	${displayed_text}=	Get Text Field Value    display
	Should Be Equal As Strings    ${displayed_text}    ${expected_text}
	
Verify display after input without equals
	[Arguments]				${expected_text}	${digits_string}
	Push Button     		button_C
	@{digits_list}=		Split String To Characters	${digits_string}
	FOR		${digit}	IN	@{digits_list}
		Push Button     	button_${digit}
	END
	Display should show		${expected_text}

Verify display after input and equals
	[Arguments]				${expected_text}	${digits_string}
	Push Button     		button_C
	@{digits_list}=		Split String To Characters	${digits_string}
	FOR		${digit}	IN	@{digits_list}
		Push Button     	button_${digit}
	END
	Push Button				button_=
	Display should show		${expected_text}