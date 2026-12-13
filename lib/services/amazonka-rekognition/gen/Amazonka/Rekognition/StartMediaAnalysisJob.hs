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
-- Module      : Amazonka.Rekognition.StartMediaAnalysisJob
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
-- Initiates a new media analysis job. Accepts a manifest file in an Amazon
-- S3 bucket. The output is a manifest file and a summary of the manifest
-- stored in the Amazon S3 bucket.
module Amazonka.Rekognition.StartMediaAnalysisJob
  ( -- * Creating a Request
    StartMediaAnalysisJob (..),
    newStartMediaAnalysisJob,

    -- * Request Lenses
    startMediaAnalysisJob_clientRequestToken,
    startMediaAnalysisJob_jobName,
    startMediaAnalysisJob_kmsKeyId,
    startMediaAnalysisJob_operationsConfig,
    startMediaAnalysisJob_input,
    startMediaAnalysisJob_outputConfig,

    -- * Destructuring the Response
    StartMediaAnalysisJobResponse (..),
    newStartMediaAnalysisJobResponse,

    -- * Response Lenses
    startMediaAnalysisJobResponse_httpStatus,
    startMediaAnalysisJobResponse_jobId,
  )
where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types
import qualified Amazonka.Request as Request
import qualified Amazonka.Response as Response

