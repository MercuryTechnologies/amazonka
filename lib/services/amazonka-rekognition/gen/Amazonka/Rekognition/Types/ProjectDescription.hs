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
-- Module      : Amazonka.Rekognition.Types.ProjectDescription
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.ProjectDescription where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.CustomizationFeature
import Amazonka.Rekognition.Types.DatasetMetadata
import Amazonka.Rekognition.Types.ProjectAutoUpdate
import Amazonka.Rekognition.Types.ProjectStatus

-- | A description of an Amazon Rekognition Custom Labels project. For more
-- information, see DescribeProjects.
--
-- /See:/ 'newProjectDescription' smart constructor.
data ProjectDescription = ProjectDescription'
  { -- | Indicates whether automatic retraining will be attempted for the
    -- versions of the project. Applies only to adapters.
    autoUpdate :: Prelude.Maybe ProjectAutoUpdate,
    -- | The Unix timestamp for the date and time that the project was created.
    creationTimestamp :: Prelude.Maybe Data.POSIX,
    -- | Information about the training and test datasets in the project.
    datasets :: Prelude.Maybe [DatasetMetadata],
    -- | Specifies the project that is being customized.
    feature :: Prelude.Maybe CustomizationFeature,
    -- | The Amazon Resource Name (ARN) of the project.
    projectArn :: Prelude.Maybe Prelude.Text,
    -- | The current status of the project.
    status :: Prelude.Maybe ProjectStatus
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'ProjectDescription' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'autoUpdate', 'projectDescription_autoUpdate' - Indicates whether automatic retraining will be attempted for the
-- versions of the project. Applies only to adapters.
--
-- 'creationTimestamp', 'projectDescription_creationTimestamp' - The Unix timestamp for the date and time that the project was created.
--
-- 'datasets', 'projectDescription_datasets' - Information about the training and test datasets in the project.
--
-- 'feature', 'projectDescription_feature' - Specifies the project that is being customized.
--
-- 'projectArn', 'projectDescription_projectArn' - The Amazon Resource Name (ARN) of the project.
--
-- 'status', 'projectDescription_status' - The current status of the project.
newProjectDescription ::
  ProjectDescription
newProjectDescription =
  ProjectDescription'
    { autoUpdate = Prelude.Nothing,
      creationTimestamp = Prelude.Nothing,
      datasets = Prelude.Nothing,
      feature = Prelude.Nothing,
      projectArn = Prelude.Nothing,
      status = Prelude.Nothing
    }

-- | Indicates whether automatic retraining will be attempted for the
-- versions of the project. Applies only to adapters.
projectDescription_autoUpdate :: Lens.Lens' ProjectDescription (Prelude.Maybe ProjectAutoUpdate)
projectDescription_autoUpdate = Lens.lens (\ProjectDescription' {autoUpdate} -> autoUpdate) (\s@ProjectDescription' {} a -> s {autoUpdate = a} :: ProjectDescription)

-- | The Unix timestamp for the date and time that the project was created.
projectDescription_creationTimestamp :: Lens.Lens' ProjectDescription (Prelude.Maybe Prelude.UTCTime)
projectDescription_creationTimestamp = Lens.lens (\ProjectDescription' {creationTimestamp} -> creationTimestamp) (\s@ProjectDescription' {} a -> s {creationTimestamp = a} :: ProjectDescription) Prelude.. Lens.mapping Data._Time

-- | Information about the training and test datasets in the project.
projectDescription_datasets :: Lens.Lens' ProjectDescription (Prelude.Maybe [DatasetMetadata])
projectDescription_datasets = Lens.lens (\ProjectDescription' {datasets} -> datasets) (\s@ProjectDescription' {} a -> s {datasets = a} :: ProjectDescription) Prelude.. Lens.mapping Lens.coerced

-- | Specifies the project that is being customized.
projectDescription_feature :: Lens.Lens' ProjectDescription (Prelude.Maybe CustomizationFeature)
projectDescription_feature = Lens.lens (\ProjectDescription' {feature} -> feature) (\s@ProjectDescription' {} a -> s {feature = a} :: ProjectDescription)

-- | The Amazon Resource Name (ARN) of the project.
projectDescription_projectArn :: Lens.Lens' ProjectDescription (Prelude.Maybe Prelude.Text)
projectDescription_projectArn = Lens.lens (\ProjectDescription' {projectArn} -> projectArn) (\s@ProjectDescription' {} a -> s {projectArn = a} :: ProjectDescription)

-- | The current status of the project.
projectDescription_status :: Lens.Lens' ProjectDescription (Prelude.Maybe ProjectStatus)
projectDescription_status = Lens.lens (\ProjectDescription' {status} -> status) (\s@ProjectDescription' {} a -> s {status = a} :: ProjectDescription)

instance Data.FromJSON ProjectDescription where
  parseJSON =
    Data.withObject
      "ProjectDescription"
      ( \x ->
          ProjectDescription'
            Prelude.<$> (x Data..:? "AutoUpdate")
            Prelude.<*> (x Data..:? "CreationTimestamp")
            Prelude.<*> (x Data..:? "Datasets" Data..!= Prelude.mempty)
            Prelude.<*> (x Data..:? "Feature")
            Prelude.<*> (x Data..:? "ProjectArn")
            Prelude.<*> (x Data..:? "Status")
      )

instance Prelude.Hashable ProjectDescription where
  hashWithSalt _salt ProjectDescription' {..} =
    _salt
      `Prelude.hashWithSalt` autoUpdate
      `Prelude.hashWithSalt` creationTimestamp
      `Prelude.hashWithSalt` datasets
      `Prelude.hashWithSalt` feature
      `Prelude.hashWithSalt` projectArn
      `Prelude.hashWithSalt` status

instance Prelude.NFData ProjectDescription where
  rnf ProjectDescription' {..} =
    Prelude.rnf autoUpdate
      `Prelude.seq` Prelude.rnf creationTimestamp
      `Prelude.seq` Prelude.rnf datasets
      `Prelude.seq` Prelude.rnf feature
      `Prelude.seq` Prelude.rnf projectArn
      `Prelude.seq` Prelude.rnf status
