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
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisOperationsConfig
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisOperationsConfig where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.MediaAnalysisDetectModerationLabelsConfig

-- | Configuration options for a media analysis job. Configuration is
-- operation-specific.
--
-- /See:/ 'newMediaAnalysisOperationsConfig' smart constructor.
data MediaAnalysisOperationsConfig = MediaAnalysisOperationsConfig'
  { -- | Contains configuration options for a DetectModerationLabels job.
    detectModerationLabels :: Prelude.Maybe MediaAnalysisDetectModerationLabelsConfig
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'MediaAnalysisOperationsConfig' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'detectModerationLabels', 'mediaAnalysisOperationsConfig_detectModerationLabels' - Contains configuration options for a DetectModerationLabels job.
newMediaAnalysisOperationsConfig ::
  MediaAnalysisOperationsConfig
newMediaAnalysisOperationsConfig =
  MediaAnalysisOperationsConfig'
    { detectModerationLabels =
        Prelude.Nothing
    }

-- | Contains configuration options for a DetectModerationLabels job.
mediaAnalysisOperationsConfig_detectModerationLabels :: Lens.Lens' MediaAnalysisOperationsConfig (Prelude.Maybe MediaAnalysisDetectModerationLabelsConfig)
mediaAnalysisOperationsConfig_detectModerationLabels = Lens.lens (\MediaAnalysisOperationsConfig' {detectModerationLabels} -> detectModerationLabels) (\s@MediaAnalysisOperationsConfig' {} a -> s {detectModerationLabels = a} :: MediaAnalysisOperationsConfig)

instance Data.FromJSON MediaAnalysisOperationsConfig where
  parseJSON =
    Data.withObject
      "MediaAnalysisOperationsConfig"
      ( \x ->
          MediaAnalysisOperationsConfig'
            Prelude.<$> (x Data..:? "DetectModerationLabels")
      )

instance
  Prelude.Hashable
    MediaAnalysisOperationsConfig
  where
  hashWithSalt _salt MediaAnalysisOperationsConfig' {..} =
    _salt `Prelude.hashWithSalt` detectModerationLabels

instance Prelude.NFData MediaAnalysisOperationsConfig where
  rnf MediaAnalysisOperationsConfig' {..} =
    Prelude.rnf detectModerationLabels

instance Data.ToJSON MediaAnalysisOperationsConfig where
  toJSON MediaAnalysisOperationsConfig' {..} =
    Data.object
      ( Prelude.catMaybes
          [ ("DetectModerationLabels" Data..=)
              Prelude.<$> detectModerationLabels
          ]
      )
