BEGIN;

CREATE OR REPLACE FUNCTION public.mark_button_notification_pending()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  IF NEW.button = 1 AND NEW.notification_status IS NULL THEN
    NEW.notification_status := 'pending';
  END IF;

  RETURN NEW;
END;
$$;

CREATE TRIGGER sensor_events_notification_pending
BEFORE INSERT ON public.sensor_events
FOR EACH ROW
EXECUTE FUNCTION public.mark_button_notification_pending();

COMMIT;