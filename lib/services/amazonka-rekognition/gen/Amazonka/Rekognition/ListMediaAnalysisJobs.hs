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
-- Module      : Amazonka.Rekognition.ListMediaAnalysisJobs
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
-- Returns a list of media analysis jobs. Results are sorted by
-- @CreationTimestamp@ in descending order.
module Amazonka.Rekognition.ListMediaAnalysisJobs
  ( -- * Creating a Request
    ListMediaAnalysisJobs (..),
    newListMediaAnalysisJobs,

    -- * Request Lenses
    listMediaAnalysisJobs_maxResults,
    listMediaAnalysisJobs_nextToken,

    -- * Destructuring the Response
    ListMediaAnalysisJobsResponse (..),
    newListMediaAnalysisJobsResponse,

    -- * Response Lenses
    listMediaAnalysisJobsResponse_nextToken,
    listMediaAnalysisJobsResponse_httpStatus,
    listMediaAnalysisJobsResponse_mediaAnalysisJobs,
  )
where

import qualified Amazonka.Core as Core
import qualified Amazonka.Core.Lens.Internal as Lens
import qualified Amazonka.Data as Data
import qualified Amazonka.Prelude as Prelude
import Amazonka.Rekognition.Types
import qualified Amazonka.Request as Request
import qualified Amazonka.Response as Response

-- | /See:/ 'newListMediaAnalysisJobs' smart constructor.
data ListMediaAnalysisJobs = ListMediaAnalysisJobs'
  { -- | The maximum number of results to return per paginated call. The largest
    -- value user can specify is 100. If user specifies a value greater than
    -- 100, an @InvalidParameterException@ error occurs. The default value is
    -- 100.
    maxResults :: Prelude.Maybe Prelude.Natural,
    -- | Pagination token, if the previous response was incomplete.
    nextToken :: Prelude.Maybe Prelude.Text
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'ListMediaAnalysisJobs' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'maxResults', 'listMediaAnalysisJobs_maxResults' - The maximum number of results to return per paginated call. The largest
-- value user can specify is 100. If user specifies a value greater than
-- 100, an @InvalidParameterException@ error occurs. The default value is
-- 100.
--
-- 'nextToken', 'listMediaAnalysisJobs_nextToken' - Pagination token, if the previous response was incomplete.
newListMediaAnalysisJobs ::
  ListMediaAnalysisJobs
newListMediaAnalysisJobs =
  ListMediaAnalysisJobs'
    { maxResults =
        Prelude.Nothing,
      nextToken = Prelude.Nothing
    }

-- | The maximum number of results to return per paginated call. The largest
-- value user can specify is 100. If user specifies a value greater than
-- 100, an @InvalidParameterException@ error occurs. The default value is
-- 100.
listMediaAnalysisJobs_maxResults :: Lens.Lens' ListMediaAnalysisJobs (Prelude.Maybe Prelude.Natural)
listMediaAnalysisJobs_maxResults = Lens.lens (\ListMediaAnalysisJobs' {maxResults} -> maxResults) (\s@ListMediaAnalysisJobs' {} a -> s {maxResults = a} :: ListMediaAnalysisJobs)

-- | Pagination token, if the previous response was incomplete.
listMediaAnalysisJobs_nextToken :: Lens.Lens' ListMediaAnalysisJobs (Prelude.Maybe Prelude.Text)
listMediaAnalysisJobs_nextToken = Lens.lens (\ListMediaAnalysisJobs' {nextToken} -> nextToken) (\s@ListMediaAnalysisJobs' {} a -> s {nextToken = a} :: ListMediaAnalysisJobs)

instance Core.AWSRequest ListMediaAnalysisJobs where
  type
    AWSResponse ListMediaAnalysisJobs =
      ListMediaAnalysisJobsResponse
  request overrides =
    Request.postJSON (overrides defaultService)
  response =
    Response.receiveJSON
      ( \s h x ->
          ListMediaAnalysisJobsResponse'
            Prelude.<$> (x Data..?> "NextToken")
            Prelude.<*> (Prelude.pure (Prelude.fromEnum s))
            Prelude.<*> ( x
                            Data..?> "MediaAnalysisJobs"
                            Core..!@ Prelude.mempty
                        )
      )

instance Prelude.Hashable ListMediaAnalysisJobs where
  hashWithSalt _salt ListMediaAnalysisJobs' {..} =
    _salt
      `Prelude.hashWithSalt` maxResults
      `Prelude.hashWithSalt` nextToken

instance Prelude.NFData ListMediaAnalysisJobs where
  rnf ListMediaAnalysisJobs' {..} =
    Prelude.rnf maxResults
      `Prelude.seq` Prelude.rnf nextToken

instance Data.ToHeaders ListMediaAnalysisJobs where
  toHeaders =
    Prelude.const
      ( Prelude.mconcat
          [ "X-Amz-Target"
              Data.=# ( "RekognitionService.ListMediaAnalysisJobs" ::
                          Prelude.ByteString
                      ),
            "Content-Type"
              Data.=# ( "application/x-amz-json-1.1" ::
                          Prelude.ByteString
                      )
          ]
      )

