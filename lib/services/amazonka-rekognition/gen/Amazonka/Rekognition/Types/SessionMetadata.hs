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
-- Module      : Amazonka.Rekognition.Types.SessionMetadata
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.SessionMetadata where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude

-- | Contains metadata about the client that streamed the video for a Face
-- Liveness session.
--
-- /See:/ 'newSessionMetadata' smart constructor.
data SessionMetadata = SessionMetadata'
  { -- | The type of SDK that was used to stream the video for the Face Liveness
    -- session.
    --
    -- This value is self-reported by the client that streamed the session, and
    -- Amazon Rekognition doesn\'t verify it. Don\'t rely on it for
    -- authentication, authorization, or any other security decision.
    sDKType :: Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'SessionMetadata' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'sDKType', 'sessionMetadata_sDKType' - The type of SDK that was used to stream the video for the Face Liveness
-- session.
--
-- This value is self-reported by the client that streamed the session, and
-- Amazon Rekognition doesn\'t verify it. Don\'t rely on it for
-- authentication, authorization, or any other security decision.
newSessionMetadata ::
  -- | 'sDKType'
  Prelude.Text ->
  SessionMetadata
newSessionMetadata pSDKType_ =
  SessionMetadata' {sDKType = pSDKType_}

-- | The type of SDK that was used to stream the video for the Face Liveness
-- session.
--
-- This value is self-reported by the client that streamed the session, and
-- Amazon Rekognition doesn\'t verify it. Don\'t rely on it for
-- authentication, authorization, or any other security decision.
sessionMetadata_sDKType :: Lens.Lens' SessionMetadata Prelude.Text
sessionMetadata_sDKType = Lens.lens (\SessionMetadata' {sDKType} -> sDKType) (\s@SessionMetadata' {} a -> s {sDKType = a} :: SessionMetadata)

instance Data.FromJSON SessionMetadata where
  parseJSON =
    Data.withObject
      "SessionMetadata"
      ( \x ->
          SessionMetadata' Prelude.<$> (x Data..: "SDKType")
      )

instance Prelude.Hashable SessionMetadata where
  hashWithSalt _salt SessionMetadata' {..} =
    _salt `Prelude.hashWithSalt` sDKType

instance Prelude.NFData SessionMetadata where
  rnf SessionMetadata' {..} = Prelude.rnf sDKType
