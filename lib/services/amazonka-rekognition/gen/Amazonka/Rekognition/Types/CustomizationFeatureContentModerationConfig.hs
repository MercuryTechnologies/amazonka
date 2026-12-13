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
-- Module      : Amazonka.Rekognition.Types.CustomizationFeatureContentModerationConfig
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.CustomizationFeatureContentModerationConfig where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude

-- | Configuration options for Content Moderation training.
--
-- /See:/ 'newCustomizationFeatureContentModerationConfig' smart constructor.
data CustomizationFeatureContentModerationConfig = CustomizationFeatureContentModerationConfig'
  { -- | The confidence level you plan to use to identify if unsafe content is
    -- present during inference.
    confidenceThreshold :: Prelude.Maybe Prelude.Double
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'CustomizationFeatureContentModerationConfig' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'confidenceThreshold', 'customizationFeatureContentModerationConfig_confidenceThreshold' - The confidence level you plan to use to identify if unsafe content is
-- present during inference.
newCustomizationFeatureContentModerationConfig ::
  CustomizationFeatureContentModerationConfig
newCustomizationFeatureContentModerationConfig =
  CustomizationFeatureContentModerationConfig'
    { confidenceThreshold =
        Prelude.Nothing
    }

-- | The confidence level you plan to use to identify if unsafe content is
-- present during inference.
customizationFeatureContentModerationConfig_confidenceThreshold :: Lens.Lens' CustomizationFeatureContentModerationConfig (Prelude.Maybe Prelude.Double)
customizationFeatureContentModerationConfig_confidenceThreshold = Lens.lens (\CustomizationFeatureContentModerationConfig' {confidenceThreshold} -> confidenceThreshold) (\s@CustomizationFeatureContentModerationConfig' {} a -> s {confidenceThreshold = a} :: CustomizationFeatureContentModerationConfig)

instance
  Data.FromJSON
    CustomizationFeatureContentModerationConfig
  where
  parseJSON =
    Data.withObject
      "CustomizationFeatureContentModerationConfig"
      ( \x ->
          CustomizationFeatureContentModerationConfig'
            Prelude.<$> (x Data..:? "ConfidenceThreshold")
      )

instance
  Prelude.Hashable
    CustomizationFeatureContentModerationConfig
  where
  hashWithSalt
    _salt
    CustomizationFeatureContentModerationConfig' {..} =
      _salt `Prelude.hashWithSalt` confidenceThreshold

instance
  Prelude.NFData
    CustomizationFeatureContentModerationConfig
  where
  rnf CustomizationFeatureContentModerationConfig' {..} =
    Prelude.rnf confidenceThreshold

instance
  Data.ToJSON
    CustomizationFeatureContentModerationConfig
  where
  toJSON
    CustomizationFeatureContentModerationConfig' {..} =
      Data.object
        ( Prelude.catMaybes
            [ ("ConfidenceThreshold" Data..=)
                Prelude.<$> confidenceThreshold
            ]
        )
