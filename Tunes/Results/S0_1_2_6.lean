import Tunes.Basic

namespace Tunes

theorem S0_1_2_6 : IsLongest [0, 1, 2, 6] 38 :=
  isLongest [1, 1, 2, 1, 2, 6, 6, 0, 1, 1, 6, 1, 1, 2, 2, 0, 2, 0, 6, 6, 2, 6, 6, 2, 0, 2, 0, 1, 1, 2, 0, 2, 0, 1, 1, 6, 1, 1] (include_str "../../certs/S0_1_2_6.lrat") (by decide) (by native_decide)

end Tunes
