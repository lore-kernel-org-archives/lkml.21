Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043372;
	b=5cgl9XnEX6v42LTDjAZtHDU4qGFznXG21gIPWckQqtYRUlaLTdL1Twy+ApbR/vnPibuM
	 YBS+MZL/DPKQJ94r+ONPkUGeyqBtgDt66OXMG2027t5sO9a8uhlnNKhmSZxJBvNmg7vLb
	 bsoAg5NmXKCDl73cLym/RG0aH46VNff+mqrYuQ1OvSioYQzy/qb8y1GACGbjudSev+8bY
	 jE5ydBBtWZqcUJ8H3vaSJWyny/qqvPlaoO12pfhA2VXbMcc2MoUHeGAn3K7rvTied5x3j
	 P378F7+6RfzlvxlWX0U74Udrynktej+hyu9X3zE1RW44AjpKAB29yy+VmYWrbWphctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
	b=fB3AG7RAY3alk3m1wrhSQZMRSxQlhMvlF28+VsWI9lyRTp5WLgs29AhvwhdMZ+XljTBa
	 ZY7EsmJIAVFLqVhUbKDt9fUHf2ktmpeJOlgoOLAwKSRTdKCJUvsYo1iQ+0e0UoGFofURg
	 HiBL73gkecOtWi6H260rIcMdyE00qKpZu6uvRn/3AaDgRYzTV/vl5SqjQzq9SQriGr36T
	 hAKngRR7r4J+WXxJKwb70qWQRgRStZZe9a2GY5rlvEY7PF6UgqWwKMw2K7XmNaxlsLzLe
	 5KVlwwnSs5mNH57h8OPmcmTKx+fZMt5CFx5b72Q3Zi4hNabbEdIIeRMhHdP8sk9P+Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="T6ed/U+3";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC182606A69D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC182606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T6ed/U+3
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so71669765e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043370; x=1796648170; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
        b=T6ed/U+3vKGYFMLNnv67q+85oF2YQSXt9cs/8ePcsBAPH2/knZrbJl6yYyPIbPccMB
         OT30DVbD1GUowHgmGvNRI90+Hr1hkTK+siR3ZPF5S9d5PYkT4iRJc4P8JXggChJdQHYf
         VoeTjAO+vRqTdkXJaPL1xKQT/Q93V6WtF7TGn6LvjLisMaw/NjpJGRjMsz1eNntWe0w4
         /HbnnN6MmRewtGwsiI4gepCWtsBwtBHYO8P9GCARRYd9NYPa5daDVeQsgYC/73Stq3iZ
         zlLJDEpdomgADtG45KPV+WxkDGtODmXKN3XNzbYX519yfEKGMUzD2P3JoFooTcHxvzps
         /JLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043370; x=1796648170;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
        b=QtH1q6uLm9I3s6ornsc37qzE8p82w51m7XBjSzT9Zxa2NjpVq38wC9ay+SKEqvyT2T
         jVlfeZ8MyZaleBbFblNLt/ftD9My6/k/9DoL7Ab5KF4fmhavy42l7iKS6LMYE45WNvDQ
         sTwhDmdEmVv/5+s77oAxKza6+PrBsxrsNcwCDt1iKSCZ3uFI48+Aai9MUu8XZ86D8ATc
         aepcroxs9xhY52+kttInwFrjuTmDPUeYClb9LQllMLi+wEucoc0oXND9485iBup4bzlk
         A9lh8HL0WOb0HSWOWiuXR6V/vYhY68q5yTEZY3CKrpwmOSRITJiicssMk2d/iAW0d9j1
         L6Ig==
X-Forwarded-Encrypted: i=1; AL+hErEifBq+NYfjOt0Kb4d4mCeaMcbSTVFSzDFrbobtviQGknSTJSXQX/Y58nziK7sMWM0PH7tCl5KgGJPD0iw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Uxs/+sRlf9M+GOqkml+5NMYfhG+ay+4xzE9Z+/JN6OTOUD0CK
	me+C5fyp62tm+IkbviCcO+N78cgj53TnkUYlVOdL0Uv1ZrxmzIDc0gkxmfrNOrmmyDo=
