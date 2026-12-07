-- Pin search_path on the updated_at trigger function.
ALTER FUNCTION public.update_conversations_updated_at() SET search_path = '';

-- Track reports.latitude/longitude (added live, used by the map code).
ALTER TABLE public.reports ADD COLUMN IF NOT EXISTS latitude double precision;
ALTER TABLE public.reports ADD COLUMN IF NOT EXISTS longitude double precision;

-- Cover foreign keys.
CREATE INDEX IF NOT EXISTS idx_alert_subscriptions_area_id ON public.alert_subscriptions(area_id);
CREATE INDEX IF NOT EXISTS idx_alert_subscriptions_member_id ON public.alert_subscriptions(member_id);
CREATE INDEX IF NOT EXISTS idx_checkins_member_id ON public.checkins(member_id);
CREATE INDEX IF NOT EXISTS idx_communities_area_id ON public.communities(area_id);
CREATE INDEX IF NOT EXISTS idx_memberships_community_id ON public.memberships(community_id);
CREATE INDEX IF NOT EXISTS idx_news_posts_area_id ON public.news_posts(area_id);
CREATE INDEX IF NOT EXISTS idx_news_posts_community_id ON public.news_posts(community_id);
CREATE INDEX IF NOT EXISTS idx_sos_events_member_id ON public.sos_events(member_id);
