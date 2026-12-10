Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917138;
	b=LgpW0uuuNS6Z3RBKBEGhCVuKKiTaYeRtE6rTIYWKuyr3qHA/LNOY/X4EajbrrC9T1g4C
	 ElaV3eaeKvImhUNjVerJH3JM7FrmQEI1FRBDINqc5fDN9TesrjGRU5qPhZJEOMDbp9V8+
	 gLg/ut25vWlmxbzyHgp8Reo/8eZ8y6/x8QLdfEZH9sJbjg5lq3NQmOJksQ37LEv8ah34M
	 pBwcTPXd22auT/+ikLIVuxeA8TLBNS2torreZEhdTgTENNXEvAQ8FkQfQLaASIeq/eRA5
	 i6GRpW9epHKB7+WKK+V1me2g04SHvpr7HWYHLBASLhRUApjW1vEAePuJA47idYQYVCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WNygfbdDQNwiXyYrY8tY39tQzwaMON1duvrZ6GMq7C0=;
	b=ML0PJOhi3wC3wiUsYJRycNcxMK2gJmEanDaOHyfBWy9R7F3mGKN2kMnqDgwluxQLY0NR
	 qeMXhQlrKquKCLjeoGZqdVTFGtvLqmPV32DuFlT5GXsFFkZRWDy+PkpAReRJRTr7XR5g9
	 zy9AYxybkPpQjorBg6cGvmAL7i6oiiVwoCDZWLD33ZjSR6PjLdUaGr5NqZ3f41WxpRJAK
	 Nmvxt5NaHChI3rlMpxx85QL8oGjFXVhMEiPEndhcv5vvSX8JbX/fb3gHTQpMmCobdI6Qo
	 YnUAdMc86ohLT4LiU9u0vFN4kdol8bHJ7FKSZim0tB2/zy0TbyXmhSjdCWXMc+Fgejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YcZbhhv4;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA2760A2626
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA2760A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YcZbhhv4
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1153760f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796917137; x=1797521937; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNygfbdDQNwiXyYrY8tY39tQzwaMON1duvrZ6GMq7C0=;
        b=YcZbhhv46iPWVhEACAc341kgTyv+d0nPM02odcIBCZvgUVRwYaFGKVF9/D+apC1r+2
         vdWthIDHeG6k4Wa1BvMDvgKTjXNfeAPQ3k+1IdWb0cGVZ5TYIRuKOSkL7BNvX40dx8xL
         pq2K661KMb5Nkei+BuGcZ+vmMKYyNCsEip1rIC1WNhm4UVDvgOOKjarWqaNHlSUiyV/2
         eefQR+6lBOSe3znisCZ+NWc+A0YxUN2a5PqSWk7L93pIhl5hsLptHjOnenxXabEOlMTO
         29JnOZ5bdorpopO0y8c+8Z066JlNCnXRvJwYlxISfc+9Ciwqt6yx5v1pNn2bCIC3L2Lq
         BQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917137; x=1797521937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNygfbdDQNwiXyYrY8tY39tQzwaMON1duvrZ6GMq7C0=;
        b=mwbY6SVuW2pEDF5zSu4CjX3zZqRQ0idDNp6wveIkT8+QadaeGxLp8qJt188lZi11G2
         tYW9NaiOp7UTtSftOASMKFMSkTapu3ADmJu/nrKL4xTdvmES1BqHzhSDGBO4uoyvpwZR
         4+7d2ZvrSmFgKkJn+WnFOFa+jxyoorqqJmlkZJ9UTwjuciaHpBB6EfZ/TGpcbLUrtua4
         q8aVIk2FLVO0zxl7puLFNfjOaQCprtD2Zflv+jIjDijh0KSPrZO9fWa0xhfe5nDGF6WT
         YsrZbqQllP4xGe+HdH7+d/9l7Jeu/sfOdDCXzenT+1gZxEVE3j8QZV2mfXPK6H1XQWbD
         Or3A==
