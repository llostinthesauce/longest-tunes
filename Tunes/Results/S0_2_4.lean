import Tunes.Basic

namespace Tunes

theorem S0_2_4 : IsLongest [0, 2, 4] 22 :=
  isLongest [2, 2, 4, 0, 4, 2, 2, 0, 4, 0, 4, 4, 0, 4, 0, 2, 2, 4, 0, 4, 2, 2] (include_str "../../certs/S0_2_4.lrat") (by decide) (by native_decide)

end Tunes
