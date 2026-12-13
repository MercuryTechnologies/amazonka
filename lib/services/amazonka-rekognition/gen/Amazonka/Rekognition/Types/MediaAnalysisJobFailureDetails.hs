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
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisJobFailureDetails
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisJobFailureDetails where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.MediaAnalysisJobFailureCode

-- | Details about the error that resulted in failure of the job.
--
-- /See:/ 'newMediaAnalysisJobFailureDetails' smart constructor.
data MediaAnalysisJobFailureDetails = MediaAnalysisJobFailureDetails'
  { -- | Error code for the failed job.
    code :: Prelude.Maybe MediaAnalysisJobFailureCode,
    -- | Human readable error message.
    message :: Prelude.Maybe Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'MediaAnalysisJobFailureDetails' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'code', 'mediaAnalysisJobFailureDetails_code' - Error code for the failed job.
--
-- 'message', 'mediaAnalysisJobFailureDetails_message' - Human readable error message.
newMediaAnalysisJobFailureDetails ::
  MediaAnalysisJobFailureDetails
newMediaAnalysisJobFailureDetails =
  MediaAnalysisJobFailureDetails'
    { code =
        Prelude.Nothing,
      message = Prelude.Nothing
    }

-- | Error code for the failed job.
mediaAnalysisJobFailureDetails_code :: Lens.Lens' MediaAnalysisJobFailureDetails (Prelude.Maybe MediaAnalysisJobFailureCode)
mediaAnalysisJobFailureDetails_code = Lens.lens (\MediaAnalysisJobFailureDetails' {code} -> code) (\s@MediaAnalysisJobFailureDetails' {} a -> s {code = a} :: MediaAnalysisJobFailureDetails)

-- | Human readable error message.
mediaAnalysisJobFailureDetails_message :: Lens.Lens' MediaAnalysisJobFailureDetails (Prelude.Maybe Prelude.Text)
mediaAnalysisJobFailureDetails_message = Lens.lens (\MediaAnalysisJobFailureDetails' {message} -> message) (\s@MediaAnalysisJobFailureDetails' {} a -> s {message = a} :: MediaAnalysisJobFailureDetails)

instance Data.FromJSON MediaAnalysisJobFailureDetails where
  parseJSON =
    Data.withObject
      "MediaAnalysisJobFailureDetails"
      ( \x ->
          MediaAnalysisJobFailureDetails'
            Prelude.<$> (x Data..:? "Code")
            Prelude.<*> (x Data..:? "Message")
      )

instance
  Prelude.Hashable
    MediaAnalysisJobFailureDetails
  where
  hashWithSalt
    _salt
    MediaAnalysisJobFailureDetails' {..} =
      _salt
        `Prelude.hashWithSalt` code
        `Prelude.hashWithSalt` message

instance
  Prelude.NFData
    MediaAnalysisJobFailureDetails
  where
  rnf MediaAnalysisJobFailureDetails' {..} =
    Prelude.rnf code `Prelude.seq` Prelude.rnf message
