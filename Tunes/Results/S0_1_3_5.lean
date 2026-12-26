import Tunes.Basic

namespace Tunes

theorem S0_1_3_5 : IsLongest [0, 1, 3, 5] 52 :=
  isLongest [3, 3, 0, 0, 3, 5, 3, 5, 1, 3, 3, 5, 1, 3, 0, 3, 0, 0, 1, 5, 1, 0, 0, 5, 0, 5, 1, 1, 5, 5, 1, 1, 5, 0, 5, 0, 0, 1, 0, 1, 3, 3, 5, 3, 3, 1, 5, 0, 5, 1, 3, 3] (include_str "../../certs/S0_1_3_5.lrat") (by decide) (by native_decide)

end Tunes