X-Gm-Gg: AZFdTZfgpBrOjxZwXbzc98wOOuOuxJiIQoBmzsMvDQa3dABIgaxpJICqxihO6k1Goh0
	4zylSqdP8D3ZfHAnbsJcXsWkW5ziXJA4m9WB/kzMbzOD1Xg33fh9QITY2WZa5ok/VZgo4Te3uHe
	efmTij7HSpEAK8tUOlSYcYIp+tbdOChCBaEX8ocDLWClC9PJnSbipTTnwD12X1AiV/mfLyWR/DZ
	6XF7pTaBg0sV6Izj+p7y1jShWWsdnYXZzptFjnHr5Tr/34+vnffFezRQxEXANuG0qcLRawV/Odn
	W36dp8CrDOzSquHzHvABrvZK97oUWt7xsoqes1lC7mGsH8HetC5LjV69dzri0fu5QL8kbQDrf6h
	wGuK1xSIcWmqKOqP/tdFlstGcioWxDgxZQnDfg0pJAea1rTU7ScQZStavRfR8W/5wH6dpq2xO77
	CBNsExvW7MLllEHmz9ik0cQYkmyhStL9CiX7VkEg/lps9rBm/O8U62yB66bXJYCgf8hZtcJTUDK
	eORGjEn5xuzGbBMO5EG6ik29r3HZyEl/roa52sU+4Uv4iTfQCTGHhjBdJGD7D4hPVKThdk7BM0b
	spOn2zW4j/l+KD6ogb6ULmZpYLgaF9P+
X-Received: by 2002:a05:600c:a085:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bb8881092bmr680869835e9.13.1796043370094;
        Mon, 30 Nov 2026 04:56:10 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:09 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:21 +0000
Subject: [PATCH v5 09/19] perf cs-etm: Increase default timestamp
 generation period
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-9-f1bcc4d18c9b@linaro.org>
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

The original purpose of timestamps in per-CPU mode was to roughly emit
samples in the order they occurred across multiple CPUs, rather than
emit all the trace from CPU 1 followed by all from CPU 2 etc.
Previously there was no way to change the interval from the minimum of 1
cycle, but custom intervals are now supported by the driver.

Drastically reduce the number of timestamps emitted by increasing the
interval, which is more than enough to interleave sample generation.
This reduces the size of the trace generated.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 47b4e386cc53..5e7d09b7170c 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -70,6 +70,9 @@ static const char * const metadata_ete_ro[] = {
 
 enum cs_etm_version { CS_NOT_PRESENT, CS_ETMV3, CS_ETMV4, CS_ETE };
 
+/* Default timestamp period of 256 cycles (2 ^ (9 - 1) = 256). */
+#define DEFAULT_TS	9
+
 static bool cs_etm_is_ete(struct perf_pmu *cs_etm_pmu, struct perf_cpu cpu);
 static int cs_etm_get_ro(struct perf_pmu *pmu, struct perf_cpu cpu, const char *path, __u64 *val);
 static bool cs_etm_pmu_path_exists(struct perf_pmu *pmu, struct perf_cpu cpu, const char *path);
@@ -458,7 +461,7 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 		 * Timestamps are required to interleave samples from different
 		 * CPUs.
 		 */
-		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", DEFAULT_TS);
 		/* Context IDs are required to associate trace to a process */
 		evsel__set_config_if_unset(cs_etm_evsel, "contextid", 1);
 	} else {
@@ -481,7 +484,7 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	 * timestamp tracing.
 	 */
 	if (opts->sample_time_set)
-		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", DEFAULT_TS);
 
 	/* Add dummy event to keep tracking */
 	err = parse_event(evlist, "dummy:u");

-- 
2.43.0

