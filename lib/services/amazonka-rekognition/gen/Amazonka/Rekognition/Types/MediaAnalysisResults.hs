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
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisResults
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisResults where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.MediaAnalysisModelVersions
import Amazonka.Rekognition.Types.S3Object

-- | Contains the results for a media analysis job created with
-- StartMediaAnalysisJob.
--
-- /See:/ 'newMediaAnalysisResults' smart constructor.
data MediaAnalysisResults = MediaAnalysisResults'
  { -- | Information about the model versions for the features selected in a
    -- given job.
    modelVersions :: Prelude.Maybe MediaAnalysisModelVersions,
    s3Object :: Prelude.Maybe S3Object
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'MediaAnalysisResults' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'modelVersions', 'mediaAnalysisResults_modelVersions' - Information about the model versions for the features selected in a
-- given job.
--
-- 's3Object', 'mediaAnalysisResults_s3Object' - Undocumented member.
newMediaAnalysisResults ::
  MediaAnalysisResults
newMediaAnalysisResults =
  MediaAnalysisResults'
    { modelVersions =
        Prelude.Nothing,
      s3Object = Prelude.Nothing
    }

-- | Information about the model versions for the features selected in a
-- given job.
mediaAnalysisResults_modelVersions :: Lens.Lens' MediaAnalysisResults (Prelude.Maybe MediaAnalysisModelVersions)
mediaAnalysisResults_modelVersions = Lens.lens (\MediaAnalysisResults' {modelVersions} -> modelVersions) (\s@MediaAnalysisResults' {} a -> s {modelVersions = a} :: MediaAnalysisResults)

-- | Undocumented member.
mediaAnalysisResults_s3Object :: Lens.Lens' MediaAnalysisResults (Prelude.Maybe S3Object)
mediaAnalysisResults_s3Object = Lens.lens (\MediaAnalysisResults' {s3Object} -> s3Object) (\s@MediaAnalysisResults' {} a -> s {s3Object = a} :: MediaAnalysisResults)

instance Data.FromJSON MediaAnalysisResults where
  parseJSON =
    Data.withObject
      "MediaAnalysisResults"
      ( \x ->
          MediaAnalysisResults'
            Prelude.<$> (x Data..:? "ModelVersions")
            Prelude.<*> (x Data..:? "S3Object")
      )

instance Prelude.Hashable MediaAnalysisResults where
  hashWithSalt _salt MediaAnalysisResults' {..} =
    _salt
      `Prelude.hashWithSalt` modelVersions
      `Prelude.hashWithSalt` s3Object

instance Prelude.NFData MediaAnalysisResults where
  rnf MediaAnalysisResults' {..} =
    Prelude.rnf modelVersions
      `Prelude.seq` Prelude.rnf s3Object
