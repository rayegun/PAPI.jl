# adapted from papiStdEventDefs.h
# @enum(Preset::Cint,
#     L1_DCM = API.PAPI_PRESET_MASK,  # Level 1 data cache misses
#     L1_ICM,  # Level 1 instruction cache misses
#     L2_DCM,  # Level 2 data cache misses
#     L2_ICM,  # Level 2 instruction cache misses
#     L3_DCM,  # Level 3 data cache misses
#     L3_ICM,  # Level 3 instruction cache misses
#     L1_TCM,  # Level 1 total cache misses
#     L2_TCM,  # Level 2 total cache misses
#     L3_TCM,  # Level 3 total cache misses
#     CA_SNP,  # Snoops
#     CA_SHR,  # Request for shared cache line (SMP)
#     CA_CLN,  # Request for clean cache line (SMP)
#     CA_INV,  # Request for cache line Invalidation (SMP)
#     CA_ITV,  # Request for cache line Intervention (SMP)
#     L3_LDM,  # Level 3 load misses
#     L3_STM,  # Level 3 store misses
#     BRU_IDL, # Cycles branch units are idle
#     FXU_IDL, # Cycles integer units are idle
#     FPU_IDL, # Cycles floating point units are idle
#     LSU_IDL, # Cycles load/store units are idle
#     TLB_DM,  # Data translation lookaside buffer misses
#     TLB_IM,  # Instr translation lookaside buffer misses
#     TLB_TL,  # Total translation lookaside buffer misses
#     L1_LDM,  # Level 1 load misses
#     L1_STM,  # Level 1 store misses
#     L2_LDM,  # Level 2 load misses
#     L2_STM,  # Level 2 store misses
#     BTAC_M,  # BTAC miss
#     PRF_DM,  # Prefetch data instruction caused a miss
#     L3_DCH,  # Level 3 Data Cache Hit
#     TLB_SD,  # Xlation lookaside buffer shootdowns (SMP)
#     CSR_FAL, # Failed store conditional instructions
#     CSR_SUC, # Successful store conditional instructions
#     CSR_TOT, # Total store conditional instructions
#     MEM_SCY, # Cycles Stalled Waiting for Memory Access
#     MEM_RCY, # Cycles Stalled Waiting for Memory Read
#     MEM_WCY, # Cycles Stalled Waiting for Memory Write
#     STL_ICY, # Cycles with No Instruction Issue
#     FUL_ICY, # Cycles with Maximum Instruction Issue
#     STL_CCY, # Cycles with No Instruction Completion
#     FUL_CCY, # Cycles with Maximum Instruction Completion
#     HW_INT,  # Hardware interrupts
#     BR_UCN,  # Unconditional branch instructions executed
#     BR_CN,   # Conditional branch instructions executed
#     BR_TKN,  # Conditional branch instructions taken
#     BR_NTK,  # Conditional branch instructions not taken
#     BR_MSP,  # Conditional branch instructions mispred
#     BR_PRC,  # Conditional branch instructions corr. pred
#     FMA_INS, # FMA instructions completed
#     TOT_IIS, # Total instructions issued
#     TOT_INS, # Total instructions executed
#     INT_INS, # Integer instructions executed executed
#     FP_INS,  # Floating point instructions executed
#     LD_INS,  # Load instructions executed
#     SR_INS,  # Store instructions executed
#     BR_INS,  # Total branch instructions executed
#     VEC_INS, # Vector/SIMD instructions executed (could include integer)
#     RES_STL, # Cycles processor is stalled on resource
#     FP_STAL, # Cycles any FP units are stalled
#     TOT_CYC, # Total cycles executed
#     LST_INS, # Total load/store inst. executed
#     SYC_INS, # Sync. inst. executed
#     L1_DCH,  # L1 D Cache Hit
#     L2_DCH,  # L2 D Cache Hit
#     L1_DCA,  # L1 D Cache Access
#     L2_DCA,  # L2 D Cache Access
#     L3_DCA,  # L3 D Cache Access
#     L1_DCR,  # L1 D Cache Read
#     L2_DCR,  # L2 D Cache Read
#     L3_DCR,  # L3 D Cachee Read
#     L1_DCW,  # L1 D Cache Write
#     L2_DCW,  # L2 D Cache Write
#     L3_DCW,  # L3 D Cache Write
#     L1_ICH,  # L1 instruction cache hits
#     L2_ICH,  # L2 instruction cache hits
#     L3_ICH,  # L3 instruction cache hits
#     L1_ICA,  # L1 instruction cache accesses
#     L2_ICA,  # L2 instruction cache accesses
#     L3_ICA,  # L3 instruction cache accesses
#     L1_ICR,  # L1 instruction cache reads
#     L2_ICR,  # L2 instruction cache reads
#     L3_ICR,  # L3 instruction cache reads
#     L1_ICW,  # L1 instruction cache writes
#     L2_ICW,  # L2 instruction cache writes
#     L3_ICW,  # L3 instruction cache writes
#     L1_TCH,  # L1 total cache hits
#     L2_TCH,  # L2 total cache hits
#     L3_TCH,  # L3 total cache hits
#     L1_TCA,  # L1 total cache accesses
#     L2_TCA,  # L2 total cache accesses
#     L3_TCA,  # L3 total cache accesses
#     L1_TCR,  # L1 total cache reads
#     L2_TCR,  # L2 total cache reads
#     L3_TCR,  # L3 total cache reads
#     L1_TCW,  # L1 total cachee writes
#     L2_TCW,  # L2 total cache writes
#     L3_TCW,  # L3 total cache writes
#     FML_INS, # FM ins
#     FAD_INS, # FA ins
#     FDV_INS, # FD ins
#     FSQ_INS, # FSq ins
#     FNV_INS, # Finv ins
#     FP_OPS,  # Floating point operations executed
#     SP_OPS,  # Floating point operations executed; optimized to count scaled single precision vector operations
#     DP_OPS,  # Floating point operations executed; optimized to count scaled double precision vector operations
#     VEC_SP,  # Single precision vector/SIMD instructions
#     VEC_DP,  # Double precision vector/SIMD instructions
#     REF_CYC, # Reference clock cycles
#     END      # This should always be last!
# )

