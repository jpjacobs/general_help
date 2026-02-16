# general\_help
Addon providing text help in J.

## Rationale

  - Concise online help system for J
  - simple, portable (so no regex, or non-stdlib verbs)

## Roadmap

 * Read entire file, and lookup, per entry.
 * Structure helpfile:
   - Sections:
      * start with ### Name LF
      * followed by Description/general information if any
      * End with ---LF so works with both ;.1 and ;.2
   - Entries:
      * start with one descriptive line; should be standalone
      * for primitives and stdlib etc: part of speech (ACVN), ranks, name(s).
      * Followed by more detail, explanation, short examples
      * End with  ---LF
   - "title" word/ primitive on first line should start with 2 spaces for ease of retrieval; avoid double spaces in code examples etc. TODO: review this choice; might need replacement as this makes aligning text on subsequent lines difficult. 
   - references start with '{  ' for entries or '{###' for sections and end with '}'

## Future

   - Help for loaded addons (provided by addon developers)
   - Post processing so x Help without x or x=0 limits to header only, and x=2 adds referenced entries to the output as well. 
   - References {  name} to entry or {### name} to section
