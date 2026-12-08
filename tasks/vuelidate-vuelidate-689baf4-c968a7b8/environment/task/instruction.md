# Validate editable arrays by row ID

Let `useVuelidate` validate editable arrays directly from the form model. Accept `lines: { $each: { $trackBy: 'id', ...rowRules } }` at any depth for arrays of records with unique string IDs, and expose an array of row results at `v$.lines.$each` in model order.

Each result is an ordinary nested validation bound to its row ID for as long as that ID is present. Error paths and validation groups use current indices (`lines.1.email`), and external errors use IDs at each keyed array. Only the latest run of each active row rule contributes to validity and pending state. During `$validate()`, the set of rows being checked follows the current contents of the array.

If I move a touched row while its email check is running, it should stay dirty and that same check's eventual error should appear at the new path.
