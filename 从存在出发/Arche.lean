import Arche.Presence
import Arche.Forks
import Arche.Roster
import Arche.Lists
import Arche.Archive

/-!
Pure starting point and the decision procedure:
  Arche.Bare.start, Arche.Equality.decision, Arche.Equality.sizes_only.
No unconditional identification:
  Arche.Archive.existence_only, Arche.Archive.all_logs.
Conditional route with a witness and a countermodel to substitution:
  Arche.Identification.named_date, Arche.Lists.realized, Arche.Lists.relay.

No import of the other project. The optional calibration is checked
separately in checks/Comparison.lean after this library has been built.
-/
