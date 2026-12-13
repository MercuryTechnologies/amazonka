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
-- Module      : Amazonka.Rekognition.Types.ChallengePreference
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.ChallengePreference where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.ChallengeType
import Amazonka.Rekognition.Types.Versions

-- | An ordered list of preferred challenge type and versions.
--
-- /See:/ 'newChallengePreference' smart constructor.
data ChallengePreference = ChallengePreference'
  { -- | The version of the challenges that have been selected for the Face
    -- Liveness session.
    versions :: Prelude.Maybe Versions,
    -- | The types of challenges that have been selected for the Face Liveness
    -- session.
    type' :: ChallengeType
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'ChallengePreference' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'versions', 'challengePreference_versions' - The version of the challenges that have been selected for the Face
-- Liveness session.
--
-- 'type'', 'challengePreference_type' - The types of challenges that have been selected for the Face Liveness
-- session.
newChallengePreference ::
  -- | 'type''
  ChallengeType ->
  ChallengePreference
newChallengePreference pType_ =
  ChallengePreference'
    { versions = Prelude.Nothing,
      type' = pType_
    }

-- | The version of the challenges that have been selected for the Face
-- Liveness session.
challengePreference_versions :: Lens.Lens' ChallengePreference (Prelude.Maybe Versions)
challengePreference_versions = Lens.lens (\ChallengePreference' {versions} -> versions) (\s@ChallengePreference' {} a -> s {versions = a} :: ChallengePreference)

-- | The types of challenges that have been selected for the Face Liveness
-- session.
challengePreference_type :: Lens.Lens' ChallengePreference ChallengeType
challengePreference_type = Lens.lens (\ChallengePreference' {type'} -> type') (\s@ChallengePreference' {} a -> s {type' = a} :: ChallengePreference)

instance Prelude.Hashable ChallengePreference where
  hashWithSalt _salt ChallengePreference' {..} =
    _salt
      `Prelude.hashWithSalt` versions
      `Prelude.hashWithSalt` type'

instance Prelude.NFData ChallengePreference where
  rnf ChallengePreference' {..} =
    Prelude.rnf versions
      `Prelude.seq` Prelude.rnf type'

instance Data.ToJSON ChallengePreference where
  toJSON ChallengePreference' {..} =
    Data.object
      ( Prelude.catMaybes
          [ ("Versions" Data..=) Prelude.<$> versions,
            Prelude.Just ("Type" Data..= type')
          ]
      )
