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
-- Module      : Amazonka.Rekognition.Types.ContentType
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.ContentType where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude

-- | Contains information regarding the confidence and name of a detected
-- content type.
--
-- /See:/ 'newContentType' smart constructor.
data ContentType = ContentType'
  { -- | The confidence level of the label given
    confidence :: Prelude.Maybe Prelude.Double,
    -- | The name of the label
    name :: Prelude.Maybe Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'ContentType' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'confidence', 'contentType_confidence' - The confidence level of the label given
--
-- 'name', 'contentType_name' - The name of the label
newContentType ::
  ContentType
newContentType =
  ContentType'
    { confidence = Prelude.Nothing,
      name = Prelude.Nothing
    }

-- | The confidence level of the label given
contentType_confidence :: Lens.Lens' ContentType (Prelude.Maybe Prelude.Double)
contentType_confidence = Lens.lens (\ContentType' {confidence} -> confidence) (\s@ContentType' {} a -> s {confidence = a} :: ContentType)

-- | The name of the label
contentType_name :: Lens.Lens' ContentType (Prelude.Maybe Prelude.Text)
contentType_name = Lens.lens (\ContentType' {name} -> name) (\s@ContentType' {} a -> s {name = a} :: ContentType)

instance Data.FromJSON ContentType where
  parseJSON =
    Data.withObject
      "ContentType"
      ( \x ->
          ContentType'
            Prelude.<$> (x Data..:? "Confidence")
            Prelude.<*> (x Data..:? "Name")
      )

instance Prelude.Hashable ContentType where
  hashWithSalt _salt ContentType' {..} =
    _salt
      `Prelude.hashWithSalt` confidence
      `Prelude.hashWithSalt` name

instance Prelude.NFData ContentType where
  rnf ContentType' {..} =
    Prelude.rnf confidence
      `Prelude.seq` Prelude.rnf name
