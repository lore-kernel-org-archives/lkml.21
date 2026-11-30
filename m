Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043364;
	b=GOvR/rfFusSG8iMwsFW7ismKPg/tjVQOSYWPWqCz63AlUKbVgfpZpER8IhcPN+T/IjL8
	 FY5z8tchT1Og2VOIzL/dniiGHjtVR/9+h5cAjxC8GabI0jci5k6u0tutDau9eU/fVT42m
	 yNKuIvLFQrIMsOyUyZUjnccywSlSMCIzXQbmzSWCNsqg4IZYOwWSKyDmW73nb8F1F824U
	 0X6zmqn3M2PZZyoeq5mGhmf6Xlr+NuTN+wqv5VwSMqwPrGN5y6UvUGiGfGkHtevxGnKOH
	 ehltJ3OZFNBlAY6YMcQtwfHBJMdfZHegn3nu/inMxyVgt4YWlU3UueGJndcPUsbhW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
	b=vTgXL84w0lZEB+01Gxcl2NrnCzOMf+NjZrl8edGXbNiMd+LuM6K8OU6NGeXu2W4VR3R5
	 2/G4QvU/uFJzo+P2zijaqB5POHwFeLFegaHSNs9haavAUL2n4T2Sni9A50kOZulfqw5fa
	 iPEdEH0LAXiECpCCXFBUcxNGNYVn10GF7CCH3mS9YWVd8rIGnGtESHrRCSGHGdc3m/yf8
	 K55cLe8klvLUaT05sHPsK5DDuLpZ+xGf/o0/7XtX1+iE6Jp4+e5oBP+w31ZHK7hubrbOI
	 lpbX8sc0YEzkxh73tGGHMN0C/cuw5U4bE3412vCrEMJpdA9S6Ok3putiMuTsFEva87w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qX7Foc2X;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E655F606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E655F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qX7Foc2X
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso55125175e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043362; x=1796648162; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
        b=qX7Foc2XzLca7uIF+/ccMrLIDLoX/sJstNilx2bxhD2sj8Jb8VncHrIFhhc59W1qv1
         TUfu/CAiDskShrBBIhQ5uPdENLNl+O0C0RpB1HAetcu81k3dw+Ao8dLSbbYRaX70kxoE
         hiSSE7uo5WDK1TZ2rXEfUOw5VdIhpo+CuVyMgHsQ3mJA+V3UzYSLaAvVA3x1j268WYAO
         x0OLnAn9EuE0rh3YxNgTK49rrif6HOFyZBy8LR+GHndw9LjoPvZx9HgjpsxNN4bhjv+F
         X18H5avdEF0XTSoSwvsdJIxORA0oI9ny1/p92s6IfLangz4M7iuNeAV8qiLQAkIH0UK1
         JPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043362; x=1796648162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
        b=yP05BEWt8SJrKh9/X0TCoUtPPGrEtkKfhhUIhCiMgWu+J2UGypqJO3tsYeA//bW8An
         fsOjJ3gV8UFpxaC+w6Do+Txtglmq+VyBHxIOg52fi1L6QeVxcQTcz8hUEwnGYlDeBTsW
         38ZX3/j1H0LG4cHlvp4F6/H3dnr3h5XbJfw0VT8vPJqSUIS5s5bl9L1DScBDTy1FAnjF
         kXrl/QgKHmQ7W8JOB0EWx8gnO47Z+x3T7uDlVCzoENZqMbMdZHhIsQJWhEFp7r/dMSk3
         6AGW9ee292dNf8q2cz7US+2D1jXEox1gQwCO7UDWeupjOAwUkK8fKNXqnxAW9Fp9UYJL
         pzMw==
X-Forwarded-Encrypted: i=1; AL+hErFjd8/mH0zwfo2jEUlAyn0B3DYAf3yQa7qR8eLOWl44qzPOnJg59iI6hcBrlvwyjlVqsnS0fFL0UriMhPE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zuO26T1hwX+o6O9KKhQnNcQ77hHkmN3rmHScIVNAfa0g1Yd3/
	i7tbDkBsdyzZcDvjkTQSYpB60mCI0jKtWBz3uRt73XBX8Gopu7Ch/d/rHRnyQKryQe4=
X-Gm-Gg: AZFdTZckkT+j67QI5eHBuU+uZcMbHxShS8gh+Fi+boEAsyPKfn4QYmJoubL65pi2EMV
	KaR0jg1d5DAZFSxOZbdnmPEffMLjdAlnEkgV+Y0R0DCI7mFofiTal71y3MubpeFDB/sFj7xE+zR
	pZIQrfQgOc87MtqwIykM+aV0xAu83tFt3zCUWbqvU4QnA5AV0rRUftHJ4VaQFB1rp/f+1fnQZE0
	NQDLHfXiQW41zgwEOkoSb4wxwnKXpIE5udYJN2p+c1OwipSv8rO1k5djTFqUhAJrL1IVhsxwmAm
	baI+f4x4FS0FZtDJXciehkGIgjgvRngFtd5/Jw9p/kE8OYvcCqQxelhc5GBtA/ID2xdfbeEdaxE
	mcaKqHjm0v1+hxbxiAu5x61sTO2bVXvKLr6aX/sPNQ8O3m9dZ5x5FYrrCWIXJmMtAf9NHru4oDb
	msWV6Ft5JxVTmasImWs7SgBUL2BjI0Q5Ta/XMtvZbyiPaeKnuJrPd/azuer3ShqEsKe/eEiQUZ9
	bGIyBZw0b062z7/TaKcUCUnYM4EvnfcbpDY/mdJtvKY0HDShnJMjSO0tDMthODL0CYHdofucbUt
	l60FJqwHmMogebfmD6QgPDwq3c59ivzLsi6SoWC3LkYx8rhXNLHqKg==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr699158915e9.35.1796043362425;
        Mon, 30 Nov 2026 04:56:02 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:02 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:15 +0000
Subject: [PATCH v5 03/19] perf cs-etm: Turn on context packet timestamps in
 per-thread mode
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-3-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

Practically this costs nothing and preempts future changes that will be
made to support decoding trace in order with Perf MMAP and JIT events.
It also helps keep samples in order when we add support for multiple
per-thread mode threads in the next commit.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index acfdb3f53821..47b4e386cc53 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -453,13 +453,26 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	 */
 	evsel__set_sample_bit(cs_etm_evsel, CPU);
 
-	/*
-	 * Also the case of per-cpu mmaps, need the contextID in order to be notified
-	 * when a context switch happened.
-	 */
 	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus)) {
+		/*
+		 * Timestamps are required to interleave samples from different
+		 * CPUs.
+		 */
 		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		/* Context IDs are required to associate trace to a process */
 		evsel__set_config_if_unset(cs_etm_evsel, "contextid", 1);
+	} else {
+		/*
+		 * Disable periodic timestamps but generate timestamps for trace
+		 * synchronization. Even in per-thread mode with a single
+		 * process we still need to correlate trace to a specific mmap
+		 * around execs, which can be done with only timestamps of trace
+		 * synchronization.
+		 *
+		 * Use MAX to support the kernel widening the field in the
+		 * future.
+		 */
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", UINT64_MAX);
 	}
 
 	/*

-- 
2.43.0

