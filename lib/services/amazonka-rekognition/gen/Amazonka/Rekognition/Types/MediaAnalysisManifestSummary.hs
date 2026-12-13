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
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisManifestSummary
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisManifestSummary where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.S3Object

-- | Summary that provides statistics on input manifest and errors identified
-- in the input manifest.
--
-- /See:/ 'newMediaAnalysisManifestSummary' smart constructor.
data MediaAnalysisManifestSummary = MediaAnalysisManifestSummary'
  { s3Object :: Prelude.Maybe S3Object
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'MediaAnalysisManifestSummary' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 's3Object', 'mediaAnalysisManifestSummary_s3Object' - Undocumented member.
newMediaAnalysisManifestSummary ::
  MediaAnalysisManifestSummary
newMediaAnalysisManifestSummary =
  MediaAnalysisManifestSummary'
    { s3Object =
        Prelude.Nothing
    }

-- | Undocumented member.
mediaAnalysisManifestSummary_s3Object :: Lens.Lens' MediaAnalysisManifestSummary (Prelude.Maybe S3Object)
mediaAnalysisManifestSummary_s3Object = Lens.lens (\MediaAnalysisManifestSummary' {s3Object} -> s3Object) (\s@MediaAnalysisManifestSummary' {} a -> s {s3Object = a} :: MediaAnalysisManifestSummary)

instance Data.FromJSON MediaAnalysisManifestSummary where
  parseJSON =
    Data.withObject
      "MediaAnalysisManifestSummary"
      ( \x ->
          MediaAnalysisManifestSummary'
            Prelude.<$> (x Data..:? "S3Object")
      )

instance
  Prelude.Hashable
    MediaAnalysisManifestSummary
  where
  hashWithSalt _salt MediaAnalysisManifestSummary' {..} =
    _salt `Prelude.hashWithSalt` s3Object

instance Prelude.NFData MediaAnalysisManifestSummary where
  rnf MediaAnalysisManifestSummary' {..} =
    Prelude.rnf s3Object
