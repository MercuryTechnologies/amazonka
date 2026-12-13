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
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisOutputConfig
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisOutputConfig where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude

-- | Output configuration provided in the job creation request.
--
-- /See:/ 'newMediaAnalysisOutputConfig' smart constructor.
data MediaAnalysisOutputConfig = MediaAnalysisOutputConfig'
  { -- | Specifies the Amazon S3 key prefix that comes after the name of the
    -- bucket you have designated for storage.
    s3KeyPrefix :: Prelude.Maybe Prelude.Text,
    -- | Specifies the Amazon S3 bucket to contain the output of the media
    -- analysis job.
    s3Bucket :: Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'MediaAnalysisOutputConfig' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 's3KeyPrefix', 'mediaAnalysisOutputConfig_s3KeyPrefix' - Specifies the Amazon S3 key prefix that comes after the name of the
-- bucket you have designated for storage.
--
-- 's3Bucket', 'mediaAnalysisOutputConfig_s3Bucket' - Specifies the Amazon S3 bucket to contain the output of the media
-- analysis job.
newMediaAnalysisOutputConfig ::
  -- | 's3Bucket'
  Prelude.Text ->
  MediaAnalysisOutputConfig
newMediaAnalysisOutputConfig pS3Bucket_ =
  MediaAnalysisOutputConfig'
    { s3KeyPrefix =
        Prelude.Nothing,
      s3Bucket = pS3Bucket_
    }

-- | Specifies the Amazon S3 key prefix that comes after the name of the
-- bucket you have designated for storage.
mediaAnalysisOutputConfig_s3KeyPrefix :: Lens.Lens' MediaAnalysisOutputConfig (Prelude.Maybe Prelude.Text)
mediaAnalysisOutputConfig_s3KeyPrefix = Lens.lens (\MediaAnalysisOutputConfig' {s3KeyPrefix} -> s3KeyPrefix) (\s@MediaAnalysisOutputConfig' {} a -> s {s3KeyPrefix = a} :: MediaAnalysisOutputConfig)

-- | Specifies the Amazon S3 bucket to contain the output of the media
-- analysis job.
mediaAnalysisOutputConfig_s3Bucket :: Lens.Lens' MediaAnalysisOutputConfig Prelude.Text
mediaAnalysisOutputConfig_s3Bucket = Lens.lens (\MediaAnalysisOutputConfig' {s3Bucket} -> s3Bucket) (\s@MediaAnalysisOutputConfig' {} a -> s {s3Bucket = a} :: MediaAnalysisOutputConfig)

instance Data.FromJSON MediaAnalysisOutputConfig where
  parseJSON =
    Data.withObject
      "MediaAnalysisOutputConfig"
      ( \x ->
          MediaAnalysisOutputConfig'
            Prelude.<$> (x Data..:? "S3KeyPrefix")
            Prelude.<*> (x Data..: "S3Bucket")
      )

instance Prelude.Hashable MediaAnalysisOutputConfig where
  hashWithSalt _salt MediaAnalysisOutputConfig' {..} =
    _salt
      `Prelude.hashWithSalt` s3KeyPrefix
      `Prelude.hashWithSalt` s3Bucket

instance Prelude.NFData MediaAnalysisOutputConfig where
  rnf MediaAnalysisOutputConfig' {..} =
    Prelude.rnf s3KeyPrefix
      `Prelude.seq` Prelude.rnf s3Bucket

instance Data.ToJSON MediaAnalysisOutputConfig where
  toJSON MediaAnalysisOutputConfig' {..} =
    Data.object
      ( Prelude.catMaybes
          [ ("S3KeyPrefix" Data..=) Prelude.<$> s3KeyPrefix,
            Prelude.Just ("S3Bucket" Data..= s3Bucket)
          ]
      )
