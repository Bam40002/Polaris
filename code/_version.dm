#if DM_VERSION < 515

#define call_ext(ARGS...) call(ARGS)

/proc/ceil(number)
	return -round(-number)

/proc/floor(number)
	return round(number)

/proc/fract(number)
	return number - trunc(number)

/proc/ftime()
	throw EXCEPTION("ftime not available below 515")

/proc/get_steps_to()
	throw EXCEPTION("get_steps_to not available below 515")

/proc/isinf(number)
	return number == POSITIVE_INFINITY || number == NEGATIVE_INFINITY

/proc/isnan(number)
	return isnum(number) && number != number

/proc/ispointer()
	throw EXCEPTION("ispointer not available below 515")

/proc/nameof(thing)
	throw EXCEPTION("nameof not available below 515")

/proc/noise_hash()
	throw EXCEPTION("noise_hash not available below 515")

/proc/refcount(datum)
	throw EXCEPTION("refcount not available below 515")

/proc/trimtext(text)
	var/static/regex/pattern
	if (!pattern)
		pattern = regex(@"^\s*(.*?)\s*$", "g")
	return replacetext_char(text, pattern, "$1")

/proc/trunc(number)
	if (number < 0)
		return -round(-number)
	return round(number)

/client/proc/RenderIcon(atom)
	throw EXCEPTION("client::RenderIcon() not available below 515")

/* lists cannot have new procs. But if they could:
/list/proc/RemoveAll()
	var/result = 0
	for (var/entry in args)
		while (Remove(entry))
			++result
	return result
*/

#define ANIMATION_SLICE 8
#define ANIMATION_CONTINUE 512

#define JSON_PRETTY_PRINT 1

#define JSON_STRICT 1
#define JSON_ALLOW_COMMENTS 2

#endif

// So we want to have compile time guarantees these procs exist on local type, unfortunately 515 killed the .proc/procname syntax so we have to use nameof()
#if DM_VERSION < 515
/// Call by name proc reference, checks if the proc exists on this type or as a global proc
#define PROC_REF(X) (.proc/##X)
/// Call by name proc reference, checks if the proc exists on given type or as a global proc
#define TYPE_PROC_REF(TYPE, X) (##TYPE.proc/##X)
/// Call by name proc reference, checks if the proc is existing global proc
#define GLOBAL_PROC_REF(X) (/proc/##X)
#else
/// Call by name proc reference, checks if the proc exists on this type or as a global proc
#define PROC_REF(X) (nameof(.proc/##X))
/// Call by name proc reference, checks if the proc exists on given type or as a global proc
#define TYPE_PROC_REF(TYPE, X) (nameof(##TYPE.proc/##X))
/// Call by name proc reference, checks if the proc is existing global proc
#define GLOBAL_PROC_REF(X) (/proc/##X)
#endif
