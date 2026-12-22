import Tunes.Basic

namespace Tunes

theorem S0_1_6_7 : IsLongest [0, 1, 6, 7] 29 :=
  isLongest [7, 6, 7, 1, 1, 7, 0, 6, 1, 6, 0, 0, 6, 7, 1, 0, 1, 7, 7, 1, 6, 0, 7, 0, 6, 6, 0, 1, 0] (include_str "../../certs/S0_1_6_7.lrat") (by decide) (by native_decide)

end Tunes
