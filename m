Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773411;
	b=NQ15sAj3SPeV1qkkb3wdzU6lYqqCk7zNqFGCjUvAk8kqpAGoBeVVbvvhJmCia6UMCK8h
	 77A0cVpEQ39Ceh0a9Emc2HMOVBc6PFcFImCVNNnWQiTQMn22PPIqgMM6VdZEGTnN8xIvH
	 rWeaVk5hs86rcm06Wa3xHVB+KLbRjw6Ug+ayRRlMx+pYaVybCKvGKRDlR9GGsqUabvqaJ
	 nwjCEWpj4vuIpa6HSuD8IJOu8Q8tpKFq5F0s6tKKxKLIOSY+Axg+ZL2xHCOJAF8V+2hAL
	 8HtD8vaW1WGWyCvP9zwfariAbYhsz0PbckkBqoO4Uc7y7WZ9vAvCb1M9GBV9TMpYb+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=HBOF7oX4Q7GeSGkrP0BIZgMvrH1KN99T0QCfOrXKBsA=;
	b=n7tZB0SK3CRgyMXs5D1JKTv1CZKnxLCEve1+nsL6KmcSi0W7zJybivNrqGN1Bp0oJ6x5
	 z/1tYp87gjl8kHItPLO0HAcTvM7CoeBVueoXR2zI0MMda+hWwBbw/u22BxChrvadnEKDE
	 rJZG6FjAViSx1ZmSyXP7e+s/4DkB26Y081V+l3tamsQeriy69xfcg25R9comA/tnDG3UU
	 nbfChduyj15Q2/SNgIp7T/xal6e+8qIOLi/UIXUIQCVjgK35xYPA9aWoqQOHG32y0twD5
	 HeF2SOPtnG8D1DyiNcdMTsxOXFIeUv9mtF9JWbksLiEVpO76a87oTaY/ahzANb5yhhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=agEmmGco;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B82606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B82606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=agEmmGco
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8634b4bb1f7so284559a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773409; x=1797378209; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBOF7oX4Q7GeSGkrP0BIZgMvrH1KN99T0QCfOrXKBsA=;
        b=agEmmGcoWZ7S6f/78iVlZmSqP5bU51pLS8VJqOkZJv/TVM3sfGJWSoXzT6kv1PyUul
         dp34zo1qZlpc5sIo9rqBet/k/xbRchS1RLxoPdeabDchmwxU/+Bv33snhwD41iWl9l9i
         hpoi1fHgUOpSL2vkOrFe+QwtIR21rjaVllr4abTj31F9TsW1I+H3MMw8J0lPbPpTqAaH
         wIjXOOSqR51QsTYTIOcYRJCnP8RQ1Kj7IsuT6fAOcI9AIu08Nckgt3pE5PWrpA2tXAiK
         L0WN1Fopp1x9/kIG32LIX/FOFFQVXJQOh5tcmhONpnA15uPWJKQwWDr+MzczY9u1mxHN
         aEAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773409; x=1797378209;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBOF7oX4Q7GeSGkrP0BIZgMvrH1KN99T0QCfOrXKBsA=;
        b=k2RJc58mnU3Uh3GqmM+BVbGhv/x/kvNrcycAElOJ4M7DZTFQ1wiKywyEBeSAYJH2gY
         EuPripgjLLRI4jjEBRQGebSdKUjV+tb9Z4Xa3qXR1CXwkpbVtphbSiZZ9zBQGEeMHe3f
         8r1+VgoPBSrcrKnj4CXKMDdvMijs4JKvm8RrWgT4t56mlQAm4Ak3CnaVlwkHrWTBDY1O
         jFOEYudiNltbWplyoqxVRcXw8E3udmQHQD5JJsDHjdCDNvbfZM120sC34cOg5bb9AS7R
         l7eR4uPy0T4wBjSUFh8YFzGst40c/a3Ctne9Sn9/eDkmDh/KTaISYRBd+Mn91YW/Fi6W
         aPQA==
X-Gm-Message-State: APuU4Z85ikkbjUOE2E6FVUv9ehRdDSuAK/exJeCkx0R2yrjTC9AlrtfA
	gicySxL+QYG3CjnanIL9RZDbI89pE8KVlA1RjdDc1GUbsk0jJxNT8Eha6SWkm8wffJn64XiEloc
	ocaIn0g==
X-Received: from jagi15-n1.prod.google.com ([2002:a05:6639:4f:10b0:624:4b09:1a9b])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a13:b0:573:3dcc:b181
 with SMTP id 5614622812f47-57f93e67a76mr729164b6e.57.1796773409378; Tue, 08
 Dec 2026 15:43:29 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:19 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-1-avagin@google.com>
Subject: [PATCH 0/3] selftests/mm: a few minor fixes in soft-dirty and mremap tests
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series fixes three issues in the mm selftests:

- softdirty_supported() can fail to find the VmFlags of its test page
  if the page is merged with an adjacent VMA.

- map_fixed_noreplace and mremap_test don't build with older glibc
  (MAP_FIXED_NOREPLACE needs 2.28 and MREMAP_DONTUNMAP needs 2.32).

- madv_populate's test_softdirty() fails when THP is enabled and
  transparent_hugepage/use_zero_page is 0.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org
Cc: linux-kselftest@vger.kernel.org

Andrei Vagin (3):
  selftests/mm: prevent VMA merge in softdirty_supported()
  selftests/mm: include <linux/mman.h> in map_fixed_noreplace and
    mremap_test
  selftests/mm: disable THP in madv_populate test_softdirty()

 tools/testing/selftests/mm/madv_populate.c      |  7 +++++++
 .../testing/selftests/mm/map_fixed_noreplace.c  |  1 +
 tools/testing/selftests/mm/mremap_test.c        |  1 +
 tools/testing/selftests/mm/vm_util.c            | 17 +++++++++++++----
 4 files changed, 22 insertions(+), 4 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

