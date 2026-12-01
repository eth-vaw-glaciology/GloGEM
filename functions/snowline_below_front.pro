; *************************************************************
; snowline_below_front
;
; Snowline [m a.s.l.] with snowline_ext_depth > 0: the LOWEST snow-covered band (sno > snow_min) among
; the glacier's ice bands, its own bands below its lowest ice band (all its bands once it has no ice) and
; the ground bands of procedures/processing/snowline_extension.pro. Bands below zmin (sea level, or the
; glacier's valley floor with snowline_ext_valley) are ignored. snow_min (m w.e.) is set in
; snowline_extension.pro, so that a trace of fresh snow does not count as snow cover.
; Without snow cover anywhere: the highest ice band (the snowline is above the glacier), else fallback.
; *************************************************************

function snowline_below_front, sno, gl, elev, noval, sx_n, sx_sno, sx_elev, zmin, fallback, snow_min
  compile_opt idl2
  ice = where(gl ne noval, n_ice)
  if n_ice gt 0 then n_dom = ice[0] else n_dom = n_elements(gl)
  z = [] & s = []
  if sx_n gt 0 then begin
    z = [z, reform(sx_elev, sx_n)] & s = [s, reform(sx_sno, sx_n)]
  endif
  if n_dom gt 0 then begin
    z = [z, reform(elev[0 : n_dom - 1], n_dom)] & s = [s, reform(sno[0 : n_dom - 1], n_dom)]
  endif
  if n_ice gt 0 then begin
    z = [z, reform(gl[ice], n_ice)] & s = [s, reform(sno[ice], n_ice)]
  endif
  if n_elements(z) eq 0 then return, fallback
  land = where(z ge zmin, n_land)
  if n_land eq 0 then return, fallback
  z = z[land] & s = s[land]
  covered = where(s gt snow_min, n_covered)
  if n_covered gt 0 then return, min(z[covered])
  if n_ice gt 0 then return, max(gl[ice])
  return, fallback
end