-- | /See:/ 'newStartMediaAnalysisJob' smart constructor.
data StartMediaAnalysisJob = StartMediaAnalysisJob'
  { -- | Idempotency token used to prevent the accidental creation of duplicate
    -- versions. If you use the same token with multiple
    -- @StartMediaAnalysisJobRequest@ requests, the same response is returned.
    -- Use @ClientRequestToken@ to prevent the same request from being
    -- processed more than once.
    clientRequestToken :: Prelude.Maybe Prelude.Text,
    -- | The name of the job. Does not have to be unique.
    jobName :: Prelude.Maybe Prelude.Text,
    -- | The identifier of customer managed AWS KMS key (name or ARN). The key is
    -- used to encrypt images copied into the service. The key is also used to
    -- encrypt results and manifest files written to the output Amazon S3
    -- bucket.
    kmsKeyId :: Prelude.Maybe Prelude.Text,
    -- | Configuration options for the media analysis job to be created.
    operationsConfig :: MediaAnalysisOperationsConfig,
    -- | Input data to be analyzed by the job.
    input :: MediaAnalysisInput,
    -- | The Amazon S3 bucket location to store the results.
    outputConfig :: MediaAnalysisOutputConfig
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'StartMediaAnalysisJob' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'clientRequestToken', 'startMediaAnalysisJob_clientRequestToken' - Idempotency token used to prevent the accidental creation of duplicate
-- versions. If you use the same token with multiple
-- @StartMediaAnalysisJobRequest@ requests, the same response is returned.
-- Use @ClientRequestToken@ to prevent the same request from being
-- processed more than once.
--
-- 'jobName', 'startMediaAnalysisJob_jobName' - The name of the job. Does not have to be unique.
--
-- 'kmsKeyId', 'startMediaAnalysisJob_kmsKeyId' - The identifier of customer managed AWS KMS key (name or ARN). The key is
-- used to encrypt images copied into the service. The key is also used to
-- encrypt results and manifest files written to the output Amazon S3
-- bucket.
--
-- 'operationsConfig', 'startMediaAnalysisJob_operationsConfig' - Configuration options for the media analysis job to be created.
--
-- 'input', 'startMediaAnalysisJob_input' - Input data to be analyzed by the job.
--
-- 'outputConfig', 'startMediaAnalysisJob_outputConfig' - The Amazon S3 bucket location to store the results.
newStartMediaAnalysisJob ::
  -- | 'operationsConfig'
  MediaAnalysisOperationsConfig ->
  -- | 'input'
  MediaAnalysisInput ->
  -- | 'outputConfig'
  MediaAnalysisOutputConfig ->
  StartMediaAnalysisJob
newStartMediaAnalysisJob
  pOperationsConfig_
  pInput_
  pOutputConfig_ =
    StartMediaAnalysisJob'
      { clientRequestToken =
          Prelude.Nothing,
        jobName = Prelude.Nothing,
        kmsKeyId = Prelude.Nothing,
        operationsConfig = pOperationsConfig_,
        input = pInput_,
        outputConfig = pOutputConfig_
      }

-- | Idempotency token used to prevent the accidental creation of duplicate
-- versions. If you use the same token with multiple
-- @StartMediaAnalysisJobRequest@ requests, the same response is returned.
-- Use @ClientRequestToken@ to prevent the same request from being
-- processed more than once.
startMediaAnalysisJob_clientRequestToken :: Lens.Lens' StartMediaAnalysisJob (Prelude.Maybe Prelude.Text)
startMediaAnalysisJob_clientRequestToken = Lens.lens (\StartMediaAnalysisJob' {clientRequestToken} -> clientRequestToken) (\s@StartMediaAnalysisJob' {} a -> s {clientRequestToken = a} :: StartMediaAnalysisJob)

-- | The name of the job. Does not have to be unique.
startMediaAnalysisJob_jobName :: Lens.Lens' StartMediaAnalysisJob (Prelude.Maybe Prelude.Text)
startMediaAnalysisJob_jobName = Lens.lens (\StartMediaAnalysisJob' {jobName} -> jobName) (\s@StartMediaAnalysisJob' {} a -> s {jobName = a} :: StartMediaAnalysisJob)

-- | The identifier of customer managed AWS KMS key (name or ARN). The key is
-- used to encrypt images copied into the service. The key is also used to
-- encrypt results and manifest files written to the output Amazon S3
-- bucket.
startMediaAnalysisJob_kmsKeyId :: Lens.Lens' StartMediaAnalysisJob (Prelude.Maybe Prelude.Text)
startMediaAnalysisJob_kmsKeyId = Lens.lens (\StartMediaAnalysisJob' {kmsKeyId} -> kmsKeyId) (\s@StartMediaAnalysisJob' {} a -> s {kmsKeyId = a} :: StartMediaAnalysisJob)

-- | Configuration options for the media analysis job to be created.
startMediaAnalysisJob_operationsConfig :: Lens.Lens' StartMediaAnalysisJob MediaAnalysisOperationsConfig
startMediaAnalysisJob_operationsConfig = Lens.lens (\StartMediaAnalysisJob' {operationsConfig} -> operationsConfig) (\s@StartMediaAnalysisJob' {} a -> s {operationsConfig = a} :: StartMediaAnalysisJob)

-- | Input data to be analyzed by the job.
startMediaAnalysisJob_input :: Lens.Lens' StartMediaAnalysisJob MediaAnalysisInput
startMediaAnalysisJob_input = Lens.lens (\StartMediaAnalysisJob' {input} -> input) (\s@StartMediaAnalysisJob' {} a -> s {input = a} :: StartMediaAnalysisJob)

-- | The Amazon S3 bucket location to store the results.
startMediaAnalysisJob_outputConfig :: Lens.Lens' StartMediaAnalysisJob MediaAnalysisOutputConfig
startMediaAnalysisJob_outputConfig = Lens.lens (\StartMediaAnalysisJob' {outputConfig} -> outputConfig) (\s@StartMediaAnalysisJob' {} a -> s {outputConfig = a} :: StartMediaAnalysisJob)

instance Core.AWSRequest StartMediaAnalysisJob where
  type
    AWSResponse StartMediaAnalysisJob =
      StartMediaAnalysisJobResponse
  request overrides =
    Request.postJSON (overrides defaultService)
  response =
    Response.receiveJSON
      ( \s h x ->
          StartMediaAnalysisJobResponse'
            Prelude.<$> (Prelude.pure (Prelude.fromEnum s))
            Prelude.<*> (x Data..:> "JobId")
      )

instance Prelude.Hashable StartMediaAnalysisJob where
  hashWithSalt _salt StartMediaAnalysisJob' {..} =
    _salt
      `Prelude.hashWithSalt` clientRequestToken
      `Prelude.hashWithSalt` jobName
      `Prelude.hashWithSalt` kmsKeyId
      `Prelude.hashWithSalt` operationsConfig
      `Prelude.hashWithSalt` input
      `Prelude.hashWithSalt` outputConfig

instance Prelude.NFData StartMediaAnalysisJob where
  rnf StartMediaAnalysisJob' {..} =
    Prelude.rnf clientRequestToken
      `Prelude.seq` Prelude.rnf jobName
      `Prelude.seq` Prelude.rnf kmsKeyId
      `Prelude.seq` Prelude.rnf operationsConfig
      `Prelude.seq` Prelude.rnf input
      `Prelude.seq` Prelude.rnf outputConfig

instance Data.ToHeaders StartMediaAnalysisJob where
  toHeaders =
    Prelude.const
      ( Prelude.mconcat
          [ "X-Amz-Target"
              Data.=# ( "RekognitionService.StartMediaAnalysisJob" ::
                          Prelude.ByteString
                      ),
            "Content-Type"
              Data.=# ( "application/x-amz-json-1.1" ::
                          Prelude.ByteString
                      )
          ]
      )

