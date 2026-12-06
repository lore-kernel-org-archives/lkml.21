Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578807;
	b=JIqgufLumzCjKM2SMySeN63KwHInBwBWY46scR0LMUzTAmL+xxwbp8jruJfOrI2ko6tA
	 zGYQpDxb5bDAphZgbF1K+fxOKqxkUOkOtWBP/IffrPRlNCKsxuXEJ/PMQHW6o8L8nqfkL
	 m6y8KUl4rqPfjZGw2eab0CCopl9FbyNGM6tSkDZHD1o8I0wtcx9QlK/vpX3ojbkKVzD1K
	 rDVeC3vY82L3Yh4g73idRX7jyu7/BIx6jLycsUwgiqqoBJENczkGpK913N0zkoYpvDA5B
	 b18qpKoT4ixI63sFVH8z+O6+yqhbIiIY4eVLxkCqK7Pf//OsJeHRkLu0lpiFFC/RQrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578807;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Zz5tOrpKkF/RVgLxibGBJdJR7bgdwbUAr/QQN+zKKDs=;
	b=o9Qw/tKVyp1U42UB9hALHovfs9NzQf34RDkdp35CR+JvRzQHA0d84h8uUrBnmK3PQmLV
	 DCATDz8srX7ly60lESRE8i5lKwjh+Hn6XUgSHnVe2ZeggzmhOYyFpFiKV1q5VV940+15r
	 ciAFG/MY09dntjEncyHzjbHn+CdLBry6K7q7bk6QNfPyEnSfUuBWaJEaiw+CZMRu9gSPC
	 k2HD3wyhSH6nlZxENzK1BbJcrJzLcMPR/qQhNOancC2DX1la33q6YUpGANC7c2t1UBYIR
	 0ebLjl2JwVvrj7p4d8Avd18F9uhOF/oKYSB9fhbFyo9N3Tjlig+GCgef6SxZFFKxOUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2HO7oVa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287AE606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2HO7oVa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A0D1F0092B;
	Sun,  6 Dec 2026 17:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578806;
	bh=Zz5tOrpKkF/RVgLxibGBJdJR7bgdwbUAr/QQN+zKKDs=;
	h=Date:From:To:Cc:Subject;
	b=d2HO7oVai/WU3CMZoE8mCd+DA4wah+HWygR+aX3/h213fWO57xUPqibJbs2SznRx9
	 SQ3sbZoslwAr7psq+hRP2hka/1ndAJQnFuS9ATyIv6GOIZxGs9M5jIIomhU9nGFKXU
	 tMOKdXvWBUadwMhWGIJ0AVkmH1AtkvY61n4TSRifi6UmS292mmOnCa5CxOZTOx4uMU
	 ZvIb0HrB/o9vaJ+eMre/5CQaXdgu01tkOQCvXAjEoR3w9zYF64kDYeKK2NakRv35uc
	 goJ37hdGul7HnGegywMS49LykY/ughRdkwvLmUkhgNSYqtc1nk2MLoYXEhB5ivd3m8
	 6gda9HS3DldVg==
Date: Sun, 6 Dec 2026 18:40:02 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>
Subject: [GIT PULL] perf events fixes
Message-ID: <axWd8vM8rd5kUYFq@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Linus,

Please pull the latest perf/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-12-06

for you to fetch changes up to 037a68742191108e996c6138051032c0182a10b4:

Perf events fixes:

 - Drop css refcount on perf_cgroup_ensure_storage() failure
   (Wang Qing)

 - Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER
   (Dominik Maier)

 Thanks,

	Ingo

------------------>
Dominik Maier (1):
      perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER

wangqing (1):
      perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure


 kernel/events/core.c | 40 ++++++++++++++++++++++++----------------
 1 file changed, 24 insertions(+), 16 deletions(-)
