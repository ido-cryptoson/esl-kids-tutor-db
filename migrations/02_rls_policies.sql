-- Enable Row Level Security
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE children ENABLE ROW LEVEL SECURITY;
ALTER TABLE lessons ENABLE ROW LEVEL SECURITY;
ALTER TABLE lesson_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE achievements ENABLE ROW LEVEL SECURITY;
ALTER TABLE subscriptions ENABLE ROW LEVEL SECURITY;
ALTER TABLE daily_goals ENABLE ROW LEVEL SECURITY;

-- Profiles policies
CREATE POLICY "Users can view own profile"
  ON profiles FOR SELECT
  USING (auth.uid() = id);

CREATE POLICY "Users can update own profile"
  ON profiles FOR UPDATE
  USING (auth.uid() = id);

-- Children policies
CREATE POLICY "Parents can view their children"
  ON children FOR SELECT
  USING (auth.uid() = parent_id);

CREATE POLICY "Parents can create children"
  ON children FOR INSERT
  WITH CHECK (auth.uid() = parent_id);

CREATE POLICY "Parents can update their children"
  ON children FOR UPDATE
  USING (auth.uid() = parent_id);

CREATE POLICY "Parents can delete their children"
  ON children FOR DELETE
  USING (auth.uid() = parent_id);

-- Lessons policies
CREATE POLICY "Lessons are viewable by authenticated users"
  ON lessons FOR SELECT
  TO authenticated
  USING (true);

-- Lesson sessions policies
CREATE POLICY "Parents can view their children's sessions"
  ON lesson_sessions FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = lesson_sessions.child_id
      AND children.parent_id = auth.uid()
    )
  );

CREATE POLICY "Can create sessions for own children"
  ON lesson_sessions FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = child_id
      AND children.parent_id = auth.uid()
    )
  );

CREATE POLICY "Can update sessions for own children"
  ON lesson_sessions FOR UPDATE
  USING (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = lesson_sessions.child_id
      AND children.parent_id = auth.uid()
    )
  );

-- Progress policies
CREATE POLICY "Parents can view their children's progress"
  ON progress FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = progress.child_id
      AND children.parent_id = auth.uid()
    )
  );

CREATE POLICY "Can create progress for own children"
  ON progress FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = child_id
      AND children.parent_id = auth.uid()
    )
  );

CREATE POLICY "Can update progress for own children"
  ON progress FOR UPDATE
  USING (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = progress.child_id
      AND children.parent_id = auth.uid()
    )
  );

-- Achievements policies
CREATE POLICY "Parents can view their children's achievements"
  ON achievements FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = achievements.child_id
      AND children.parent_id = auth.uid()
    )
  );

CREATE POLICY "Can create achievements for own children"
  ON achievements FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = child_id
      AND children.parent_id = auth.uid()
    )
  );

-- Subscriptions policies
CREATE POLICY "Users can view own subscriptions"
  ON subscriptions FOR SELECT
  USING (auth.uid() = parent_id);

CREATE POLICY "Users can create own subscriptions"
  ON subscriptions FOR INSERT
  WITH CHECK (auth.uid() = parent_id);

CREATE POLICY "Users can update own subscriptions"
  ON subscriptions FOR UPDATE
  USING (auth.uid() = parent_id);

-- Daily goals policies
CREATE POLICY "Parents can view their children's goals"
  ON daily_goals FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = daily_goals.child_id
      AND children.parent_id = auth.uid()
    )
  );

CREATE POLICY "Can create goals for own children"
  ON daily_goals FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = child_id
      AND children.parent_id = auth.uid()
    )
  );

CREATE POLICY "Can update goals for own children"
  ON daily_goals FOR UPDATE
  USING (
    EXISTS (
      SELECT 1 FROM children
      WHERE children.id = daily_goals.child_id
      AND children.parent_id = auth.uid()
    )
  );
