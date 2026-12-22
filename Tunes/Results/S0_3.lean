import Tunes.Basic

namespace Tunes

theorem S0_3 : IsLongest [0, 3] 8 :=
  isLongest [0, 0, 3, 3, 0, 0, 3, 3] (include_str "../../certs/S0_3.lrat") (by decide) (by native_decide)

end Tunes
