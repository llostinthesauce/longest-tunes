import Tunes.Basic

namespace Tunes

theorem S0_1_3_9 : IsLongest [0, 1, 3, 9] 40 :=
  isLongest [0, 0, 9, 1, 0, 1, 0, 9, 1, 1, 0, 9, 1, 0, 1, 0, 3, 9, 1, 9, 3, 3, 9, 0, 9, 3, 1, 0, 0, 1, 1, 3, 0, 3, 0, 0, 1, 1, 3, 1] (include_str "../../certs/S0_1_3_9.lrat") (by decide) (by native_decide)

end Tunes