instance Data.ToJSON StartMediaAnalysisJob where
  toJSON StartMediaAnalysisJob' {..} =
    Data.object
      ( Prelude.catMaybes
          [ ("ClientRequestToken" Data..=)
              Prelude.<$> clientRequestToken,
            ("JobName" Data..=) Prelude.<$> jobName,
            ("KmsKeyId" Data..=) Prelude.<$> kmsKeyId,
            Prelude.Just
              ("OperationsConfig" Data..= operationsConfig),
            Prelude.Just ("Input" Data..= input),
            Prelude.Just ("OutputConfig" Data..= outputConfig)
          ]
      )

instance Data.ToPath StartMediaAnalysisJob where
  toPath = Prelude.const "/"

instance Data.ToQuery StartMediaAnalysisJob where
  toQuery = Prelude.const Prelude.mempty

-- | /See:/ 'newStartMediaAnalysisJobResponse' smart constructor.
data StartMediaAnalysisJobResponse = StartMediaAnalysisJobResponse'
  { -- | The response's http status code.
    httpStatus :: Prelude.Int,
    -- | Identifier for the created job.
    jobId :: Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'StartMediaAnalysisJobResponse' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'httpStatus', 'startMediaAnalysisJobResponse_httpStatus' - The response's http status code.
--
-- 'jobId', 'startMediaAnalysisJobResponse_jobId' - Identifier for the created job.
newStartMediaAnalysisJobResponse ::
  -- | 'httpStatus'
  Prelude.Int ->
  -- | 'jobId'
  Prelude.Text ->
  StartMediaAnalysisJobResponse
newStartMediaAnalysisJobResponse pHttpStatus_ pJobId_ =
  StartMediaAnalysisJobResponse'
    { httpStatus =
        pHttpStatus_,
      jobId = pJobId_
    }

-- | The response's http status code.
startMediaAnalysisJobResponse_httpStatus :: Lens.Lens' StartMediaAnalysisJobResponse Prelude.Int
startMediaAnalysisJobResponse_httpStatus = Lens.lens (\StartMediaAnalysisJobResponse' {httpStatus} -> httpStatus) (\s@StartMediaAnalysisJobResponse' {} a -> s {httpStatus = a} :: StartMediaAnalysisJobResponse)

-- | Identifier for the created job.
startMediaAnalysisJobResponse_jobId :: Lens.Lens' StartMediaAnalysisJobResponse Prelude.Text
startMediaAnalysisJobResponse_jobId = Lens.lens (\StartMediaAnalysisJobResponse' {jobId} -> jobId) (\s@StartMediaAnalysisJobResponse' {} a -> s {jobId = a} :: StartMediaAnalysisJobResponse)

instance Prelude.NFData StartMediaAnalysisJobResponse where
  rnf StartMediaAnalysisJobResponse' {..} =
    Prelude.rnf httpStatus
      `Prelude.seq` Prelude.rnf jobId