X-Forwarded-Encrypted: i=1; AL+hErHzp9L61oR51HsBv4UggXbTopz/R/PxtriOa+gnKjloLDVEMGcTkrpKD9BsYtBE0JBJqcVpnwQA7u9hzL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtpXgahfja978ySO5hWXMirVuGciI16EYvFPqlcKvzMxKVonJh
	YEANX0QKVlBx61ilQODiMR8HqLkXEiquQvgLlssehUgY7n54VvJS3n0ZBllS5Is5tkI=
X-Gm-Gg: AZFdTZd6Fk/hp90N4dPC3hi7onLpsTxm4X2Y4AokmnXCXFWh1FqDA9MiVr/qF8OvLFq
	6Iy+2tLYoDE9zMgw7O6qYwIyNwZRDHf5FmnMvqdyKvlUvGbPqJJL7GHJmoBbxbkqkcwEKf4uYaX
	9FgKSdmmarzmV3zRRDitJoCAm5Pmx49uhIA7rqYugsQ6pFaN52PgTESWN8UZCEwUXtPghrP1F4M
	JPctIyLvpq4KgpSfQJMZ9htwFheWIaAiTbMXehtmpeeX40zFCy8FqCUWlDtS6VK3l9IPzMZ/dj/
	4/kOrKa36eT58MVdYBQ7tfohdZ1Jlm1TrrHCA+JjyfSVHsVyzSx7SbMaW1taCwi2d68hKS7yqe7
	mNXOj+22dcT6jTQsKrB5KvM3DTbe4CeWjUg5lRHac21uR9qRrgKBMABHEOcqPTyDpjXNWooj9q6
	Kkbs4pCIxOQui1U5PJkaZ8xPt45QV6SJT5gjZwrrAkN+P5boDohdgnkc7ilqLm71Ki06qXWxTSS
	STEwdVR/0LAjKui6SC2tK0VqKiyG7rW7GniokXwip+UbDAKa6KpmHLbj9wqX7wny3FWp4CB4Jdt
	67jno1nC2hlIS0qbZAA7U/htwUtxfJUr
X-Received: by 2002:a05:6000:186d:b0:492:b5e9:4916 with SMTP id ffacd0b85a97d-4e045f4bd6bmr12096860f8f.24.1796917136755;
        Thu, 10 Dec 2026 07:38:56 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm14372511f8f.5.2026.12.10.07.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:38:56 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 15:38:37 +0000
Subject: [PATCH 08/13] perf vendor events arm64: Add Cortex-A725 events and
 metrics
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
Message-Id: <20261210-james-perf-c1-events-v1-8-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
In-Reply-To: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
To: Leo Yan <leo.yan@arm.com>, John Garry <john.garry@linux.dev>, 
 Mike Leach <mike.leach@arm.com>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

A725 events are the same as N3, so add its MIDR using the N3 json files.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/pmu-events/arch/arm64/mapfile.csv | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/pmu-events/arch/arm64/mapfile.csv b/tools/perf/pmu-events/arch/arm64/mapfile.csv
index c9814839487c..9cbcd200a798 100644
--- a/tools/perf/pmu-events/arch/arm64/mapfile.csv
+++ b/tools/perf/pmu-events/arch/arm64/mapfile.csv
@@ -38,6 +38,7 @@
 0x00000000410fd4f0,v1,arm/neoverse-n2-v2,core
 0x00000000410fd830,v1,arm/neoverse-v3ae,core
 0x00000000410fd840,v1,arm/neoverse-v3,core
+0x00000000410fd870,v1,arm/neoverse-n3,core
 0x00000000410fd8e0,v1,arm/neoverse-n3,core
 0x00000000420f5160,v1,cavium/thunderx2,core
 0x00000000430f0af0,v1,cavium/thunderx2,core

-- 
2.43.0