struct Event
    i::Cint
end
Event(i::Cuint) = Event(i % Cint)
Base.convert(::Type{Event}, i::Union{Cuint, Cint}) = Event(i % Cint)
Base.convert(::Type{Cint}, e::Event) = e.i
Base.convert(::Type{Cuint}, e::Event) = e.i % Cuint


const L1_DCM = Event(API.PAPI_L1_DCM)  # Level 1 data cache misses
const L1_ICM = Event(API.PAPI_L1_ICM)  # Level 1 instruction cache misses
const L2_DCM = Event(API.PAPI_L2_DCM)  # Level 2 data cache misses
const L2_ICM = Event(API.PAPI_L2_ICM)  # Level 2 instruction cache misses
const L3_DCM = Event(API.PAPI_L3_DCM)  # Level 3 data cache misses
const L3_ICM = Event(API.PAPI_L3_ICM)  # Level 3 instruction cache misses
const L1_TCM = Event(API.PAPI_L1_TCM)  # Level 1 total cache misses
const L2_TCM = Event(API.PAPI_L2_TCM)  # Level 2 total cache misses
const L3_TCM = Event(API.PAPI_L3_TCM)  # Level 3 total cache misses
const CA_SNP = Event(API.PAPI_CA_SNP)  # Snoops
const CA_SHR = Event(API.PAPI_CA_SHR)  # Request for shared cache line (SMP)
const CA_CLN = Event(API.PAPI_CA_CLN)  # Request for clean cache line (SMP)
const CA_INV = Event(API.PAPI_CA_INV)  # Request for cache line Invalidation (SMP)
const CA_ITV = Event(API.PAPI_CA_ITV)  # Request for cache line Intervention (SMP)
const L3_LDM = Event(API.PAPI_L3_LDM)  # Level 3 load misses
const L3_STM = Event(API.PAPI_L3_STM)  # Level 3 store misses
const BRU_IDL = Event(API.PAPI_BRU_IDL) # Cycles branch units are idle
const FXU_IDL = Event(API.PAPI_FXU_IDL) # Cycles integer units are idle
const FPU_IDL = Event(API.PAPI_FPU_IDL) # Cycles floating point units are idle
const LSU_IDL = Event(API.PAPI_LSU_IDL) # Cycles load/store units are idle
const TLB_DM = Event(API.PAPI_TLB_DM)  # Data translation lookaside buffer misses
const TLB_IM = Event(API.PAPI_TLB_IM)  # Instr translation lookaside buffer misses
const TLB_TL = Event(API.PAPI_TLB_TL)  # Total translation lookaside buffer misses
const L1_LDM = Event(API.PAPI_L1_LDM)  # Level 1 load misses
const L1_STM = Event(API.PAPI_L1_STM)  # Level 1 store misses
const L2_LDM = Event(API.PAPI_L2_LDM)  # Level 2 load misses
const L2_STM = Event(API.PAPI_L2_STM)  # Level 2 store misses
const BTAC_M = Event(API.PAPI_BTAC_M)  # BTAC miss
const PRF_DM = Event(API.PAPI_PRF_DM)  # Prefetch data instruction caused a miss
const L3_DCH = Event(API.PAPI_L3_DCH)  # Level 3 Data Cache Hit
const TLB_SD = Event(API.PAPI_TLB_SD)  # Xlation lookaside buffer shootdowns (SMP)
const CSR_FAL = Event(API.PAPI_CSR_FAL) # Failed store conditional instructions
const CSR_SUC = Event(API.PAPI_CSR_SUC) # Successful store conditional instructions
const CSR_TOT = Event(API.PAPI_CSR_TOT) # Total store conditional instructions
const MEM_SCY = Event(API.PAPI_MEM_SCY) # Cycles Stalled Waiting for Memory Access
const MEM_RCY = Event(API.PAPI_MEM_RCY) # Cycles Stalled Waiting for Memory Read
const MEM_WCY = Event(API.PAPI_MEM_WCY) # Cycles Stalled Waiting for Memory Write
const STL_ICY = Event(API.PAPI_STL_ICY) # Cycles with No Instruction Issue
const FUL_ICY = Event(API.PAPI_FUL_ICY) # Cycles with Maximum Instruction Issue
const STL_CCY = Event(API.PAPI_STL_CCY) # Cycles with No Instruction Completion
const FUL_CCY = Event(API.PAPI_FUL_CCY) # Cycles with Maximum Instruction Completion
const HW_INT = Event(API.PAPI_HW_INT)  # Hardware interrupts
const BR_UCN = Event(API.PAPI_BR_UCN)  # Unconditional branch instructions executed
const BR_CN = Event(API.PAPI_BR_CN)   # Conditional branch instructions executed
const BR_TKN = Event(API.PAPI_BR_TKN)  # Conditional branch instructions taken
const BR_NTK = Event(API.PAPI_BR_NTK)  # Conditional branch instructions not taken
const BR_MSP = Event(API.PAPI_BR_MSP)  # Conditional branch instructions mispred
const BR_PRC = Event(API.PAPI_BR_PRC)  # Conditional branch instructions corr. pred
const FMA_INS = Event(API.PAPI_FMA_INS) # FMA instructions completed
const TOT_IIS = Event(API.PAPI_TOT_IIS) # Total instructions issued
const TOT_INS = Event(API.PAPI_TOT_INS) # Total instructions executed
const INT_INS = Event(API.PAPI_INT_INS) # Integer instructions executed executed
const FP_INS = Event(API.PAPI_FP_INS)  # Floating point instructions executed
const LD_INS = Event(API.PAPI_LD_INS)  # Load instructions executed
const SR_INS = Event(API.PAPI_SR_INS)  # Store instructions executed
const BR_INS = Event(API.PAPI_BR_INS)  # Total branch instructions executed
const VEC_INS = Event(API.PAPI_VEC_INS) # Vector/SIMD instructions executed (could include integer)
const RES_STL = Event(API.PAPI_RES_STL) # Cycles processor is stalled on resource
const FP_STAL = Event(API.PAPI_FP_STAL) # Cycles any FP units are stalled
const TOT_CYC = Event(API.PAPI_TOT_CYC) # Total cycles executed
const LST_INS = Event(API.PAPI_LST_INS) # Total load/store inst. executed
const SYC_INS = Event(API.PAPI_SYC_INS) # Sync. inst. executed
const L1_DCH = Event(API.PAPI_L1_DCH)  # L1 D Cache Hit
const L2_DCH = Event(API.PAPI_L2_DCH)  # L2 D Cache Hit
const L1_DCA = Event(API.PAPI_L1_DCA)  # L1 D Cache Access
const L2_DCA = Event(API.PAPI_L2_DCA)  # L2 D Cache Access
const L3_DCA = Event(API.PAPI_L3_DCA)  # L3 D Cache Access
const L1_DCR = Event(API.PAPI_L1_DCR)  # L1 D Cache Read
const L2_DCR = Event(API.PAPI_L2_DCR)  # L2 D Cache Read
const L3_DCR = Event(API.PAPI_L3_DCR)  # L3 D Cachee Read
const L1_DCW = Event(API.PAPI_L1_DCW)  # L1 D Cache Write
const L2_DCW = Event(API.PAPI_L2_DCW)  # L2 D Cache Write
const L3_DCW = Event(API.PAPI_L3_DCW)  # L3 D Cache Write
const L1_ICH = Event(API.PAPI_L1_ICH)  # L1 instruction cache hits
const L2_ICH = Event(API.PAPI_L2_ICH)  # L2 instruction cache hits
const L3_ICH = Event(API.PAPI_L3_ICH)  # L3 instruction cache hits
const L1_ICA = Event(API.PAPI_L1_ICA)  # L1 instruction cache accesses
const L2_ICA = Event(API.PAPI_L2_ICA)  # L2 instruction cache accesses
const L3_ICA = Event(API.PAPI_L3_ICA)  # L3 instruction cache accesses
const L1_ICR = Event(API.PAPI_L1_ICR)  # L1 instruction cache reads
const L2_ICR = Event(API.PAPI_L2_ICR)  # L2 instruction cache reads
const L3_ICR = Event(API.PAPI_L3_ICR)  # L3 instruction cache reads
const L1_ICW = Event(API.PAPI_L1_ICW)  # L1 instruction cache writes
const L2_ICW = Event(API.PAPI_L2_ICW)  # L2 instruction cache writes
const L3_ICW = Event(API.PAPI_L3_ICW)  # L3 instruction cache writes
const L1_TCH = Event(API.PAPI_L1_TCH)  # L1 total cache hits
const L2_TCH = Event(API.PAPI_L2_TCH)  # L2 total cache hits
const L3_TCH = Event(API.PAPI_L3_TCH)  # L3 total cache hits
const L1_TCA = Event(API.PAPI_L1_TCA)  # L1 total cache accesses
const L2_TCA = Event(API.PAPI_L2_TCA)  # L2 total cache accesses
const L3_TCA = Event(API.PAPI_L3_TCA)  # L3 total cache accesses
const L1_TCR = Event(API.PAPI_L1_TCR)  # L1 total cache reads
const L2_TCR = Event(API.PAPI_L2_TCR)  # L2 total cache reads
const L3_TCR = Event(API.PAPI_L3_TCR)  # L3 total cache reads
const L1_TCW = Event(API.PAPI_L1_TCW)  # L1 total cachee writes
const L2_TCW = Event(API.PAPI_L2_TCW)  # L2 total cache writes
const L3_TCW = Event(API.PAPI_L3_TCW)  # L3 total cache writes
const FML_INS = Event(API.PAPI_FML_INS) # FM ins
const FAD_INS = Event(API.PAPI_FAD_INS) # FA ins
const FDV_INS = Event(API.PAPI_FDV_INS) # FD ins
const FSQ_INS = Event(API.PAPI_FSQ_INS) # FSq ins
const FNV_INS = Event(API.PAPI_FNV_INS) # Finv ins
const FP_OPS = Event(API.PAPI_FP_OPS)  # Floating point operations executed
const SP_OPS = Event(API.PAPI_SP_OPS)  # Floating point operations executed; optimized to count scaled single precision vector operations
const DP_OPS = Event(API.PAPI_DP_OPS)  # Floating point operations executed; optimized to count scaled double precision vector operations
const VEC_SP = Event(API.PAPI_VEC_SP)  # Single precision vector/SIMD instructions
const VEC_DP = Event(API.PAPI_VEC_DP)  # Double precision vector/SIMD instructions
const REF_CYC = Event(API.PAPI_REF_CYC) # Reference clock cycles
const END = Event(API.PAPI_END)      # This should always be last!

