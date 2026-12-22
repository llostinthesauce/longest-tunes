import Tunes.Basic

namespace Tunes

theorem S0_1_2_3 : IsLongest [0, 1, 2, 3] 39 :=
  isLongest [0, 0, 1, 1, 3, 1, 3, 0, 0, 3, 3, 0, 0, 3, 1, 3, 1, 1, 0, 2, 0, 1, 1, 3, 1, 3, 0, 0, 3, 3, 0, 0, 3, 1, 3, 1, 1, 0, 0] (include_str "../../certs/S0_1_2_3.lrat") (by decide) (by native_decide)

end Tunes
