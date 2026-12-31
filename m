Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709673;
	b=gm5uYLay+S4cY5sUoPQSPOgOBtz/UVG72T/1pgZyRqfPv1rVSFIhyyKyuAu2ZsnmKOwe
	 k++kRX4lYnNvZJrrR+5Z4xurt+ldXjr+IIiRwxkhI8xPQPrio9wXjgBCm7QjfNThiHd8j
	 E8u6unQ0GSA0dnCYochlEc31ww+rCJ4fmY7talt6Lp9wHhk5vQ9pEcfBgOKdq5Y7xdH1Y
	 OWiauo1/uHDKj6rdPnLq7LcnsaVTR4X6m4g4neYs7sYfOduQDOdNxJ+uJjXeRnHrusWki
	 J1kRq5N8EqzthUD6vaTmg3eJfAM5bKTdpfaBhBPD/w/Vprf28V4FgQoylaq8TgrlFKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=9C740wi7mDYrR6/5HhbE5pxbjDjQkmPR1Rmx5NMaJAc=;
	b=QzwFp6IdnHzQ/R9OX2xdGApaJtAUeIz2wCvl6pay7OkaVgWTyHBbXAhwxmr3aneBEHjN
	 /3AxwfAt1j2AvQcMoMtWm77JGbkMNKHrVuERpVJalcAqFyw65PaNNn97Za/gAmsVgeqRq
	 lkk2GJlk5i0QYrKoUoBsqqSWxybi+PunxViZLmBnKvkCwWOnpI9FhOMmRQpzaZLAPdSIO
	 qufo2IATtXwrZ3NjYZckmywqpRARsmMTQRKeTQO+FxuH2JQTuXw1DIsLf0O5HnmbpALLE
	 iqIMInJygveWqGVpjKkVZV12CcGiOZo+hdCX+4IOQM1dwv9h6iyex/jVv3HWj6r/now==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JSuHg+KY;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7AC606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JSuHg+KY
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so8430245e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798709671; x=1799314471; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9C740wi7mDYrR6/5HhbE5pxbjDjQkmPR1Rmx5NMaJAc=;
        b=JSuHg+KYylHin0PxpHqEn9v2NKpgMpTM8Gybd337nY0cOkoh654CqgO8Zi3D49CNOM
         mbkxwfHM+Gz6G39pXIkBxAx1/PcrR9kU2NI1HZ9wPzCRrTrs8drbQeqJvcLfJpT4ct33
         vx9QCZkXkQXPY0ZUd5nIE+o4Q4f8DOREqjEE3wRktTfG69IPQCUSF2SXDiqEAc7ZYq/q
         DGU4fTeZny7N+SG1yR98tgETgPH8Qd03qf6WsB9PgJQBplt7hp76sQEO4OkIZDSUhInU
         yG24tngm0OsLayiIK+SlX8U2PU676vb8Ua4HtHjjSK0tdH2csCEI87Ea6RIpH+jFU+IY
         RsTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709671; x=1799314471;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9C740wi7mDYrR6/5HhbE5pxbjDjQkmPR1Rmx5NMaJAc=;
        b=qyuh2bmjAzA5MUbidDBonATapW1sp+rdo+sLWJByaiBzcKC810UkDbjVCIiZ8nLKGv
         CxWNdG5AAXPSJM/FGpv73ADHnF7JB2Ngjv4PS5bOgRvvOpSJzO7zme/nkSpvFRx8JlwF
         37FPflBIDOaogQ94/FA4+SYNzxQu09eWj+alyGhn4YUpPXynDcnHHdozpX7pTgfqZyuF
         6O+JOrsyeZQt6IO5VMTJSSostWDX9lUChFVOYXuKpVAy78e31ygipiPXGdrhr/m2DhbH
         KUcznfDfuUqY+BIO/txP5HitqJurbhA++wVXctMUcFqiFRB1Rkfbn2zJ2ubcdqYXFyNy
         M2hw==
X-Forwarded-Encrypted: i=1; AL+hErGSLO9/Q8pHcI9tJQ+o4JOEiw3Qd1pwYnw8XlDSQswVGpX2D+aN+INiZqs+gFdx7RXZQLcvc3FRgv1S6Ec=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5BOryx2CHdm4K6QnZj8fOIM1AI6SVU7aTYl3x5w02Uofd1Eft
	H5t0J6gY/2Hih+juOPr1Insidh79Jpb1oiVPvmHK976xne1SwNp3q7705CerVFUplYo=
X-Gm-Gg: AZFdTZdi+fKCRUIa7x7lPd6bzGetrrxa6KLy4mCUPABMWvKattXC3mcppyhCmXBLqcQ
	B7Hb96Y7ulbVHfA+2y1TEIxWt+4tq3o/nghLsnMZXHuoYArfzkPijotvr7XSBHHV+OnYpeMhI00
	VUaXKs5BwfkmkfQfLtGsMnevem0vQBb6q4SErLKKM/pWyrylZjV+F7J3swRFGgG76e6ZqfC1UKs
	OaqH+tceeBtXRJBllJ84Ccohux6eOCpJhWarFcUlBEA0zl0UDBvj1xaGXpBpMv7QF5qImSP6bMv
	+xQ4yRs/S9gQsUNmGsqGiSE3kTPijxc5Xk/MxsOiEnpRQ+NW6QQYc+qK3ScQqRvHy3fMf+lu3xV
	2o0mKZkn5fHHObQDHGC3AJEX6ajiSkAkU6+JM3SZpFENPNH6G7vW+ola+fcsSLy31SprNyAwCdM
	yG/dnGZLXOFPvJ2IZDCF6Sj+jEWZPOrO9ftOSG1JEN6sZzQP1ow9KuH0C8sS4h6Aw7JdpwBbtks
	CoDPGGsFNrXjKOXtG1o1mM4pD805EZNEFBsANgMikqFAOJLEUiYvcuq/DfLdgcdG3dUfdq/Khji
	qwwu9Pfqu/sPS36f7F3e4zwKTHEexfcbIGqqpLye
X-Received: by 2002:a05:600c:1381:b0:4bf:3b66:7039 with SMTP id 5b1f17b1804b1-4bf3b6671a1mr162723735e9.10.1798709671067;
        Thu, 31 Dec 2026 01:34:31 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm947024845e9.7.2026.12.31.01.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:34:30 -0800 (PST)
Date: Thu, 31 Dec 2026 12:34:27 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] perf/core: Fix NULL dereference in perf_pmu_free()
Message-ID: <azYho99WFobc5-CJ@stanley.mountain>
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

The cpc pointer can be NULL when perf_pmu_register() fails part way
through allocating the per-CPU contexts.  The hrtimer_cancel() is done
before the NULL check.  Move it after the check.

Fixes: 35fbc5a85891 ("perf/core: Cancel hrtimer on perf_pmu_unregister()")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65f4c4..29e4fa9d71c 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -13088,9 +13088,9 @@ static void perf_pmu_free(struct pmu *pmu)
 			struct perf_cpu_pmu_context *cpc;
 
 			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
-			hrtimer_cancel(&cpc->hrtimer);
 			if (!cpc)
 				continue;
+			hrtimer_cancel(&cpc->hrtimer);
 			if (cpc->epc.embedded) {
 				/* refcount managed */
 				put_pmu_ctx(&cpc->epc);
-- 
2.55.0

