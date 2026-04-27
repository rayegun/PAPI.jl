
# function Base.propertynames(x::_papi_all_thr_spec, private::Bool = false)
#     (:num, :id, :data, if private
#             fieldnames(typeof(x))
#         else
#             ()
#         end...)
# end
#
# function Base.propertynames(x::_papi_sprofil, private::Bool = false)
#     (:pr_base, :pr_size, :pr_off, :pr_scale, if private
#             fieldnames(typeof(x))
#         else
#             ()
#         end...)
# end
#
#
# function Base.propertynames(x::_papi_itimer_option, private::Bool = false)
#     (:itimer_num, :itimer_sig, :ns, :flags, if private
#             fieldnames(typeof(x))
#         else
#             ()
#         end...)
# end
#
# function Base.propertynames(x::_papi_inherit_option, private::Bool = false)
#     (:eventset, :inherit, if private
#             fieldnames(typeof(x))
#         else
#             ()
#         end...)
# end
#
# function Base.propertynames(x::_papi_domain_option, private::Bool = false)
#     (:def_cidx, :eventset, :domain, if private
#             fieldnames(typeof(x))
#         else
#             ()
#         end...)
# end
