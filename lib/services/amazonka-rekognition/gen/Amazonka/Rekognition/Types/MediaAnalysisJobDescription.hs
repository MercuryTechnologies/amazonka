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
-- Module      : Amazonka.Rekognition.Types.MediaAnalysisJobDescription
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
module Amazonka.Rekognition.Types.MediaAnalysisJobDescription where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types.MediaAnalysisInput
import Amazonka.Rekognition.Types.MediaAnalysisJobFailureDetails
import Amazonka.Rekognition.Types.MediaAnalysisJobStatus
import Amazonka.Rekognition.Types.MediaAnalysisManifestSummary
import Amazonka.Rekognition.Types.MediaAnalysisOperationsConfig
import Amazonka.Rekognition.Types.MediaAnalysisOutputConfig
import Amazonka.Rekognition.Types.MediaAnalysisResults

-- | Description for a media analysis job.
--
-- /See:/ 'newMediaAnalysisJobDescription' smart constructor.
data MediaAnalysisJobDescription = MediaAnalysisJobDescription'
  { -- | The Unix date and time when the job finished.
    completionTimestamp :: Prelude.Maybe Data.POSIX,
    -- | Details about the error that resulted in failure of the job.
    failureDetails :: Prelude.Maybe MediaAnalysisJobFailureDetails,
    -- | The name of a media analysis job.
    jobName :: Prelude.Maybe Prelude.Text,
    -- | KMS Key that was provided in the creation request.
    kmsKeyId :: Prelude.Maybe Prelude.Text,
    -- | Provides statistics on input manifest and errors identified in the input
    -- manifest.
    manifestSummary :: Prelude.Maybe MediaAnalysisManifestSummary,
    -- | Output manifest that contains prediction results.
    results :: Prelude.Maybe MediaAnalysisResults,
    -- | The identifier for a media analysis job.
    jobId :: Prelude.Text,
    -- | Operation configurations that were provided during job creation.
    operationsConfig :: MediaAnalysisOperationsConfig,
    -- | The status of the media analysis job being retrieved.
    status :: MediaAnalysisJobStatus,
    -- | The Unix date and time when the job was started.
    creationTimestamp :: Data.POSIX,
    -- | Reference to the input manifest that was provided in the job creation
    -- request.
    input :: MediaAnalysisInput,
    -- | Output configuration that was provided in the creation request.
    outputConfig :: MediaAnalysisOutputConfig
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'MediaAnalysisJobDescription' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'completionTimestamp', 'mediaAnalysisJobDescription_completionTimestamp' - The Unix date and time when the job finished.
--
-- 'failureDetails', 'mediaAnalysisJobDescription_failureDetails' - Details about the error that resulted in failure of the job.
--
-- 'jobName', 'mediaAnalysisJobDescription_jobName' - The name of a media analysis job.
--
-- 'kmsKeyId', 'mediaAnalysisJobDescription_kmsKeyId' - KMS Key that was provided in the creation request.
--
-- 'manifestSummary', 'mediaAnalysisJobDescription_manifestSummary' - Provides statistics on input manifest and errors identified in the input
-- manifest.
--
-- 'results', 'mediaAnalysisJobDescription_results' - Output manifest that contains prediction results.
--
-- 'jobId', 'mediaAnalysisJobDescription_jobId' - The identifier for a media analysis job.
--
-- 'operationsConfig', 'mediaAnalysisJobDescription_operationsConfig' - Operation configurations that were provided during job creation.
--
-- 'status', 'mediaAnalysisJobDescription_status' - The status of the media analysis job being retrieved.
--
-- 'creationTimestamp', 'mediaAnalysisJobDescription_creationTimestamp' - The Unix date and time when the job was started.
--
-- 'input', 'mediaAnalysisJobDescription_input' - Reference to the input manifest that was provided in the job creation
-- request.
--
-- 'outputConfig', 'mediaAnalysisJobDescription_outputConfig' - Output configuration that was provided in the creation request.
newMediaAnalysisJobDescription ::
  -- | 'jobId'
  Prelude.Text ->
  -- | 'operationsConfig'
  MediaAnalysisOperationsConfig ->
  -- | 'status'
  MediaAnalysisJobStatus ->
  -- | 'creationTimestamp'
  Prelude.UTCTime ->
  -- | 'input'
  MediaAnalysisInput ->
  -- | 'outputConfig'
  MediaAnalysisOutputConfig ->
  MediaAnalysisJobDescription
newMediaAnalysisJobDescription
  pJobId_
  pOperationsConfig_
  pStatus_
  pCreationTimestamp_
  pInput_
  pOutputConfig_ =
    MediaAnalysisJobDescription'
      { completionTimestamp =
          Prelude.Nothing,
        failureDetails = Prelude.Nothing,
        jobName = Prelude.Nothing,
        kmsKeyId = Prelude.Nothing,
        manifestSummary = Prelude.Nothing,
        results = Prelude.Nothing,
        jobId = pJobId_,
        operationsConfig = pOperationsConfig_,
        status = pStatus_,
        creationTimestamp =
          Data._Time Lens.# pCreationTimestamp_,
        input = pInput_,
        outputConfig = pOutputConfig_
      }

-- | The Unix date and time when the job finished.
mediaAnalysisJobDescription_completionTimestamp :: Lens.Lens' MediaAnalysisJobDescription (Prelude.Maybe Prelude.UTCTime)
mediaAnalysisJobDescription_completionTimestamp = Lens.lens (\MediaAnalysisJobDescription' {completionTimestamp} -> completionTimestamp) (\s@MediaAnalysisJobDescription' {} a -> s {completionTimestamp = a} :: MediaAnalysisJobDescription) Prelude.. Lens.mapping Data._Time

-- | Details about the error that resulted in failure of the job.
mediaAnalysisJobDescription_failureDetails :: Lens.Lens' MediaAnalysisJobDescription (Prelude.Maybe MediaAnalysisJobFailureDetails)
mediaAnalysisJobDescription_failureDetails = Lens.lens (\MediaAnalysisJobDescription' {failureDetails} -> failureDetails) (\s@MediaAnalysisJobDescription' {} a -> s {failureDetails = a} :: MediaAnalysisJobDescription)

-- | The name of a media analysis job.
mediaAnalysisJobDescription_jobName :: Lens.Lens' MediaAnalysisJobDescription (Prelude.Maybe Prelude.Text)
mediaAnalysisJobDescription_jobName = Lens.lens (\MediaAnalysisJobDescription' {jobName} -> jobName) (\s@MediaAnalysisJobDescription' {} a -> s {jobName = a} :: MediaAnalysisJobDescription)

-- | KMS Key that was provided in the creation request.
mediaAnalysisJobDescription_kmsKeyId :: Lens.Lens' MediaAnalysisJobDescription (Prelude.Maybe Prelude.Text)
mediaAnalysisJobDescription_kmsKeyId = Lens.lens (\MediaAnalysisJobDescription' {kmsKeyId} -> kmsKeyId) (\s@MediaAnalysisJobDescription' {} a -> s {kmsKeyId = a} :: MediaAnalysisJobDescription)

-- | Provides statistics on input manifest and errors identified in the input
-- manifest.
mediaAnalysisJobDescription_manifestSummary :: Lens.Lens' MediaAnalysisJobDescription (Prelude.Maybe MediaAnalysisManifestSummary)
mediaAnalysisJobDescription_manifestSummary = Lens.lens (\MediaAnalysisJobDescription' {manifestSummary} -> manifestSummary) (\s@MediaAnalysisJobDescription' {} a -> s {manifestSummary = a} :: MediaAnalysisJobDescription)

-- | Output manifest that contains prediction results.
mediaAnalysisJobDescription_results :: Lens.Lens' MediaAnalysisJobDescription (Prelude.Maybe MediaAnalysisResults)
mediaAnalysisJobDescription_results = Lens.lens (\MediaAnalysisJobDescription' {results} -> results) (\s@MediaAnalysisJobDescription' {} a -> s {results = a} :: MediaAnalysisJobDescription)

-- | The identifier for a media analysis job.
mediaAnalysisJobDescription_jobId :: Lens.Lens' MediaAnalysisJobDescription Prelude.Text
mediaAnalysisJobDescription_jobId = Lens.lens (\MediaAnalysisJobDescription' {jobId} -> jobId) (\s@MediaAnalysisJobDescription' {} a -> s {jobId = a} :: MediaAnalysisJobDescription)

-- | Operation configurations that were provided during job creation.
mediaAnalysisJobDescription_operationsConfig :: Lens.Lens' MediaAnalysisJobDescription MediaAnalysisOperationsConfig
mediaAnalysisJobDescription_operationsConfig = Lens.lens (\MediaAnalysisJobDescription' {operationsConfig} -> operationsConfig) (\s@MediaAnalysisJobDescription' {} a -> s {operationsConfig = a} :: MediaAnalysisJobDescription)

-- | The status of the media analysis job being retrieved.
mediaAnalysisJobDescription_status :: Lens.Lens' MediaAnalysisJobDescription MediaAnalysisJobStatus
mediaAnalysisJobDescription_status = Lens.lens (\MediaAnalysisJobDescription' {status} -> status) (\s@MediaAnalysisJobDescription' {} a -> s {status = a} :: MediaAnalysisJobDescription)

-- | The Unix date and time when the job was started.
mediaAnalysisJobDescription_creationTimestamp :: Lens.Lens' MediaAnalysisJobDescription Prelude.UTCTime
mediaAnalysisJobDescription_creationTimestamp = Lens.lens (\MediaAnalysisJobDescription' {creationTimestamp} -> creationTimestamp) (\s@MediaAnalysisJobDescription' {} a -> s {creationTimestamp = a} :: MediaAnalysisJobDescription) Prelude.. Data._Time

-- | Reference to the input manifest that was provided in the job creation
-- request.
mediaAnalysisJobDescription_input :: Lens.Lens' MediaAnalysisJobDescription MediaAnalysisInput
mediaAnalysisJobDescription_input = Lens.lens (\MediaAnalysisJobDescription' {input} -> input) (\s@MediaAnalysisJobDescription' {} a -> s {input = a} :: MediaAnalysisJobDescription)

-- | Output configuration that was provided in the creation request.
mediaAnalysisJobDescription_outputConfig :: Lens.Lens' MediaAnalysisJobDescription MediaAnalysisOutputConfig
mediaAnalysisJobDescription_outputConfig = Lens.lens (\MediaAnalysisJobDescription' {outputConfig} -> outputConfig) (\s@MediaAnalysisJobDescription' {} a -> s {outputConfig = a} :: MediaAnalysisJobDescription)

instance Data.FromJSON MediaAnalysisJobDescription where
  parseJSON =
    Data.withObject
      "MediaAnalysisJobDescription"
      ( \x ->
          MediaAnalysisJobDescription'
            Prelude.<$> (x Data..:? "CompletionTimestamp")
            Prelude.<*> (x Data..:? "FailureDetails")
            Prelude.<*> (x Data..:? "JobName")
            Prelude.<*> (x Data..:? "KmsKeyId")
            Prelude.<*> (x Data..:? "ManifestSummary")
            Prelude.<*> (x Data..:? "Results")
            Prelude.<*> (x Data..: "JobId")
            Prelude.<*> (x Data..: "OperationsConfig")
            Prelude.<*> (x Data..: "Status")
            Prelude.<*> (x Data..: "CreationTimestamp")
            Prelude.<*> (x Data..: "Input")
            Prelude.<*> (x Data..: "OutputConfig")
      )

instance Prelude.Hashable MediaAnalysisJobDescription where
  hashWithSalt _salt MediaAnalysisJobDescription' {..} =
    _salt
      `Prelude.hashWithSalt` completionTimestamp
      `Prelude.hashWithSalt` failureDetails
      `Prelude.hashWithSalt` jobName
      `Prelude.hashWithSalt` kmsKeyId
      `Prelude.hashWithSalt` manifestSummary
      `Prelude.hashWithSalt` results
      `Prelude.hashWithSalt` jobId
      `Prelude.hashWithSalt` operationsConfig
      `Prelude.hashWithSalt` status
      `Prelude.hashWithSalt` creationTimestamp
      `Prelude.hashWithSalt` input
      `Prelude.hashWithSalt` outputConfig

instance Prelude.NFData MediaAnalysisJobDescription where
  rnf MediaAnalysisJobDescription' {..} =
    Prelude.rnf completionTimestamp
      `Prelude.seq` Prelude.rnf failureDetails
      `Prelude.seq` Prelude.rnf jobName
      `Prelude.seq` Prelude.rnf kmsKeyId
      `Prelude.seq` Prelude.rnf manifestSummary
      `Prelude.seq` Prelude.rnf results
      `Prelude.seq` Prelude.rnf jobId
      `Prelude.seq` Prelude.rnf operationsConfig
      `Prelude.seq` Prelude.rnf status
      `Prelude.seq` Prelude.rnf creationTimestamp
      `Prelude.seq` Prelude.rnf input
      `Prelude.seq` Prelude.rnf outputConfig
