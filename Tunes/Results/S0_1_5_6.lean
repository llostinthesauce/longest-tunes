import Tunes.Basic

namespace Tunes

theorem S0_1_5_6 : IsLongest [0, 1, 5, 6] 50 :=
  isLongest [5, 1, 1, 5, 5, 6, 0, 1, 0, 1, 5, 0, 0, 6, 5, 6, 6, 0, 1, 1, 6, 5, 6, 6, 1, 1, 5, 5, 1, 5, 5, 0, 6, 1, 6, 5, 5, 6, 6, 0, 1, 0, 0, 6, 1, 1, 0, 5, 0, 0] (include_str "../../certs/S0_1_5_6.lrat") (by decide) (by native_decide)

end Tunes
