
//result codes are strings for easy param translation
var/const
	ERROR_RSLT   = "e"
	SUCCESS_RSLT = "s"

var/const
	PARAM_TAG  = "#"    //must be distinguishable from data elements
	QUERY_PRM  = "#q"
	RESULT_PRM = "#r"
	MSG_PRM    = "#msg"
	HUBID_PRM  = "#hub"
	GAME_PRM   = "#g"
	SENDER_PRM = "#sender"
	RECIPIENT_PRM   = "#recipient"
	SUBJECT_PRM  = "#sub"
	MSGID_PRM    = "#msgid"
	REMOTE_ADDR_PRM = "#ra"

var/const
	ADD_SCORES_QRY = "as"
	GET_RANKS_QRY  = "gr"
	SEND_EMAIL_QRY = "se"
	AUTH_EMAIL_QRY = "auth"
	LOAD_HUBFILE_QRY = "hubfile"
	LOAD_SAVEFILE_QRY = "savefile"

var/const
	BYOND_HUB_TAG = "ByondHub"
