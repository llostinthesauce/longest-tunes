import Tunes.Basic

namespace Tunes

theorem S0_2_6 : IsLongest [0, 2, 6] 18 :=
  isLongest [2, 2, 0, 2, 2, 0, 0, 6, 6, 2, 6, 2, 2, 0, 6, 6, 2, 6] (include_str "../../certs/S0_2_6.lrat") (by decide) (by native_decide)

end Tunes
