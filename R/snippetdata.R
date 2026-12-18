#' Designed short-term fieldwork calendar with extra attributes
#'
#' The data frame `fieldwork_shortterm_prioritization_by_stratum` is an extract
#' from [`fag_strata_grts_calendar`], with the `strata` column unnested to
#' obtain the `stratum` column (hence the spatial sampling units) and with extra
#' attribute columns (the `strata` column is still present as a string). The aim
#' is to provide the input needed for shortterm fieldwork planning and
#' prioritization, based on the designed revisit pattern of the most important
#' field activities. For that reason, it has the `priority` and `wait_xxx`
#' columns.
#'
#' The `is_forest`, `in_mhq_samples` and `last_type_assessment_in_field` columns
#' are given because they drive subsampling locations in cell-based sampling
#' units.
#'
#' The dates of early FAG occasions that match `"LOCEVAL|SAMPLPOINT"` may have
#' been edited (postponed) compared to [`fag_strata_grts_calendar`].
#'
#' The object may focus on a shorter time frame, e.g. one year, but it may also
#' contain some future FAG occasions if in reality it is allowed to execute them
#' earlier or if more preceding occasions can be added to them. An example
#' (since tags `rep_0.14.0` and `fieldworgsnippets_0.12.0_poc_0.14.0`) is to
#' include all _first_ FAG occasions per sampling unit that match
#' `"INST|LEVREAD|SPATPOSIT"` in groundwater schemes: `INST` & `SPATPOSIT` then
#' represent FAGs that can be executed earlier than planned, and the `LEVREAD`
#' occasions can be used as a reference to add more preceding occasions that
#' comply with the revisit pattern of this FAG in a specific sampling unit.
#'
#' Note that, since the tibbles in the `scheme_moco_ps` column contain all
#' originally designed FAG occasions, later FAG occasions that were dropped from
#' the calendar but still contained in these tibbles can serve as a drop-in for
#' scheduled FAG occasions that did not happen or succeed for some reason. As
#' this can also be considered retro-actively, it makes sense to not drop old
#' occasions from the short-term calendar.
#'
#' Beware that [`fag_strata_grts_calendar`] may contain appended FAG occasions
#' according to older  versions, i.e. from older REP versions, and that this is
#' consequently present in `fieldwork_shortterm_prioritization_by_stratum`. See
#' [`fag_strata_grts_calendar`] for more information.
#'
#'
#' @inherit modules format
#'
#' @field scheme_moco_ps List column of tibbles. The tibbles list the scheme x
#'   module combo x panel set x stratum combinations the FAG is serving. This
#'   may be a _subset_ of the same information at the level of the spatial
#'   sampling unit without considering FAG occasions, since not all field
#'   activities necessarily serve all schemes.
#'
#'   Within matching occasions (see `strata`), the value of `scheme_moco_ps` is
#'   repeated across rows.
#'
#'   The tibbles also make clear what was the originally designed date interval
#'   for this FAG in the related schemes. Only for auxiliary FAGs, i.e. where
#'   the timing doesn't essentially impact the measurement of the target
#'   variable, this date interval can be later than that of the scheduled FAG
#'   occasion in the main table (stated by the column `is_current_occasion`). It
#'   means that a deduplication has taken place in order to cater for multiple
#'   schemes, module combos, panel sets or strata by a single FAG occasion. In
#'   those cases, the later 'upcoming' date interval for an associated scheme is
#'   still restricted to the period during which the auxiliary FAG occasion (in
#'   the scheduled time interval) is still relevant to subsequent FAG occasions
#'   in that scheme. Such later FAG occasions can serve as a drop-in for
#'   scheduled FAG occasions that did not happen or succeed for some reason.
#'
#' @field scheme_ps_targetpanels_served Factor. A concatenation of
#'   `"{scheme}:PS{panel set number}{targetpanel}"` strings, separated by `" |
#'   "` in case more than one targetpanel applies. It represents the different
#'   schemes (with the associated panel set and targetpanel of the sampling
#'   unit) that (usually) _require_ this field activity group in the specified
#'   spatial sampling unit to happen in the specified date interval as it cannot
#'   be delayed with regard to the data collection for these schemes. It is
#'   obtained from `scheme_moco_ps` through filtering by the applicable stratum
#'   and requiring the start date to be the earliest one for that stratum
#'   (except for some matching occasions, `is_current_occasion` will be `TRUE`
#'   as well). Compare with `schemes_served_all`. For field activity group (FAG)
#'   occasions and spatial sampling units that do _not_ correspond to the
#'   current spatiotemporal samples (see `scheme_ps_oldtargetpanels_served`),
#'   the value of `scheme_ps_oldtargetpanels_served` is used instead. This is
#'   done to avoid missing values in derived objects or overviews.
#'
#' @field schemes_served_all Factor. A concatenation of schemes, separated by
#'   `"|"`, that will make use of this scheduled field activity group (FAG) in
#'   the specified spatial sampling unit. It includes the schemes mentioned in
#'   `scheme_ps_targetpanels_served` but it can have more: in other schemes this
#'   FAG would have been scheduled at a later time, but they can and will use
#'   this FAG occasion instead. The value is obtained from `scheme_moco_ps`
#'   through filtering by the applicable stratum.
#'
#' @field nr_schemes_current Integer. The number of schemes that have (usually)
#'   scheduled this field activity group in the specified spatial sampling unit
#'   in the specified date interval. It is obtained from `scheme_moco_ps`
#'   through filtering by the applicable stratum and requiring the start date to
#'   be the earliest one for that stratum (except for some matching occasions,
#'   `is_current_occasion` will be `TRUE` as well).
#'
#' @field nr_schemes_later Integer. The number of schemes that originally
#'   scheduled this field activity group in the specified spatial sampling unit
#'   in a later date interval than the earliest one for the stratum, but that
#'   will be using this occasion instead. It is obtained from `scheme_moco_ps`
#'   through filtering by the applicable stratum and requiring the start date to
#'   be later than the earliest one for that stratum.
#'
#' @field strata String. The flattened version of the strata column in
#'   [`fag_strata_grts_calendar`], where the `stratum` column was nested into a
#'   `strata` column when these strata effectively co-occur – currently this is
#'   allowed for lentic types. Such FAG occasions with the same FAG, date
#'   interval and GRTS address across such strata are called **matching
#'   occasions**. A matching occasion can be regarded as a single FAG occasion,
#'   even though data collection may be still be stratum-specific. It is
#'   technically defined by the `strata` column containing more than one
#'   stratum. In the short-term fieldwork calendar, the `strata` column was also
#'   unnested to obtain the `stratum` column; hence its value is repeated among
#'   matching occasions and the same holds for the `scheme_moco_ps` column.
#'
#' @field stratum Factor. A type or a subdivision thereof, used in the
#'   stratified sampling design and inference. Defined by the [`n2khab_strata`]
#'   data frame.
#'
#' @field grts_join_method Factor. The method that has served to assign a GRTS
#'   address to the sampling unit.
#'
#' @field sample_support_code Factor. Code that reflects the sample support,
#'   i.e. geometric properties (size, shape, orientation) that define the
#'   sampling unit. The sample support depends on the type (hence on stratum).
#'
#' @field grts_address Integer. The GRTS address from the
#'   [`GRTSmaster_habitats`](https://doi.org/10.5281/zenodo.2611233) data source
#'   that has been drawn when creating the sample. **`grts_address` and
#'   `stratum` together identify the spatial sampling unit**.
#'
#' @field grts_address_final Integer. The GRTS address from the
#'   [`GRTSmaster_habitats`](https://doi.org/10.5281/zenodo.2611233) data source
#'   that has been used as a local replacement for `grts_address`, given the
#'   `stratum`. Its role is to point at the final location for data collection.
#'   `grts_address_final` remains tied to `grts_address` and `stratum`, that
#'   identify the spatial sampling unit. (`grts_address_final` can also be
#'   regarded as a secondary sampling unit within a larger primary sampling unit
#'   determined by `grts_address` and `stratum`.)
#'
#' @field domain_part Factor. The domain partition to which the spatial sampling
#'   unit belongs.
#'
#' @field is_forest Logical. Does the stratum correspond to a forest type?
#'   Forest types are defined using the regex `"^9|^2180|^rbbppm"`.
#'
#' @field in_mhq_samples Logical. Is the sampling unit also a member of a
#'   spatial sample of MHQ (at the Flemish level)?
#'
#' @field last_type_assessment_in_field Logical. Did the sampling unit get a
#'   field assessment in the past as part of MHQ (at the Flemish level)?
#'
#' @field last_type_assessment Date. Latest available MHQ field assessment date
#'   for the sampling unit in MHQ (at the Flemish level).
#'
#' @field last_inaccessible Factor. The degree of inaccessibility during the
#'   latest available MHQ field assessment for the sampling unit (MHQ at the
#'   Flemish level). Possible factor levels (if not missing) are `"short term"`
#'   and `"long term"`, reflecting an estimated duration of inaccessibility.
#'
#' @field date_start Date. Start of the date interval during which the field
#'   activity group is scheduled in the spatial sampling unit.
#'
#' @field date_end Date. End of the date interval during which the field
#'   activity group is scheduled in the spatial sampling unit.
#'
#' @field date_interval [Interval][lubridate::Interval-class]. The date interval
#'   during which the field activity group is scheduled in the spatial sampling
#'   unit.
#'
#' @field field_activity_group Factor. A defined group of field activities that
#'   are carried out on the same occasion. Many field activity groups consist of
#'   just one field activity.
#'
#' @field rank Integer. A rank number representing the order of execution
#'   relative to other field activity groups that are scheduled in the same date
#'   interval, for the same spatial sampling unit. This rank has originally been
#'   defined within an activity sequence that was assigned to the spatial
#'   sampling unit in the context of a specific module and scheme.
#'
#' @field matching_occasion Factor. If present, the value is common between at
#'   least two rows (FAG occasions). FAG occasions marked in this way as a
#'   'matching occasion' involve the same FAG at the same GRTS address and date
#'   interval but across different lentic strata (types). The value is composed
#'   as `<field_activity_group>_<grts_address_final>_<formatted date interval>`.
#'   The presence of a value is simply triggered by the `strata` column (see its
#'   documentation), so this column is quite redundant and may disappear in the
#'   future.
#'
#' @field scheme_ps_oldtargetpanels_served Factor. A string formatted as and
#'   with a meaning similar to `scheme_ps_targetpanels_served` but according to
#'   older versions of the REP. Most rows have a missing value, but rows _with_
#'   a value refer to a part of [`fag_strata_grts_calendar`] from an older REP
#'   version that has been appended to the current version. Some of these rows
#'   may even concern spatial sampling units that are missing from the [current
#'   spatiotemporal
#'   samples][scheme_moco_ps_spsubset_targetfag_stratum_sppost_spsamples_calendar],
#'   for which selected field activity groups (FAGs) and occasions have been
#'   retained. The appended FAG occasions can only be applied in reality if the
#'   preceding FAG occasions on which they depend (not included) have already
#'   taken place, i.e. in the context of a previous release of the short-term
#'   fieldwork calendar.
#'
#' @field priority Integer. A rank number representing the priority of the
#'   scheduled field activity group for the specified spatial sampling unit.
#'
#' @field wait_any Logical. Should the scheduled field activity group in the
#'   specified spatial sampling unit be put on hold? This column is `TRUE` if
#'   any of the other wait columns is `TRUE`.
#'
#' @field wait_2190_a Logical. Should the scheduled field activity group in the
#'   specified spatial sampling unit be put on hold because the sampling unit
#'   belongs to type `2190_a`?
#'
#' @field wait_3260 Logical. Should the scheduled field activity group in the
#'   specified spatial sampling unit be put on hold because the sampling unit
#'   belongs to type `3260`?
#'
#' @field wait_7220 Logical. Should the scheduled field activity group in the
#'   specified spatial sampling unit be put on hold because the sampling unit
#'   belongs to type `7220`?
#'
#' @field wait_floating Logical. Should the scheduled field activity group in
#'   the specified spatial sampling unit be put on hold because the sampling
#'   unit belongs to a floating (fen) type? Currently this is defined as type
#'   `7140_mrd`.
#'
#' @field wait_mhq Logical. Should the scheduled field activity group in the
#'   specified spatial sampling unit be put on hold because in the considered
#'   date interval (year) the field activity group is only needed for a MHQ
#'   scheme? (The latter is seen in the value of
#'   `scheme_ps_targetpanels_served`.)
#'
#' @field wait_obsolete_types Logical. Should the scheduled field activity group
#'   in the specified spatial sampling unit be put on hold because the type will
#'   be obsoleted and this makes this FAG occasion in this panel set irrelevant?
#'
#' @source The code snippets file, which creates objects derived from REP
#'   objects. See
#'   <https://github.com/inbo/n2khab-mne-monitoring/blob/main/020_fieldwork_organization/code_snippets.R>.
#'
#' @family code snippets objects
#'
#' @name fieldwork_shortterm_prioritization_by_stratum
NULL
