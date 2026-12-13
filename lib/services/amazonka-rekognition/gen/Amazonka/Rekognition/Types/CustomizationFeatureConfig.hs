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
-- Module      : Amazonka.Rekognition.Types.CustomizationFeatureConfig
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.CustomizationFeatureConfig where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.CustomizationFeatureContentModerationConfig

-- | Feature specific configuration for the training job. Configuration
-- provided for the job must match the feature type parameter associated
-- with project. If configuration and feature type do not match an
-- InvalidParameterException is returned.
--
-- /See:/ 'newCustomizationFeatureConfig' smart constructor.
data CustomizationFeatureConfig = CustomizationFeatureConfig'
  { -- | Configuration options for Custom Moderation training.
    contentModeration :: Prelude.Maybe CustomizationFeatureContentModerationConfig
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'CustomizationFeatureConfig' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'contentModeration', 'customizationFeatureConfig_contentModeration' - Configuration options for Custom Moderation training.
newCustomizationFeatureConfig ::
  CustomizationFeatureConfig
newCustomizationFeatureConfig =
  CustomizationFeatureConfig'
    { contentModeration =
        Prelude.Nothing
    }

-- | Configuration options for Custom Moderation training.
customizationFeatureConfig_contentModeration :: Lens.Lens' CustomizationFeatureConfig (Prelude.Maybe CustomizationFeatureContentModerationConfig)
customizationFeatureConfig_contentModeration = Lens.lens (\CustomizationFeatureConfig' {contentModeration} -> contentModeration) (\s@CustomizationFeatureConfig' {} a -> s {contentModeration = a} :: CustomizationFeatureConfig)

instance Data.FromJSON CustomizationFeatureConfig where
  parseJSON =
    Data.withObject
      "CustomizationFeatureConfig"
      ( \x ->
          CustomizationFeatureConfig'
            Prelude.<$> (x Data..:? "ContentModeration")
      )

instance Prelude.Hashable CustomizationFeatureConfig where
  hashWithSalt _salt CustomizationFeatureConfig' {..} =
    _salt `Prelude.hashWithSalt` contentModeration

instance Prelude.NFData CustomizationFeatureConfig where
  rnf CustomizationFeatureConfig' {..} =
    Prelude.rnf contentModeration

instance Data.ToJSON CustomizationFeatureConfig where
  toJSON CustomizationFeatureConfig' {..} =
    Data.object
      ( Prelude.catMaybes
          [ ("ContentModeration" Data..=)
              Prelude.<$> contentModeration
          ]
      )