instance Data.ToJSON ListMediaAnalysisJobs where
  toJSON ListMediaAnalysisJobs' {..} =
    Data.object
      ( Prelude.catMaybes
          [ ("MaxResults" Data..=) Prelude.<$> maxResults,
            ("NextToken" Data..=) Prelude.<$> nextToken
          ]
      )

instance Data.ToPath ListMediaAnalysisJobs where
  toPath = Prelude.const "/"

instance Data.ToQuery ListMediaAnalysisJobs where
  toQuery = Prelude.const Prelude.mempty

-- | /See:/ 'newListMediaAnalysisJobsResponse' smart constructor.
data ListMediaAnalysisJobsResponse = ListMediaAnalysisJobsResponse'
  { -- | Pagination token, if the previous response was incomplete.
    nextToken :: Prelude.Maybe Prelude.Text,
    -- | The response's http status code.
    httpStatus :: Prelude.Int,
    -- | Contains a list of all media analysis jobs.
    mediaAnalysisJobs :: [MediaAnalysisJobDescription]
  }
  deriving (Prelude.Eq, Prelude.Read, Prelude.Show, Prelude.Generic)

-- |
-- Create a value of 'ListMediaAnalysisJobsResponse' with all optional fields omitted.
--
-- Use <https://hackage.haskell.org/package/generic-lens generic-lens> or <https://hackage.haskell.org/package/optics optics> to modify other optional fields.
--
-- The following record fields are available, with the corresponding lenses provided
-- for backwards compatibility:
--
-- 'nextToken', 'listMediaAnalysisJobsResponse_nextToken' - Pagination token, if the previous response was incomplete.
--
-- 'httpStatus', 'listMediaAnalysisJobsResponse_httpStatus' - The response's http status code.
--
-- 'mediaAnalysisJobs', 'listMediaAnalysisJobsResponse_mediaAnalysisJobs' - Contains a list of all media analysis jobs.
newListMediaAnalysisJobsResponse ::
  -- | 'httpStatus'
  Prelude.Int ->
  ListMediaAnalysisJobsResponse
newListMediaAnalysisJobsResponse pHttpStatus_ =
  ListMediaAnalysisJobsResponse'
    { nextToken =
        Prelude.Nothing,
      httpStatus = pHttpStatus_,
      mediaAnalysisJobs = Prelude.mempty
    }

-- | Pagination token, if the previous response was incomplete.
listMediaAnalysisJobsResponse_nextToken :: Lens.Lens' ListMediaAnalysisJobsResponse (Prelude.Maybe Prelude.Text)
listMediaAnalysisJobsResponse_nextToken = Lens.lens (\ListMediaAnalysisJobsResponse' {nextToken} -> nextToken) (\s@ListMediaAnalysisJobsResponse' {} a -> s {nextToken = a} :: ListMediaAnalysisJobsResponse)

-- | The response's http status code.
listMediaAnalysisJobsResponse_httpStatus :: Lens.Lens' ListMediaAnalysisJobsResponse Prelude.Int
listMediaAnalysisJobsResponse_httpStatus = Lens.lens (\ListMediaAnalysisJobsResponse' {httpStatus} -> httpStatus) (\s@ListMediaAnalysisJobsResponse' {} a -> s {httpStatus = a} :: ListMediaAnalysisJobsResponse)

-- | Contains a list of all media analysis jobs.
listMediaAnalysisJobsResponse_mediaAnalysisJobs :: Lens.Lens' ListMediaAnalysisJobsResponse [MediaAnalysisJobDescription]
listMediaAnalysisJobsResponse_mediaAnalysisJobs = Lens.lens (\ListMediaAnalysisJobsResponse' {mediaAnalysisJobs} -> mediaAnalysisJobs) (\s@ListMediaAnalysisJobsResponse' {} a -> s {mediaAnalysisJobs = a} :: ListMediaAnalysisJobsResponse) Prelude.. Lens.coerced

instance Prelude.NFData ListMediaAnalysisJobsResponse where
  rnf ListMediaAnalysisJobsResponse' {..} =
    Prelude.rnf nextToken
      `Prelude.seq` Prelude.rnf httpStatus
      `Prelude.seq` Prelude.rnf mediaAnalysisJobs
