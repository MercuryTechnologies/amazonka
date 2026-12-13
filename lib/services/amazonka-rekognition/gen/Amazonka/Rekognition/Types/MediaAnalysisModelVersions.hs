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
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisModelVersions
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisModelVersions where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude

-- | Object containing information about the model versions of selected
-- features in a given job.
--
-- /See:/ 'newMediaAnalysisModelVersions' smart constructor.
data MediaAnalysisModelVersions = MediaAnalysisModelVersions'
  { -- | The Moderation base model version.
    moderation :: Prelude.Maybe Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'MediaAnalysisModelVersions' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'moderation', 'mediaAnalysisModelVersions_moderation' - The Moderation base model version.
newMediaAnalysisModelVersions ::
  MediaAnalysisModelVersions
newMediaAnalysisModelVersions =
  MediaAnalysisModelVersions'
    { moderation =
        Prelude.Nothing
    }

-- | The Moderation base model version.
mediaAnalysisModelVersions_moderation :: Lens.Lens' MediaAnalysisModelVersions (Prelude.Maybe Prelude.Text)
mediaAnalysisModelVersions_moderation = Lens.lens (\MediaAnalysisModelVersions' {moderation} -> moderation) (\s@MediaAnalysisModelVersions' {} a -> s {moderation = a} :: MediaAnalysisModelVersions)

instance Data.FromJSON MediaAnalysisModelVersions where
  parseJSON =
    Data.withObject
      "MediaAnalysisModelVersions"
      ( \x ->
          MediaAnalysisModelVersions'
            Prelude.<$> (x Data..:? "Moderation")
      )

instance Prelude.Hashable MediaAnalysisModelVersions where
  hashWithSalt _salt MediaAnalysisModelVersions' {..} =
    _salt `Prelude.hashWithSalt` moderation

instance Prelude.NFData MediaAnalysisModelVersions where
  rnf MediaAnalysisModelVersions' {..} =
    Prelude.rnf moderation
