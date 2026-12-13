{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DuplicateRecordFields #-}
{-# LANGUAGE NamedFieldPuns #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE RecordWildCards #-}
{-# LANGUAGE StrictData #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# OPTIONS_GHC -fno-warn-unused-imports #-}
{-# OPTIONS_GHC -fno-warn-unused-matches #-}

-- Derived from AWS service descriptions, licensed under Apache 2.0.

-- |
-- Module      : Amazonka.Rekognition.Types.FeedbackItem
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.FeedbackItem where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.FeedbackCode

-- | Describes a condition that was detected in the Face Liveness video and
-- that contributed to the confidence score returned for the session.
--
-- /See:/ 'newFeedbackItem' smart constructor.
data FeedbackItem = FeedbackItem'
  { -- | A code identifying the condition that was detected during the Face
    -- Liveness session.
    code :: FeedbackCode,
    -- | A human-readable description of the detected condition, suitable for
    -- displaying to an end user before they retry a Face Liveness check. Use
    -- @Code@ rather than this message for programmatic decisions, because the
    -- message text can change.
    message :: Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'FeedbackItem' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'code', 'feedbackItem_code' - A code identifying the condition that was detected during the Face
-- Liveness session.
--
-- 'message', 'feedbackItem_message' - A human-readable description of the detected condition, suitable for
-- displaying to an end user before they retry a Face Liveness check. Use
-- @Code@ rather than this message for programmatic decisions, because the
-- message text can change.
newFeedbackItem ::
  -- | 'code'
  FeedbackCode ->
  -- | 'message'
  Prelude.Text ->
  FeedbackItem
newFeedbackItem pCode_ pMessage_ =
  FeedbackItem' {code = pCode_, message = pMessage_}

-- | A code identifying the condition that was detected during the Face
-- Liveness session.
feedbackItem_code :: Lens.Lens' FeedbackItem FeedbackCode
feedbackItem_code = Lens.lens (\FeedbackItem' {code} -> code) (\s@FeedbackItem' {} a -> s {code = a} :: FeedbackItem)

-- | A human-readable description of the detected condition, suitable for
-- displaying to an end user before they retry a Face Liveness check. Use
-- @Code@ rather than this message for programmatic decisions, because the
-- message text can change.
feedbackItem_message :: Lens.Lens' FeedbackItem Prelude.Text
feedbackItem_message = Lens.lens (\FeedbackItem' {message} -> message) (\s@FeedbackItem' {} a -> s {message = a} :: FeedbackItem)

instance Data.FromJSON FeedbackItem where
  parseJSON =
    Data.withObject
      "FeedbackItem"
      ( \x ->
          FeedbackItem'
            Prelude.<$> (x Data..: "Code")
            Prelude.<*> (x Data..: "Message")
      )

instance Prelude.Hashable FeedbackItem where
  hashWithSalt _salt FeedbackItem' {..} =
    _salt
      `Prelude.hashWithSalt` code
      `Prelude.hashWithSalt` message

instance Prelude.NFData FeedbackItem where
  rnf FeedbackItem' {..} =
    Prelude.rnf code `Prelude.seq` Prelude.rnf message
