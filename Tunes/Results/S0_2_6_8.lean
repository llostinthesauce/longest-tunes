import Tunes.Basic

namespace Tunes

theorem S0_2_6_8 : IsLongest [0, 2, 6, 8] 29 :=
  isLongest [8, 6, 8, 2, 2, 8, 0, 6, 2, 6, 0, 0, 6, 8, 2, 0, 2, 8, 8, 2, 6, 0, 8, 0, 6, 6, 0, 2, 0] (include_str "../../certs/S0_2_6_8.lrat") (by decide) (by native_decide)

end Tunes
