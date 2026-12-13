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
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisDetectModerationLabelsConfig
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisDetectModerationLabelsConfig where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude

-- | Configuration for Moderation Labels Detection.
--
-- /See:/ 'newMediaAnalysisDetectModerationLabelsConfig' smart constructor.
data MediaAnalysisDetectModerationLabelsConfig = MediaAnalysisDetectModerationLabelsConfig'
  { -- | Specifies the minimum confidence level for the moderation labels to
    -- return. Amazon Rekognition doesn\'t return any labels with a confidence
    -- level lower than this specified value.
    minConfidence :: Prelude.Maybe Prelude.Double,
    -- | Specifies the custom moderation model to be used during the label
    -- detection job. If not provided the pre-trained model is used.
    projectVersion :: Prelude.Maybe Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'MediaAnalysisDetectModerationLabelsConfig' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'minConfidence', 'mediaAnalysisDetectModerationLabelsConfig_minConfidence' - Specifies the minimum confidence level for the moderation labels to
-- return. Amazon Rekognition doesn\'t return any labels with a confidence
-- level lower than this specified value.
--
-- 'projectVersion', 'mediaAnalysisDetectModerationLabelsConfig_projectVersion' - Specifies the custom moderation model to be used during the label
-- detection job. If not provided the pre-trained model is used.
newMediaAnalysisDetectModerationLabelsConfig ::
  MediaAnalysisDetectModerationLabelsConfig
newMediaAnalysisDetectModerationLabelsConfig =
  MediaAnalysisDetectModerationLabelsConfig'
    { minConfidence =
        Prelude.Nothing,
      projectVersion = Prelude.Nothing
    }

-- | Specifies the minimum confidence level for the moderation labels to
-- return. Amazon Rekognition doesn\'t return any labels with a confidence
-- level lower than this specified value.
mediaAnalysisDetectModerationLabelsConfig_minConfidence :: Lens.Lens' MediaAnalysisDetectModerationLabelsConfig (Prelude.Maybe Prelude.Double)
mediaAnalysisDetectModerationLabelsConfig_minConfidence = Lens.lens (\MediaAnalysisDetectModerationLabelsConfig' {minConfidence} -> minConfidence) (\s@MediaAnalysisDetectModerationLabelsConfig' {} a -> s {minConfidence = a} :: MediaAnalysisDetectModerationLabelsConfig)

-- | Specifies the custom moderation model to be used during the label
-- detection job. If not provided the pre-trained model is used.
mediaAnalysisDetectModerationLabelsConfig_projectVersion :: Lens.Lens' MediaAnalysisDetectModerationLabelsConfig (Prelude.Maybe Prelude.Text)
mediaAnalysisDetectModerationLabelsConfig_projectVersion = Lens.lens (\MediaAnalysisDetectModerationLabelsConfig' {projectVersion} -> projectVersion) (\s@MediaAnalysisDetectModerationLabelsConfig' {} a -> s {projectVersion = a} :: MediaAnalysisDetectModerationLabelsConfig)

instance
  Data.FromJSON
    MediaAnalysisDetectModerationLabelsConfig
  where
  parseJSON =
    Data.withObject
      "MediaAnalysisDetectModerationLabelsConfig"
      ( \x ->
          MediaAnalysisDetectModerationLabelsConfig'
            Prelude.<$> (x Data..:? "MinConfidence")
            Prelude.<*> (x Data..:? "ProjectVersion")
      )

instance
  Prelude.Hashable
    MediaAnalysisDetectModerationLabelsConfig
  where
  hashWithSalt
    _salt
    MediaAnalysisDetectModerationLabelsConfig' {..} =
      _salt
        `Prelude.hashWithSalt` minConfidence
        `Prelude.hashWithSalt` projectVersion

instance
  Prelude.NFData
    MediaAnalysisDetectModerationLabelsConfig
  where
  rnf MediaAnalysisDetectModerationLabelsConfig' {..} =
    Prelude.rnf minConfidence
      `Prelude.seq` Prelude.rnf projectVersion

instance
  Data.ToJSON
    MediaAnalysisDetectModerationLabelsConfig
  where
  toJSON MediaAnalysisDetectModerationLabelsConfig' {..} =
    Data.object
      ( Prelude.catMaybes
          [ ("MinConfidence" Data..=) Prelude.<$> minConfidence,
            ("ProjectVersion" Data..=)
              Prelude.<$> projectVersion
          ]
      )
