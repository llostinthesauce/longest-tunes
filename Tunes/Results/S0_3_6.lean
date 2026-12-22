import Tunes.Basic

namespace Tunes

theorem S0_3_6 : IsLongest [0, 3, 6] 17 :=
  isLongest [3, 3, 0, 3, 3, 6, 0, 0, 6, 3, 6, 3, 3, 6, 6, 0, 3] (include_str "../../certs/S0_3_6.lrat") (by decide) (by native_decide)

end Tunes