Presets = (
    L1_DCM,L1_ICM,L2_DCM,L2_ICM,L3_DCM,L3_ICM,L1_TCM,L2_TCM,L3_TCM,CA_SNP,CA_SHR,CA_CLN,
    CA_INV,CA_ITV,L3_LDM,L3_STM,BRU_IDL,FXU_IDL,FPU_IDL,LSU_IDL,TLB_DM,TLB_IM,TLB_TL,L1_LDM,
    L1_STM,L2_LDM,L2_STM,BTAC_M,PRF_DM,L3_DCH,TLB_SD,CSR_FAL,CSR_SUC,CSR_TOT,MEM_SCY,
    MEM_RCY,MEM_WCY,STL_ICY,FUL_ICY,STL_CCY,FUL_CCY,HW_INT,BR_UCN,BR_CN,BR_TKN,BR_NTK,
    BR_MSP,BR_PRC,FMA_INS,TOT_IIS,TOT_INS,INT_INS,FP_INS,LD_INS,SR_INS,BR_INS,VEC_INS,
    RES_STL,FP_STAL,TOT_CYC,LST_INS,SYC_INS,L1_DCH,L2_DCH,L1_DCA,L2_DCA,L3_DCA,L1_DCR,
    L2_DCR,L3_DCR,L1_DCW,L2_DCW,L3_DCW,L1_ICH,L2_ICH,L3_ICH,L1_ICA,L2_ICA,L3_ICA,L1_ICR,
    L2_ICR,L3_ICR,L1_ICW,L2_ICW,L3_ICW,L1_TCH,L2_TCH,L3_TCH,L1_TCA,L2_TCA,L3_TCA,L1_TCR,
    L2_TCR,L3_TCR,L1_TCW,L2_TCW,L3_TCW,FML_INS,FAD_INS,FDV_INS,FSQ_INS,FNV_INS,FP_OPS,
    SP_OPS,DP_OPS,VEC_SP,VEC_DP,REF_CYC,END
)
# TODO: VERIFY

