local P = {}
if _REQUIREDNAME == nil then Grail = p
else _G[_REQUIREDNAME] = P end

require("unicode")
require("math")

function char_from_rect (left, right, top, bottom, cx, cy)
  x = cx*2
  y = cy*4
  rl = left-cx
  rr = right-cx
  rt = top-cy
  rb = bottom-cy

  if rr < 0 or rl > 1 or rb > 3 or rt < 0 then return " " end

  local bits = 2^rb - 2^rt

  if rl < 1 then  bits = bits*17
    elseif rl == 1 and rr > 1 then  bits = bits*16
    else return " " end
  end 
end
