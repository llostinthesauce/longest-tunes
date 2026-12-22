import Tunes.Basic

namespace Tunes

theorem S0_1_2_7 : IsLongest [0, 1, 2, 7] 30 :=
  isLongest [1, 1, 7, 2, 7, 7, 0, 7, 0, 2, 2, 1, 2, 2, 0, 0, 1, 0, 0, 2, 2, 7, 2, 1, 7, 0, 7, 1, 1, 7] (include_str "../../certs/S0_1_2_7.lrat") (by decide) (by native_decide)

end Tunes
