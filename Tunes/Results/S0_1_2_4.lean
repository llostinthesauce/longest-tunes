import Tunes.Basic

namespace Tunes

theorem S0_1_2_4 : IsLongest [0, 1, 2, 4] 39 :=
  isLongest [1, 1, 4, 4, 2, 4, 2, 1, 1, 2, 2, 1, 1, 2, 4, 2, 4, 4, 1, 0, 1, 4, 4, 2, 4, 2, 1, 1, 2, 2, 1, 1, 2, 4, 2, 4, 4, 1, 4] (include_str "../../certs/S0_1_2_4.lrat") (by decide) (by native_decide)

end Tunes
