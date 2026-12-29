CREATE FUNCTION public.current_user_classroom_ids()
RETURNS SETOF uuid
LANGUAGE sql STABLE SECURITY DEFINER
SET search_path = public
AS $$
  SELECT classroom_id FROM public.classroom_members
  WHERE user_id = (SELECT auth.uid());
$$;
REVOKE ALL ON FUNCTION public.current_user_classroom_ids() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.current_user_classroom_ids() TO authenticated, service_role;

CREATE FUNCTION public.current_user_is_admin()
RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (SELECT 1 FROM public.user_roles
    WHERE user_id = (SELECT auth.uid()) AND role = 'admin'::public.app_role);
$$;
REVOKE ALL ON FUNCTION public.current_user_is_admin() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.current_user_is_admin() TO authenticated, service_role;

ALTER POLICY "Authenticated can select classrooms" ON public.classrooms
TO authenticated
USING (instructor_id = (SELECT auth.uid())
  OR id IN (SELECT public.current_user_classroom_ids()));

ALTER POLICY "Authenticated users can read roles" ON public.user_roles
TO authenticated
USING (user_id = (SELECT auth.uid()) OR (SELECT public.current_user_is_admin()));

CREATE FUNCTION public.join_classroom_by_code(_invite_code text)
RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  caller_id uuid := auth.uid();
  target_id uuid;
  target_instructor uuid;
  normalized_code text := lower(btrim(_invite_code));
BEGIN
  IF caller_id IS NULL THEN
    RAISE EXCEPTION 'Sign in required' USING ERRCODE = '42501';
  END IF;
  IF normalized_code IS NULL OR length(normalized_code) NOT BETWEEN 1 AND 64 THEN
    RAISE EXCEPTION 'Invalid invite code' USING ERRCODE = '22023';
  END IF;
  SELECT id, instructor_id INTO target_id, target_instructor
    FROM public.classrooms WHERE invite_code = normalized_code;
  IF target_id IS NULL THEN
    RAISE EXCEPTION 'Invalid invite code' USING ERRCODE = '22023';
  END IF;
  IF target_instructor = caller_id THEN
    RAISE EXCEPTION 'You are the instructor of this classroom' USING ERRCODE = '22023';
  END IF;
  INSERT INTO public.classroom_members (classroom_id, user_id, role)
    VALUES (target_id, caller_id, 'student');
  RETURN target_id;
END;
$$;
REVOKE ALL ON FUNCTION public.join_classroom_by_code(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.join_classroom_by_code(text) TO authenticated, service_role;