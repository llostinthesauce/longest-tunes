import Tunes.Basic

namespace Tunes

theorem S0_3_6_9 : IsLongest [0, 3, 6, 9] 17 :=
  isLongest [0, 0, 3, 0, 0, 3, 3, 9, 9, 0, 9, 0, 0, 3, 9, 9, 0] (include_str "../../certs/S0_3_6_9.lrat") (by decide) (by native_decide)

end Tunes
