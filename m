Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252761;
	b=qdN1OQvOucukaF9eEeOv0M883akHCOUUZU7mcqfRr0UDNEROSCw/ebUiRe2bMW70G9VT
	 IovpPFYaSr69gzisRPDeq9TNgdjeNtmxowioIyNyoVY7t0VeLeffTfdZBFMzPd1yBvVTf
	 erNvAQDh32Q4L9w23hHrbbiscogKF9ZldFWcJelpLK3bHbIRNG5GPeJ9tv4bBxXDOMSwF
	 YcT1nGQz2xBrwIO7cDr+I+9OEk3Kd/xc+yB+PTuob6Gzx/HAwPdeHUiubq8VxqIcFZql6
	 0XKglZGPoZQ0A/ekrhItxbRFxW8tWpMI4S6ZWDOlwh76TTfg9EkNDuyYIRvZ8uznzqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U0YHdyo5xkk8RDtHSD24GxXKm7bIsSvqmW0utzHZeoE=;
	b=2NRhkdRRwSmIlQNYifjkqp+ss4lKbgqfMXH3gLTTB6D7+bQT77D91CohJiSkt2iyN6a6
	 jd/Sj+V7Uyie7aZ6gdaegmRwDENLI+AfT85xM55h1MNA7/9/8AgPoKupKWDtHCeW5N+kB
	 5LtCGEM8BMOgey8jA4TuKlPoF3i5bw9wCCDsX6NUsCOG+FWF8YDLNCxvT9TIZ/5Qh7mAa
	 NXKFNFHzh0b2VSVXyeIMYSulxbckuC7GqD/8OkGXF3SEj18+1PxmR0uQrfUlhR4XIXSi9
	 9GEZioFHLTlehVcJ/Ns39wccMMRV4hsjo+2Zt1ykZ3SFVPuqwnH2NEAQDz03hoxgvuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnLv6JO2;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A171606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A171606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnLv6JO2
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b8af9b3a7eso1587221a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252760; x=1797857560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U0YHdyo5xkk8RDtHSD24GxXKm7bIsSvqmW0utzHZeoE=;
        b=rnLv6JO2XaXEIPVDZtP/3UfukZUWsI3Z6eqfqkgvrX//mSzk4RfcKQMufH3suZF9Ky
         zSvtU6Ss3Lo221rabk0WpcpnI90v0Q21eKjWz6VbahLFjh6vTwBD1SRL84WPsVRZAKWH
         k0c9OpZYlcxXylaCMWw1V7pnN44sUWXaKRp4STDyeRrUvWXy6IVqj8a1zhmskHo4t7co
         9RLuCBLBwDa3DBj/dvcBtfp+lsV6A5M1+6t5IfA57WcxpY3uN5wS92FwJJWDgwiSSmUl
         juVgI4hNa3oT7P8d4S2GsS9+B7Byt+wdr5wVfsfDw51AzDrC6fiSGWVKuE9ZOWgueU9d
         17ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252760; x=1797857560;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U0YHdyo5xkk8RDtHSD24GxXKm7bIsSvqmW0utzHZeoE=;
        b=e1qRYqEVIcC2Umhrn3Mlbay4EsbwK2EVVO/Y6W0Qu4Dw29WhAmxrKaMrE8z4MCkxFI
         wXaAWcOPcKiuR5Bd0ToBOo8we0pSF1p1g9ry7hNGr5Jtu0OJUJ77ei6z5DrauR++Brw8
         +ujGBcCexWKoq6AQ7PMYLX0fi4rNTRtkh56pQIAKYFQBj7GK4KAn0sJih7YAosWJOyJA
         eNEiVLdNi4wNcDmgYDgBd3yXrZuhNzozQvdQUPqZOsRrFB5xcxgmrTvH52L9+j6/YrDS
         N8klatN3IPOXlZgCHvWwEcJSWlxUG+quRJ7rYabhx+ylpZWX5V1VmtH2kkg1WZOf1y7c
         iqng==
X-Forwarded-Encrypted: i=1; AL+hErE4HWZlf+1Wo70IxOFNMEcjNHKEgnPiLCmOzOyD+VQZ6mz4zLS9qtMoBYceb490OFtF3TFT2vui8I9qCKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFllQdpMHKjqFKP5GyuQncw+Aezk9gzOn9SaNIEgaRM3x/Xcqlq
	FTRSRdEdBiwSiNmxYtuRsLbx/ulgdOrko1VSYKmn+zPFeBuRW7/LNgxrMxl0VRtLMDE=
X-Gm-Gg: AZFdTZc5Zf1iXyEBwzy4RuPNvb8a6LYcJHgTb8GttSVSUaOytpp0Ssb6a7OadSBISiS
	GaXKtZE+eqjNorzoaut5aJX82WnYpyC4KcdWe6T+zNTO5iHDDY33QIgd0ykmSl404AJ3spkD3gc
	AJNSZpJqYzknWpA4o9dZinimywqw9DLhtDev3awY9ifrQUkp+hER5pHoJLsZuUEllPCWPq/4noq
	vbqdDfJoxlIUg8+zwUmehDUhq6PfDeyCqMlH9OTgzJejnQgVd7OtkXOi0+7nr1+6/1Ja+nqDM+c
	41yfGZrSafXaIAsrdITsOc5703YEs4ADlJy2qI8xS31vQLLCunNQidrz4Gg3dWVhgK2QmVB1BWC
	gC24U+/5o2IlqOULS0O2E4EI/+g2HmMOlPuwDcm12K7yfgaOus/dvjIQnMMpDWzZZRnfGIPIm5O
	zZ4d8hkuoATon8lfFXzxegTb0IkKvTLLYKFUldX2NaYtC9ytgQbaSQcmajaj9JwpvKU7UyaXryo
	8T1ErG44+kSH/ckCsArzMY36R2cLVOapJfL6ft9sdaNYlGpaYu0e18TFXjrJCriOfrrm/f+eO4x
	upZhIXFl1rWltPBT7WkdonmkOCioj05L1idGcbmkC2S6KiCy6ne2eNh4qw==
X-Received: by 2002:a17:90b:388b:b0:3ac:7c52:fae5 with SMTP id 98e67ed59e1d1-3b8ea0267b3mr4710269a91.50.1797252759651;
        Mon, 14 Dec 2026 04:52:39 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm16810635a91.13.2026.12.14.04.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:52:39 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Hari Bathini <hbathini@linux.vnet.ibm.com>,
	Tejun Heo <tj@kernel.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Qing Wang <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Fix missing namespace and cgroup sideband records
Date: Mon, 14 Dec 2026 20:52:23 +0800
Message-Id: <20261214125223.3150-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a per-CPU event opened with pid = -1 and cpu >= 0 requests only
namespace or cgroup records but never added to the per-CPU sideband
list. It therefore misses those records.

Fix it by adding attr.namespaces and attr.cgroup to is_sb_event().

Fixes: e422267322cd ("perf: Add PERF_RECORD_NAMESPACES to include namespaces related info")
Fixes: 96aaab686505 ("perf/core: Add PERF_RECORD_CGROUP event")
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
 kernel/events/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..47b6f16e1260 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5366,7 +5366,8 @@ static bool is_sb_event(struct perf_event *event)
 	    attr->comm || attr->comm_exec ||
 	    attr->task || attr->ksymbol ||
 	    attr->context_switch || attr->text_poke ||
-	    attr->bpf_event || attr->defer_output)
+	    attr->bpf_event || attr->defer_output ||
+	    attr->namespaces || attr->cgroup)
 		return true;
 
 	return false;
-- 
2.34.1

