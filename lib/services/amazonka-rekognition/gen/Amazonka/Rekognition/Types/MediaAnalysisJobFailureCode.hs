{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE StrictData #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# OPTIONS_GHC -fno-warn-unused-imports #-}

-- Derived from AWS service descriptions, licensed under Apache 2.0.

-- |
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisJobFailureCode
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisJobFailureCode
  ( MediaAnalysisJobFailureCode
      ( ..,
        MediaAnalysisJobFailureCode_ACCESS_DENIED,
        MediaAnalysisJobFailureCode_INTERNAL_ERROR,
        MediaAnalysisJobFailureCode_INVALID_KMS_KEY,
        MediaAnalysisJobFailureCode_INVALID_MANIFEST,
        MediaAnalysisJobFailureCode_INVALID_OUTPUT_CONFIG,
        MediaAnalysisJobFailureCode_INVALID_S3_OBJECT,
        MediaAnalysisJobFailureCode_RESOURCE_NOT_FOUND,
        MediaAnalysisJobFailureCode_RESOURCE_NOT_READY,
        MediaAnalysisJobFailureCode_THROTTLED
      ),
  )
where

import qualified Amazonka.Core as Core
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude

newtype MediaAnalysisJobFailureCode = MediaAnalysisJobFailureCode'
  { fromMediaAnalysisJobFailureCode ::
      Data.Text
  }
  deriving stock
    ( Prelude.Show,
      Prelude.Read,
      Prelude.Eq,
      Prelude.Ord,
      Prelude.Generic
    )
  deriving newtype
    ( Prelude.Hashable,
      Prelude.NFData,
      Data.FromText,
      Data.ToText,
      Data.ToByteString,
      Data.ToLog,
      Data.ToHeader,
      Data.ToQuery,
      Data.FromJSON,
      Data.FromJSONKey,
      Data.ToJSON,
      Data.ToJSONKey,
      Data.FromXML,
      Data.ToXML
    )

pattern MediaAnalysisJobFailureCode_ACCESS_DENIED :: MediaAnalysisJobFailureCode
pattern MediaAnalysisJobFailureCode_ACCESS_DENIED = MediaAnalysisJobFailureCode' "ACCESS_DENIED"

pattern MediaAnalysisJobFailureCode_INTERNAL_ERROR :: MediaAnalysisJobFailureCode
pattern MediaAnalysisJobFailureCode_INTERNAL_ERROR = MediaAnalysisJobFailureCode' "INTERNAL_ERROR"

pattern MediaAnalysisJobFailureCode_INVALID_KMS_KEY :: MediaAnalysisJobFailureCode
pattern MediaAnalysisJobFailureCode_INVALID_KMS_KEY = MediaAnalysisJobFailureCode' "INVALID_KMS_KEY"

pattern MediaAnalysisJobFailureCode_INVALID_MANIFEST :: MediaAnalysisJobFailureCode
pattern MediaAnalysisJobFailureCode_INVALID_MANIFEST = MediaAnalysisJobFailureCode' "INVALID_MANIFEST"

pattern MediaAnalysisJobFailureCode_INVALID_OUTPUT_CONFIG :: MediaAnalysisJobFailureCode
pattern MediaAnalysisJobFailureCode_INVALID_OUTPUT_CONFIG = MediaAnalysisJobFailureCode' "INVALID_OUTPUT_CONFIG"

pattern MediaAnalysisJobFailureCode_INVALID_S3_OBJECT :: MediaAnalysisJobFailureCode
pattern MediaAnalysisJobFailureCode_INVALID_S3_OBJECT = MediaAnalysisJobFailureCode' "INVALID_S3_OBJECT"

pattern MediaAnalysisJobFailureCode_RESOURCE_NOT_FOUND :: MediaAnalysisJobFailureCode
pattern MediaAnalysisJobFailureCode_RESOURCE_NOT_FOUND = MediaAnalysisJobFailureCode' "RESOURCE_NOT_FOUND"

pattern MediaAnalysisJobFailureCode_RESOURCE_NOT_READY :: MediaAnalysisJobFailureCode
pattern MediaAnalysisJobFailureCode_RESOURCE_NOT_READY = MediaAnalysisJobFailureCode' "RESOURCE_NOT_READY"

pattern MediaAnalysisJobFailureCode_THROTTLED :: MediaAnalysisJobFailureCode
pattern MediaAnalysisJobFailureCode_THROTTLED = MediaAnalysisJobFailureCode' "THROTTLED"

{-# COMPLETE
  MediaAnalysisJobFailureCode_ACCESS_DENIED,
  MediaAnalysisJobFailureCode_INTERNAL_ERROR,
  MediaAnalysisJobFailureCode_INVALID_KMS_KEY,
  MediaAnalysisJobFailureCode_INVALID_MANIFEST,
  MediaAnalysisJobFailureCode_INVALID_OUTPUT_CONFIG,
  MediaAnalysisJobFailureCode_INVALID_S3_OBJECT,
  MediaAnalysisJobFailureCode_RESOURCE_NOT_FOUND,
  MediaAnalysisJobFailureCode_RESOURCE_NOT_READY,
  MediaAnalysisJobFailureCode_THROTTLED,
  MediaAnalysisJobFailureCode'
  #-}
