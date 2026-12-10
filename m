Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919964;
	b=gvGsPM6n72fzNR68F5rVE0UlzqSUiQEUkvT5woy+jAxYyJGWxbbwduMa1N+D6RZ1RW+U
	 okxAMGDYOpRUbx5UbbW7/vaTTs2UMkL5osRhNnOoH2WvXPDkU3O3uqwM79Qc6aHRFanno
	 NdZFbbHkTk8SyFL42a6AroM9cyBfXhHCcmXqRv916qkq6/BYRykpwyO6UvqTHFVa01v30
	 BFBhOcTwxsqBVQH53kSTUNtKRz0wYMAp04ry6/7Nfi4UhP+8iBA+wSsYmPJcdYVFLapnr
	 58IvcMHJ4t/phI+H8IDbhS7jVsuszKldSbhTUa7nw/AapXYjYdUFA+X0VT9N1SBkM/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
	b=eDGnCaxWKldxsp2QNEoAjHKUm0+wlUd6j8M7DyCzdVrSTKtNF8Cf3z08dGZsWra3LxZv
	 +MlfSLPXaHiis1irxqHrEJQI95mzERHJq4n0FXGGvlyGZCZeENW0pqxPcdyA1rEp/CIln
	 CSAaU1eQhFlhjr++fhz8VyPpuspYmJ9ulwSkpbWOuaLCYgFh69zD4PRIjdH5GuauiMIOy
	 FWcM+ZT4ho7DJuAcg5G8kT9aukIcKESGr1IjxM1y0evit5QdKqqib+9hTUO28LK9yLBRO
	 oHNFayDSPfkIsUNe1qvFsmSamoBa3NpTT/CqX0y6PosIn4LA/ileWVfjNOAsocYhaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="FvsO/bwQ";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F123606A6BD
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F123606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FvsO/bwQ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so8122305e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919963; x=1797524763; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
        b=FvsO/bwQLMqmAomtD48jsPMCwmh7hYzvvdRWLIEWljdr89ZW+MDMwBlZ5UvDLICpAd
         AcXP54d2t5gdtTyIhVB6PDd5NjP7x2da/8xK/z8DNjyT3iypDPHmsCDfv0ZB8WqqHzLH
         koi0kaQbkyJ9yVzoooFvlAvCdqQvHjMqsXh60CbR4/1RB9drlvt34EnTZy8nYe/oM9zk
         Lmj3SPCF4BBi1SVe+Ffv/PAlZyir1TYUYEU8JfNppmo5p+N5UzH8BotGOhsJsJz3ERUo
         x5qrEr5wU0tOoDMh9tF+Bk/54u9zxgOteqdHkhe+0MT46xJmf1bQfHtNKDfIO4E29EUO
         uJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919963; x=1797524763;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
        b=pCvRC4nyDQL1BLHGgPJIbMq2YYRePaVs/OUbgUZuI2B3ThAorsGEkCUtpQ6+hx/qo4
         sSyKhWXZAY0OUYobNcURzFb4X/Z09kIHgFmAci7wt3m3bd69FauYZySF2W614wWLR9vE
         goUCitLetRmGcTgz1I5aHQDdV41Fl8lMl00lu+LRTzDP6SfkvjQr6QjwrLZXALkr8ENq
         vtaof6QAokbryFLXbKrolfPTiWcxlzVX/dc2mHQ4yAxLrm5G/wlahUUobofkEDBh1X2H
         wL4accTH526cbZKla+U0NDXcvgfaaMnEE/xN0arDJGCyrHKb+DvOhVtjq+YqltwjHEXO
         MaVA==
X-Forwarded-Encrypted: i=1; AL+hErG5TjKpSRdVi7PL8hIAhf3XD8Rpg4Wsj0X4hn+d0+ngjnqVW/x7ucsciZVVGzD2ITq9jSZdyJMaxSd4Kbo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mn8buzhvAbTwDqXj16Yq9cVZ+pjjxPOEYPQs4j71m99LqD5vF
	JtlUzXlvZQY1PFLOY2QKIjN1QSpIcC8VyzGVUbLZu8mP/n2+zARGKB8qCMIKxk1LO1s=
