import Tunes.Basic

namespace Tunes

theorem S0_1_3_7 : IsLongest [0, 1, 3, 7] 50 :=
  isLongest [1, 7, 0, 7, 3, 3, 7, 7, 1, 3, 1, 1, 7, 0, 0, 1, 3, 1, 1, 0, 0, 3, 0, 0, 3, 3, 7, 1, 0, 1, 3, 3, 1, 1, 7, 0, 7, 7, 1, 0, 3, 7, 3, 7, 7, 0, 0, 3, 3, 0] (include_str "../../certs/S0_1_3_7.lrat") (by decide) (by native_decide)

end Tunes
