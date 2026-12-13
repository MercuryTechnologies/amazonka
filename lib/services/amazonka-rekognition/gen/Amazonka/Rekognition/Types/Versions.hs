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
-- Module      : Amazonka.Rekognition.Types.Versions
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.Versions where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude

-- | Object specifying the acceptable range of challenge versions.
--
-- /See:/ 'newVersions' smart constructor.
data Versions = Versions'
  { -- | The desired maximum version for the challenge.
    maximum :: Prelude.Maybe Prelude.Text,
    -- | The desired minimum version for the challenge.
    minimum :: Prelude.Maybe Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'Versions' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'maximum', 'versions_maximum' - The desired maximum version for the challenge.
--
-- 'minimum', 'versions_minimum' - The desired minimum version for the challenge.
newVersions ::
  Versions
newVersions =
  Versions'
    { maximum = Prelude.Nothing,
      minimum = Prelude.Nothing
    }

-- | The desired maximum version for the challenge.
versions_maximum :: Lens.Lens' Versions (Prelude.Maybe Prelude.Text)
versions_maximum = Lens.lens (\Versions' {maximum} -> maximum) (\s@Versions' {} a -> s {maximum = a} :: Versions)

-- | The desired minimum version for the challenge.
versions_minimum :: Lens.Lens' Versions (Prelude.Maybe Prelude.Text)
versions_minimum = Lens.lens (\Versions' {minimum} -> minimum) (\s@Versions' {} a -> s {minimum = a} :: Versions)

instance Prelude.Hashable Versions where
  hashWithSalt _salt Versions' {..} =
    _salt
      `Prelude.hashWithSalt` maximum
      `Prelude.hashWithSalt` minimum

instance Prelude.NFData Versions where
  rnf Versions' {..} =
    Prelude.rnf maximum
      `Prelude.seq` Prelude.rnf minimum

instance Data.ToJSON Versions where
  toJSON Versions' {..} =
    Data.object
      ( Prelude.catMaybes
          [ ("Maximum" Data..=) Prelude.<$> maximum,
            ("Minimum" Data..=) Prelude.<$> minimum
          ]
      )
