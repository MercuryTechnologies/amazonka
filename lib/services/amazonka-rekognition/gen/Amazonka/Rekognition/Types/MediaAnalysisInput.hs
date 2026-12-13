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
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisInput
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisInput where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.S3Object

-- | Contains input information for a media analysis job.
--
-- /See:/ 'newMediaAnalysisInput' smart constructor.
data MediaAnalysisInput = MediaAnalysisInput'
  { s3Object :: S3Object
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'MediaAnalysisInput' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 's3Object', 'mediaAnalysisInput_s3Object' - Undocumented member.
newMediaAnalysisInput ::
  -- | 's3Object'
  S3Object ->
  MediaAnalysisInput
newMediaAnalysisInput pS3Object_ =
  MediaAnalysisInput' {s3Object = pS3Object_}

-- | Undocumented member.
mediaAnalysisInput_s3Object :: Lens.Lens' MediaAnalysisInput S3Object
mediaAnalysisInput_s3Object = Lens.lens (\MediaAnalysisInput' {s3Object} -> s3Object) (\s@MediaAnalysisInput' {} a -> s {s3Object = a} :: MediaAnalysisInput)

instance Data.FromJSON MediaAnalysisInput where
  parseJSON =
    Data.withObject
      "MediaAnalysisInput"
      ( \x ->
          MediaAnalysisInput'
            Prelude.<$> (x Data..: "S3Object")
      )

instance Prelude.Hashable MediaAnalysisInput where
  hashWithSalt _salt MediaAnalysisInput' {..} =
    _salt `Prelude.hashWithSalt` s3Object

instance Prelude.NFData MediaAnalysisInput where
  rnf MediaAnalysisInput' {..} = Prelude.rnf s3Object

instance Data.ToJSON MediaAnalysisInput where
  toJSON MediaAnalysisInput' {..} =
    Data.object
      ( Prelude.catMaybes
          [Prelude.Just ("S3Object" Data..= s3Object)]
      )
