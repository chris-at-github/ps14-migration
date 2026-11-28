-- Post (after the wizards): the TypoScript of the project comes from the site sets (site/settings,
-- foundation/settings) since the template switched to site sets. The TypoScript records of the old project
-- would be loaded in addition (and with "clear" they discard the TypoScript of the site sets), so they are
-- deleted (soft delete, the content was ported into ps14_site before).
-- Requires a project on the template with site sets; check the old records during the inventory.
-- Idempotent: only records that are not deleted yet.
UPDATE sys_template SET deleted = 1 WHERE deleted = 0;
