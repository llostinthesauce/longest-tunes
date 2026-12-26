import Tunes.Basic

namespace Tunes

theorem S0_1_2_5 : IsLongest [0, 1, 2, 5] 52 :=
  isLongest [1, 1, 2, 0, 5, 0, 2, 1, 1, 0, 1, 1, 2, 5, 2, 5, 5, 0, 5, 0, 2, 2, 0, 0, 2, 2, 0, 5, 0, 5, 5, 2, 0, 2, 5, 5, 1, 5, 1, 2, 0, 1, 1, 2, 0, 1, 5, 1, 5, 5, 1, 1] (include_str "../../certs/S0_1_2_5.lrat") (by decide) (by native_decide)

end Tunes
