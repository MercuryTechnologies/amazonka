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
-- Module      : Amazonka.Rekognition.Types.Challenge
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.Challenge where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.ChallengeType

-- | Describes the type and version of the challenge being used for the Face
-- Liveness session.
--
-- /See:/ 'newChallenge' smart constructor.
data Challenge = Challenge'
  { -- | The type of the challenge being used for the Face Liveness session.
    type' :: ChallengeType,
    -- | The version of the challenge being used for the Face Liveness session.
    version :: Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'Challenge' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'type'', 'challenge_type' - The type of the challenge being used for the Face Liveness session.
--
-- 'version', 'challenge_version' - The version of the challenge being used for the Face Liveness session.
newChallenge ::
  -- | 'type''
  ChallengeType ->
  -- | 'version'
  Prelude.Text ->
  Challenge
newChallenge pType_ pVersion_ =
  Challenge' {type' = pType_, version = pVersion_}

-- | The type of the challenge being used for the Face Liveness session.
challenge_type :: Lens.Lens' Challenge ChallengeType
challenge_type = Lens.lens (\Challenge' {type'} -> type') (\s@Challenge' {} a -> s {type' = a} :: Challenge)

-- | The version of the challenge being used for the Face Liveness session.
challenge_version :: Lens.Lens' Challenge Prelude.Text
challenge_version = Lens.lens (\Challenge' {version} -> version) (\s@Challenge' {} a -> s {version = a} :: Challenge)

instance Data.FromJSON Challenge where
  parseJSON =
    Data.withObject
      "Challenge"
      ( \x ->
          Challenge'
            Prelude.<$> (x Data..: "Type")
            Prelude.<*> (x Data..: "Version")
      )

instance Prelude.Hashable Challenge where
  hashWithSalt _salt Challenge' {..} =
    _salt
      `Prelude.hashWithSalt` type'
      `Prelude.hashWithSalt` version

instance Prelude.NFData Challenge where
  rnf Challenge' {..} =
    Prelude.rnf type' `Prelude.seq` Prelude.rnf version