X-Gm-Gg: AZFdTZcO3hNMhJZexB3Kbx2XcXFzF1dIcu14ijkqlGDAzFVn3i9vcuUAG8a09K4J0GR
	fqnhZCjL41JcO5cphNObefkLbNT7WfB7T888poW6pB8Nneb8ZiYLv5sBNjTRuutZoQNt+gX2j9y
	Ze8/V0j2JZbd99gPhCAIS7KpdzUW71VOhiBAxIBO+hYM1Gw7MRMBabszHgXuJY+JHFShyJS8th6
	hx0AdUpG457P4yYMBJMvCzDWdiPmx6HQV6ubo37QM+oaJnp9e+GEjqLFu6fLc/n2FjVSy+SXMhJ
	9gx3jMtKu+2SicjAujNQk71lYAUmXGpnk0Gq4kRZu1XsdsUTE2/CELsA3Dsu+xZlyatUqTdS6k6
	mTrG0PEp24CoToZuEofkehGrB+qGRACsMtQVXjueAla/33QbQjPnBqxtaBaY+xlJrymujifIJwl
	iNmoaMg9JTCiLMCxFNUKO2NGWCY53qL2c7FI66oA2JEP40Db9krw3yBdv+EmlXhRe+q6YRmA/sz
	DXmqI7d4geINQnFcqUymvtmpyyOGrAjXR6xUGFHEXUTlChfmB6Ruu+1HTXbZ09ziuOkMYWICdPt
	9dIBh0PdMKRGW9xGYsIlrhPEcyzJSWrWx6x3tAAMggIGbpXEgaDv8A==
X-Received: by 2002:a05:600c:628b:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc0ed52c97mr122247505e9.32.1796919962987;
        Thu, 10 Dec 2026 08:26:02 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:02 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:27 +0000
Subject: [PATCH v2 07/35] perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on
 arm64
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
Message-Id: <20261210-james-coresight-jit-v2-7-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

CLOCK_MONOTONIC can't be correlated with timestamps in trace, so to
allow the JVMTI agent to be used with SPE and Coresight, use CNTVCT_EL0
when JITDUMP_USE_ARCH_TIMESTAMP is set.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/jvmti/jvmti_agent.c       | 5 +++++
 tools/perf/tests/workloads/jitdump.c | 7 ++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/tools/perf/jvmti/jvmti_agent.c b/tools/perf/jvmti/jvmti_agent.c
index 526dcaf9f079..674eed455586 100644
--- a/tools/perf/jvmti/jvmti_agent.c
+++ b/tools/perf/jvmti/jvmti_agent.c
@@ -96,6 +96,11 @@ get_arch_timestamp(void)
 	asm volatile("rdtsc" : "=a" (low), "=d" (high));
 
 	return low | ((uint64_t)high) << 32;
+#elif defined(__aarch64__)
+	uint64_t val;
+
+	asm volatile("mrs %0, cntvct_el0" : "=r" (val));
+	return val;
 #else
 	return 0;
 #endif
diff --git a/tools/perf/tests/workloads/jitdump.c b/tools/perf/tests/workloads/jitdump.c
index 01cbbbd564e8..8422b66ee600 100644
--- a/tools/perf/tests/workloads/jitdump.c
+++ b/tools/perf/tests/workloads/jitdump.c
@@ -34,6 +34,11 @@ static inline uint64_t get_timestamp(void)
 	asm volatile("rdtsc" : "=a"(low), "=d"(high));
 
 	return low | ((uint64_t)high) << 32;
+#elif defined(__aarch64__)
+	uint64_t val;
+
+	asm volatile("mrs %0, cntvct_el0" : "=r" (val));
+	return val;
 #else
 	struct timespec ts;
 	int ret;
@@ -55,7 +60,7 @@ static FILE *open_jitdump(void)
 		.pid = getpid(),
 		.timestamp = get_timestamp(),
 		.flags =
-#if defined(__x86_64__) || defined(__i386__)
+#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__)
 			JITDUMP_FLAGS_ARCH_TIMESTAMP,
 #else
 			0,

-- 
2.43.0

