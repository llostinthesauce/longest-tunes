import Tunes.Basic

namespace Tunes

theorem S0_1_3_6 : IsLongest [0, 1, 3, 6] 40 :=
  isLongest [3, 3, 6, 1, 3, 1, 3, 6, 1, 1, 3, 6, 1, 3, 1, 3, 0, 6, 1, 6, 0, 0, 6, 3, 6, 0, 1, 3, 3, 1, 1, 0, 3, 0, 3, 3, 1, 1, 0, 1] (include_str "../../certs/S0_1_3_6.lrat") (by decide) (by native_decide)

end Tunes
