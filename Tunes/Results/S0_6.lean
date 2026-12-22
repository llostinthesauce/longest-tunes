import Tunes.Basic

namespace Tunes

theorem S0_6 : IsLongest [0, 6] 4 :=
  isLongest [0, 0, 6, 6] (include_str "../../certs/S0_6.lrat") (by decide) (by native_decide)

end Tunes
