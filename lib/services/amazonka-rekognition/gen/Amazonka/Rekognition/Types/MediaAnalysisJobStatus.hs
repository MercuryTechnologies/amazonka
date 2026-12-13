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
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisJobStatus
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisJobStatus
  ( MediaAnalysisJobStatus
      ( ..,
        MediaAnalysisJobStatus_CREATED,
        MediaAnalysisJobStatus_FAILED,
        MediaAnalysisJobStatus_IN_PROGRESS,
        MediaAnalysisJobStatus_QUEUED,
        MediaAnalysisJobStatus_SUCCEEDED
      ),
  )
where

import qualified Amazonka.Core as Core
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude

newtype MediaAnalysisJobStatus = MediaAnalysisJobStatus'
  { fromMediaAnalysisJobStatus ::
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

pattern MediaAnalysisJobStatus_CREATED :: MediaAnalysisJobStatus
pattern MediaAnalysisJobStatus_CREATED = MediaAnalysisJobStatus' "CREATED"

pattern MediaAnalysisJobStatus_FAILED :: MediaAnalysisJobStatus
pattern MediaAnalysisJobStatus_FAILED = MediaAnalysisJobStatus' "FAILED"

pattern MediaAnalysisJobStatus_IN_PROGRESS :: MediaAnalysisJobStatus
pattern MediaAnalysisJobStatus_IN_PROGRESS = MediaAnalysisJobStatus' "IN_PROGRESS"

pattern MediaAnalysisJobStatus_QUEUED :: MediaAnalysisJobStatus
pattern MediaAnalysisJobStatus_QUEUED = MediaAnalysisJobStatus' "QUEUED"

pattern MediaAnalysisJobStatus_SUCCEEDED :: MediaAnalysisJobStatus
pattern MediaAnalysisJobStatus_SUCCEEDED = MediaAnalysisJobStatus' "SUCCEEDED"

{-# COMPLETE
  MediaAnalysisJobStatus_CREATED,
  MediaAnalysisJobStatus_FAILED,
  MediaAnalysisJobStatus_IN_PROGRESS,
  MediaAnalysisJobStatus_QUEUED,
  MediaAnalysisJobStatus_SUCCEEDED,
  MediaAnalysisJobStatus'
  #-}
