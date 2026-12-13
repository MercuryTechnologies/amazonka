{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DuplicateRecordFields #-}
{-# LANGUAGE NamedFieldPuns #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE RecordWildCards #-}
{-# LANGUAGE StrictData #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# OPTIONS_GHC -fno-warn-unused-binds #-}
{-# OPTIONS_GHC -fno-warn-unused-imports #-}
{-# OPTIONS_GHC -fno-warn-unused-matches #-}

-- Derived from AWS service descriptions, licensed under Apache 2.0.

-- |
-- Module      : Amazonka.Rekognition.GetMediaAnalysisJob
-- Copyright   : (c) 2013-2023 Brendan Hay
-- License     : Mozilla Public License, v. 2.0.
-- Maintainer  : Brendan Hay
-- Stability   : auto-generated
-- Portability : non-portable (GHC extensions)
--
-- Service availability notice: Streaming Video and Bulk Image Analysis is
-- no longer available to new customers. For more information, see
-- <https://docs.aws.amazon.com/rekognition/latest/dg/rekognition-availability-changes.html Rekognition feature availability changes>.
--
-- __This change does not impact the availability of other Amazon
-- Rekognition features.__
--
-- Retrieves the results for a given media analysis job. Takes a @JobId@
-- returned by StartMediaAnalysisJob.
module Amazonka.Rekognition.GetMediaAnalysisJob
  ( -- * Creating a Request
    GetMediaAnalysisJob (..),
    newGetMediaAnalysisJob,

    -- * Request Lenses
    getMediaAnalysisJob_jobId,

    -- * Destructuring the Response
    GetMediaAnalysisJobResponse (..),
    newGetMediaAnalysisJobResponse,

    -- * Response Lenses
    getMediaAnalysisJobResponse_completionTimestamp,
    getMediaAnalysisJobResponse_failureDetails,
    getMediaAnalysisJobResponse_jobName,
    getMediaAnalysisJobResponse_kmsKeyId,
    getMediaAnalysisJobResponse_manifestSummary,
    getMediaAnalysisJobResponse_results,
    getMediaAnalysisJobResponse_httpStatus,
    getMediaAnalysisJobResponse_jobId,
    getMediaAnalysisJobResponse_operationsConfig,
    getMediaAnalysisJobResponse_status,
    getMediaAnalysisJobResponse_creationTimestamp,
    getMediaAnalysisJobResponse_input,
    getMediaAnalysisJobResponse_outputConfig,
  )
where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types
import qualified Amazonka.Request as Request
import qualified Amazonka.Response as Response

-- | /See:/ 'newGetMediaAnalysisJob' smart constructor.
data GetMediaAnalysisJob = GetMediaAnalysisJob'
  { -- | Unique identifier for the media analysis job for which you want to
    -- retrieve results.
    jobId :: Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'GetMediaAnalysisJob' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'jobId', 'getMediaAnalysisJob_jobId' - Unique identifier for the media analysis job for which you want to
-- retrieve results.
newGetMediaAnalysisJob ::
  -- | 'jobId'
  Prelude.Text ->
  GetMediaAnalysisJob
newGetMediaAnalysisJob pJobId_ =
  GetMediaAnalysisJob' {jobId = pJobId_}

-- | Unique identifier for the media analysis job for which you want to
-- retrieve results.
getMediaAnalysisJob_jobId :: Lens.Lens' GetMediaAnalysisJob Prelude.Text
getMediaAnalysisJob_jobId = Lens.lens (\GetMediaAnalysisJob' {jobId} -> jobId) (\s@GetMediaAnalysisJob' {} a -> s {jobId = a} :: GetMediaAnalysisJob)

instance Core.AWSRequest GetMediaAnalysisJob where
  type
    AWSResponse GetMediaAnalysisJob =
      GetMediaAnalysisJobResponse
  request overrides =
    Request.postJSON (overrides defaultService)
  response =
    Response.receiveJSON
      ( \s h x ->
          GetMediaAnalysisJobResponse'
            Prelude.<$> (x Data..?> "CompletionTimestamp")
            Prelude.<*> (x Data..?> "FailureDetails")
            Prelude.<*> (x Data..?> "JobName")
            Prelude.<*> (x Data..?> "KmsKeyId")
            Prelude.<*> (x Data..?> "ManifestSummary")
            Prelude.<*> (x Data..?> "Results")
            Prelude.<*> (Prelude.pure (Prelude.fromEnum s))
            Prelude.<*> (x Data..:> "JobId")
            Prelude.<*> (x Data..:> "OperationsConfig")
            Prelude.<*> (x Data..:> "Status")
            Prelude.<*> (x Data..:> "CreationTimestamp")
            Prelude.<*> (x Data..:> "Input")
            Prelude.<*> (x Data..:> "OutputConfig")
      )

instance Prelude.Hashable GetMediaAnalysisJob where
  hashWithSalt _salt GetMediaAnalysisJob' {..} =
    _salt `Prelude.hashWithSalt` jobId

instance Prelude.NFData GetMediaAnalysisJob where
  rnf GetMediaAnalysisJob' {..} = Prelude.rnf jobId

instance Data.ToHeaders GetMediaAnalysisJob where
  toHeaders =
    Prelude.const
      ( Prelude.mconcat
          [ "X-Amz-Target"
              Data.=# ( "RekognitionService.GetMediaAnalysisJob" ::
                          Prelude.ByteString
                      ),
            "Content-Type"
              Data.=# ( "application/x-amz-json-1.1" ::
                          Prelude.ByteString
                      )
          ]
      )

instance Data.ToJSON GetMediaAnalysisJob where
  toJSON GetMediaAnalysisJob' {..} =
    Data.object
      ( Prelude.catMaybes
          [Prelude.Just ("JobId" Data..= jobId)]
      )

instance Data.ToPath GetMediaAnalysisJob where
  toPath = Prelude.const "/"

instance Data.ToQuery GetMediaAnalysisJob where
  toQuery = Prelude.const Prelude.mempty

-- | /See:/ 'newGetMediaAnalysisJobResponse' smart constructor.
data GetMediaAnalysisJobResponse = GetMediaAnalysisJobResponse'
  { -- | The Unix date and time when the job finished.
    completionTimestamp :: Prelude.Maybe Data.POSIX,
    -- | Details about the error that resulted in failure of the job.
    failureDetails :: Prelude.Maybe MediaAnalysisJobFailureDetails,
    -- | The name of the media analysis job.
    jobName :: Prelude.Maybe Prelude.Text,
    -- | KMS Key that was provided in the creation request.
    kmsKeyId :: Prelude.Maybe Prelude.Text,
    -- | The summary manifest provides statistics on input manifest and errors
    -- identified in the input manifest.
    manifestSummary :: Prelude.Maybe MediaAnalysisManifestSummary,
    -- | Output manifest that contains prediction results.
    results :: Prelude.Maybe MediaAnalysisResults,
    -- | The response's http status code.
    httpStatus :: Prelude.Int,
    -- | The identifier for the media analysis job.
    jobId :: Prelude.Text,
    -- | Operation configurations that were provided during job creation.
    operationsConfig :: MediaAnalysisOperationsConfig,
    -- | The current status of the media analysis job.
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
-- Create a value of 'GetMediaAnalysisJobResponse' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'completionTimestamp', 'getMediaAnalysisJobResponse_completionTimestamp' - The Unix date and time when the job finished.
--
-- 'failureDetails', 'getMediaAnalysisJobResponse_failureDetails' - Details about the error that resulted in failure of the job.
--
-- 'jobName', 'getMediaAnalysisJobResponse_jobName' - The name of the media analysis job.
--
-- 'kmsKeyId', 'getMediaAnalysisJobResponse_kmsKeyId' - KMS Key that was provided in the creation request.
--
-- 'manifestSummary', 'getMediaAnalysisJobResponse_manifestSummary' - The summary manifest provides statistics on input manifest and errors
-- identified in the input manifest.
--
-- 'results', 'getMediaAnalysisJobResponse_results' - Output manifest that contains prediction results.
--
-- 'httpStatus', 'getMediaAnalysisJobResponse_httpStatus' - The response's http status code.
--
-- 'jobId', 'getMediaAnalysisJobResponse_jobId' - The identifier for the media analysis job.
--
-- 'operationsConfig', 'getMediaAnalysisJobResponse_operationsConfig' - Operation configurations that were provided during job creation.
--
-- 'status', 'getMediaAnalysisJobResponse_status' - The current status of the media analysis job.
--
-- 'creationTimestamp', 'getMediaAnalysisJobResponse_creationTimestamp' - The Unix date and time when the job was started.
--
-- 'input', 'getMediaAnalysisJobResponse_input' - Reference to the input manifest that was provided in the job creation
-- request.
--
-- 'outputConfig', 'getMediaAnalysisJobResponse_outputConfig' - Output configuration that was provided in the creation request.
newGetMediaAnalysisJobResponse ::
  -- | 'httpStatus'
  Prelude.Int ->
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
  GetMediaAnalysisJobResponse
newGetMediaAnalysisJobResponse
  pHttpStatus_
  pJobId_
  pOperationsConfig_
  pStatus_
  pCreationTimestamp_
  pInput_
  pOutputConfig_ =
    GetMediaAnalysisJobResponse'
      { completionTimestamp =
          Prelude.Nothing,
        failureDetails = Prelude.Nothing,
        jobName = Prelude.Nothing,
        kmsKeyId = Prelude.Nothing,
        manifestSummary = Prelude.Nothing,
        results = Prelude.Nothing,
        httpStatus = pHttpStatus_,
        jobId = pJobId_,
        operationsConfig = pOperationsConfig_,
        status = pStatus_,
        creationTimestamp =
          Data._Time Lens.# pCreationTimestamp_,
        input = pInput_,
        outputConfig = pOutputConfig_
      }

-- | The Unix date and time when the job finished.
getMediaAnalysisJobResponse_completionTimestamp :: Lens.Lens' GetMediaAnalysisJobResponse (Prelude.Maybe Prelude.UTCTime)
getMediaAnalysisJobResponse_completionTimestamp = Lens.lens (\GetMediaAnalysisJobResponse' {completionTimestamp} -> completionTimestamp) (\s@GetMediaAnalysisJobResponse' {} a -> s {completionTimestamp = a} :: GetMediaAnalysisJobResponse) Prelude.. Lens.mapping Data._Time

-- | Details about the error that resulted in failure of the job.
getMediaAnalysisJobResponse_failureDetails :: Lens.Lens' GetMediaAnalysisJobResponse (Prelude.Maybe MediaAnalysisJobFailureDetails)
getMediaAnalysisJobResponse_failureDetails = Lens.lens (\GetMediaAnalysisJobResponse' {failureDetails} -> failureDetails) (\s@GetMediaAnalysisJobResponse' {} a -> s {failureDetails = a} :: GetMediaAnalysisJobResponse)

-- | The name of the media analysis job.
getMediaAnalysisJobResponse_jobName :: Lens.Lens' GetMediaAnalysisJobResponse (Prelude.Maybe Prelude.Text)
getMediaAnalysisJobResponse_jobName = Lens.lens (\GetMediaAnalysisJobResponse' {jobName} -> jobName) (\s@GetMediaAnalysisJobResponse' {} a -> s {jobName = a} :: GetMediaAnalysisJobResponse)

-- | KMS Key that was provided in the creation request.
getMediaAnalysisJobResponse_kmsKeyId :: Lens.Lens' GetMediaAnalysisJobResponse (Prelude.Maybe Prelude.Text)
getMediaAnalysisJobResponse_kmsKeyId = Lens.lens (\GetMediaAnalysisJobResponse' {kmsKeyId} -> kmsKeyId) (\s@GetMediaAnalysisJobResponse' {} a -> s {kmsKeyId = a} :: GetMediaAnalysisJobResponse)

-- | The summary manifest provides statistics on input manifest and errors
-- identified in the input manifest.
getMediaAnalysisJobResponse_manifestSummary :: Lens.Lens' GetMediaAnalysisJobResponse (Prelude.Maybe MediaAnalysisManifestSummary)
getMediaAnalysisJobResponse_manifestSummary = Lens.lens (\GetMediaAnalysisJobResponse' {manifestSummary} -> manifestSummary) (\s@GetMediaAnalysisJobResponse' {} a -> s {manifestSummary = a} :: GetMediaAnalysisJobResponse)

-- | Output manifest that contains prediction results.
getMediaAnalysisJobResponse_results :: Lens.Lens' GetMediaAnalysisJobResponse (Prelude.Maybe MediaAnalysisResults)
getMediaAnalysisJobResponse_results = Lens.lens (\GetMediaAnalysisJobResponse' {results} -> results) (\s@GetMediaAnalysisJobResponse' {} a -> s {results = a} :: GetMediaAnalysisJobResponse)

-- | The response's http status code.
getMediaAnalysisJobResponse_httpStatus :: Lens.Lens' GetMediaAnalysisJobResponse Prelude.Int
getMediaAnalysisJobResponse_httpStatus = Lens.lens (\GetMediaAnalysisJobResponse' {httpStatus} -> httpStatus) (\s@GetMediaAnalysisJobResponse' {} a -> s {httpStatus = a} :: GetMediaAnalysisJobResponse)

-- | The identifier for the media analysis job.
getMediaAnalysisJobResponse_jobId :: Lens.Lens' GetMediaAnalysisJobResponse Prelude.Text
getMediaAnalysisJobResponse_jobId = Lens.lens (\GetMediaAnalysisJobResponse' {jobId} -> jobId) (\s@GetMediaAnalysisJobResponse' {} a -> s {jobId = a} :: GetMediaAnalysisJobResponse)

-- | Operation configurations that were provided during job creation.
getMediaAnalysisJobResponse_operationsConfig :: Lens.Lens' GetMediaAnalysisJobResponse MediaAnalysisOperationsConfig
getMediaAnalysisJobResponse_operationsConfig = Lens.lens (\GetMediaAnalysisJobResponse' {operationsConfig} -> operationsConfig) (\s@GetMediaAnalysisJobResponse' {} a -> s {operationsConfig = a} :: GetMediaAnalysisJobResponse)

-- | The current status of the media analysis job.
getMediaAnalysisJobResponse_status :: Lens.Lens' GetMediaAnalysisJobResponse MediaAnalysisJobStatus
getMediaAnalysisJobResponse_status = Lens.lens (\GetMediaAnalysisJobResponse' {status} -> status) (\s@GetMediaAnalysisJobResponse' {} a -> s {status = a} :: GetMediaAnalysisJobResponse)

-- | The Unix date and time when the job was started.
getMediaAnalysisJobResponse_creationTimestamp :: Lens.Lens' GetMediaAnalysisJobResponse Prelude.UTCTime
getMediaAnalysisJobResponse_creationTimestamp = Lens.lens (\GetMediaAnalysisJobResponse' {creationTimestamp} -> creationTimestamp) (\s@GetMediaAnalysisJobResponse' {} a -> s {creationTimestamp = a} :: GetMediaAnalysisJobResponse) Prelude.. Data._Time

-- | Reference to the input manifest that was provided in the job creation
-- request.
getMediaAnalysisJobResponse_input :: Lens.Lens' GetMediaAnalysisJobResponse MediaAnalysisInput
getMediaAnalysisJobResponse_input = Lens.lens (\GetMediaAnalysisJobResponse' {input} -> input) (\s@GetMediaAnalysisJobResponse' {} a -> s {input = a} :: GetMediaAnalysisJobResponse)

-- | Output configuration that was provided in the creation request.
getMediaAnalysisJobResponse_outputConfig :: Lens.Lens' GetMediaAnalysisJobResponse MediaAnalysisOutputConfig
getMediaAnalysisJobResponse_outputConfig = Lens.lens (\GetMediaAnalysisJobResponse' {outputConfig} -> outputConfig) (\s@GetMediaAnalysisJobResponse' {} a -> s {outputConfig = a} :: GetMediaAnalysisJobResponse)

instance Prelude.NFData GetMediaAnalysisJobResponse where
  rnf GetMediaAnalysisJobResponse' {..} =
    Prelude.rnf completionTimestamp
      `Prelude.seq` Prelude.rnf failureDetails
      `Prelude.seq` Prelude.rnf jobName
      `Prelude.seq` Prelude.rnf kmsKeyId
      `Prelude.seq` Prelude.rnf manifestSummary
      `Prelude.seq` Prelude.rnf results
      `Prelude.seq` Prelude.rnf httpStatus
      `Prelude.seq` Prelude.rnf jobId
      `Prelude.seq` Prelude.rnf operationsConfig
      `Prelude.seq` Prelude.rnf status
      `Prelude.seq` Prelude.rnf creationTimestamp
      `Prelude.seq` Prelude.rnf input
      `Prelude.seq` Prelude.rnf outputConfig
