import Tunes.Basic

namespace Tunes

theorem S0_1_6 : IsLongest [0, 1, 6] 18 :=
  isLongest [1, 1, 0, 1, 1, 0, 0, 6, 6, 1, 6, 1, 1, 0, 6, 6, 1, 6] (include_str "../../certs/S0_1_6.lrat") (by decide) (by native_decide)

end Tunes