is_preset(evt::Event) = (
    (Cuint(evt) & API.PAPI_PRESET_MASK) != 0) &&
    ((Cuint(evt) & API.PAPI_NATIVE_MASK) == 0
)
is_native(evt::Event) = (
    (Cuint(evt) & API.PAPI_PRESET_MASK) == 0) &&
    ((Cuint(evt) & API.PAPI_NATIVE_MASK) != 0
)

function exists(evt::Event)
    errcode = API.PAPI_query_event(evt)
	if errcode != PAPI_OK && errcode != PAPI_ENOEVNT
		throw(PAPIError(errcode))
	end
    return errcode == PAPI_OK
end

"""
    event_to_name(evt::Event)

Converts an event into a name.
"""
function event_to_name(evt::Event)
	str_buf = Vector{UInt8}(undef,PAPI_MAX_STR_LEN)
	@papichk API.PAPI_event_code_to_name(evt, str_buf)
	unsafe_string(pointer(str_buf))
end

"""
    name_to_event(evt::Event)

Converts event name into an event
"""
function name_to_event(name::AbstractString)
    evt = Ref{Event}()
    @papichk API.PAPI_event_name_to_code(name, evt)
    return evt[]
end

function Base.show(io::IO, evt::Event)
  name = event_to_name(evt)
  print(io, name)
end

"""
    available_presets()

Returns a list of the presets available on the current platform.
"""
available_presets() = filter(exists, Presets)

macro event_str(n)
    quote name_to_event($n) end
end
