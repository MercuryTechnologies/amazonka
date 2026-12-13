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
-- Module      : Amazonka.Rekognition.Types.FeedbackCode
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.FeedbackCode
  ( FeedbackCode
      ( ..,
        FeedbackCode_EYES_CLOSED_DETECTED,
        FeedbackCode_FACE_NOT_ALIGNED,
        FeedbackCode_FACE_NOT_VISIBLE,
        FeedbackCode_FACE_OBSTRUCTION_DETECTED,
        FeedbackCode_HIGH_LIGHTING_DETECTED,
        FeedbackCode_LOW_LIGHTING_DETECTED,
        FeedbackCode_LOW_VIDEO_QUALITY_DETECTED
      ),
  )
where

import qualified Amazonka.Core as Core
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude

newtype FeedbackCode = FeedbackCode'
  { fromFeedbackCode ::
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

pattern FeedbackCode_EYES_CLOSED_DETECTED :: FeedbackCode
pattern FeedbackCode_EYES_CLOSED_DETECTED = FeedbackCode' "EYES_CLOSED_DETECTED"

pattern FeedbackCode_FACE_NOT_ALIGNED :: FeedbackCode
pattern FeedbackCode_FACE_NOT_ALIGNED = FeedbackCode' "FACE_NOT_ALIGNED"

pattern FeedbackCode_FACE_NOT_VISIBLE :: FeedbackCode
pattern FeedbackCode_FACE_NOT_VISIBLE = FeedbackCode' "FACE_NOT_VISIBLE"

pattern FeedbackCode_FACE_OBSTRUCTION_DETECTED :: FeedbackCode
pattern FeedbackCode_FACE_OBSTRUCTION_DETECTED = FeedbackCode' "FACE_OBSTRUCTION_DETECTED"

pattern FeedbackCode_HIGH_LIGHTING_DETECTED :: FeedbackCode
pattern FeedbackCode_HIGH_LIGHTING_DETECTED = FeedbackCode' "HIGH_LIGHTING_DETECTED"

pattern FeedbackCode_LOW_LIGHTING_DETECTED :: FeedbackCode
pattern FeedbackCode_LOW_LIGHTING_DETECTED = FeedbackCode' "LOW_LIGHTING_DETECTED"

pattern FeedbackCode_LOW_VIDEO_QUALITY_DETECTED :: FeedbackCode
pattern FeedbackCode_LOW_VIDEO_QUALITY_DETECTED = FeedbackCode' "LOW_VIDEO_QUALITY_DETECTED"

{-# COMPLETE
  FeedbackCode_EYES_CLOSED_DETECTED,
  FeedbackCode_FACE_NOT_ALIGNED,
  FeedbackCode_FACE_NOT_VISIBLE,
  FeedbackCode_FACE_OBSTRUCTION_DETECTED,
  FeedbackCode_HIGH_LIGHTING_DETECTED,
  FeedbackCode_LOW_LIGHTING_DETECTED,
  FeedbackCode_LOW_VIDEO_QUALITY_DETECTED,
  FeedbackCode'
  #-}
