const PAPI_LIB_VERSION = Cint(21)

get_option(opt, ptr) = API.PAPI_get_opt(opt, ptr)

function version()
    ver = get_option(PAPI_LIB_VERSION, C_NULL)
    major = ver >> 24
    minor = ver >> 16 & (1 << 8 - 1)
    patch = ver & (1 << 8 - 1)
    VersionNumber(major, minor, patch)
end
