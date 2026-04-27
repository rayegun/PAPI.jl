import ..libpapi

PAPI_VERSION_NUMBER(maj,min,rev,inc) = (((maj)<<24) | ((min)<<16) | ((rev)<<8) | (inc))

const PAPI_NATIVE_MASK = 0x40000000 % Cint

const PAPI_PRESET_MASK = 0x80000000 % Cint

const PAPI_UE_MASK = 0xc0000000 % Cint
