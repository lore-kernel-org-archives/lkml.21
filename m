Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260535;
	b=h7V4OEhB06uE1FKjMpuDNQMH0nXxBJq4msOuRP5ZFVcF67wCwUdQSx/TkDqZoN3AOYw+
	 8wyaHeTJSsmedpse54Np3ztHD0Gu6Zo3INttDYRqtWzxr5QpsZqdfsyy0yG8MH4U7FbYY
	 UJyveJYBVXFRNGIheeBgWqpNvs42aNVCKQJT1dhVWaPnzzQciy/WZ6MEh+9xDY5QQ5w4a
	 DgpyUak4N0Rx1FJIpkuuynAVFwH1bd+qdIWD6PdzyTXnTKQtrtUlU+iA5BtJSUhvk+DeB
	 BEK2dlkID8r7DfhG3K30OprIlmrYE3kSO6wFYJF3/Q/66HZ3LRw+OotBXDmqqpjEzNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yMgmVJoRwGI79F6K3p0rjhHuzlIjK2GxA8Su4braNYY=;
	b=mvFptWOkhYHt990TZDxACig1c7IaOf/eQexMOcd9tzwdbr0S8FETBvX5A1Mnw6cRaUy3
	 khxbb6/UseJeFZ5/jeOEF6PsteN6UDuksSdBu67mgzcDaFepAIixuX3jVNYJG8g0GPRCw
	 BbvCdfirQq3iYq7hbzRFiUHIUmoZuSmWdBT5CpE8nyKedGsmSVRKb+Ecp9T023U1hTjkQ
	 30Dtqpf0oM0iFto58KZrgR3WErartAxHAE/M+aycWxOolTijMAmOmjbrUY4LPDQmKDt7A
	 +2ZFdt1LUVKUJ2hQ15CBMeh5obc75UTpZczsvdaruytLBi+ONQ8xgnc6wEbVrGvPBdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X+2u3SPz;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D639160A380F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D639160A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X+2u3SPz
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc28257948so33738275e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260533; x=1797865333; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMgmVJoRwGI79F6K3p0rjhHuzlIjK2GxA8Su4braNYY=;
        b=X+2u3SPzTwQ1tiM56f2YtV21IhiUxeTbnz7xsKb0RmYyafXg750q5i9AmGsCb65+nD
         b9Kek7Vth1TAKCLekL7iokRpmbeZmKjlXvNGg8bGKy1E6XglmpTmU4Uc7ixlXVXjlkG4
         yEVaX6mJ5AOjCB13gBXQTKyLZ88i3w02nvs7MN5y6w49emzWlw42uHkkIUmvCH2GdFKo
         /L7biiakWoMpmyHG9ko6B0y74wi9MfVxTEAgDEqPtS2+5iPy0H0yusArbxi+JSgbLrlI
         O6zrYa3bQR1XlkboUM1mEv3okqcR42yoUgIOgpHKoR2YROBrXtSRuqomkaz30961pmqh
         2LCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260533; x=1797865333;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yMgmVJoRwGI79F6K3p0rjhHuzlIjK2GxA8Su4braNYY=;
        b=K5eyN0puVqxRouaC517W0DkyHvFLlLsgn1aE2u8TNr36GI2fTAi6+JqEj6oTNWvG5P
         +UW+q7QxCQYKesEjITTswzWj7+pFDmHgYaCDtNTyL3Yr7FfOrQ6WjxL4YAf6wUTeQ91/
         wSuBKhRY0V5UPL9rWPnFns99rgmxhc5p/z8BrXBePDoOLlk+fbAI3+Xpk1BuAEkJ7qwJ
         G1q/Oyw+sQsCVEvm3yySzOauOj3ToSlcWt6CEJehe2mynQWBR2Cj4VxFdFdJ+aSP8hlw
         RJtRFN6ne/C62Ayczx0cRpNTmKWXymvw2T/Rjy90svrULlvzXVBot5/h+W3eSopYYEjr
         AxNQ==
X-Forwarded-Encrypted: i=1; AL+hErGJaNJ/mvgJU2bqpkklgAqKViMSg47TUlyi1ijO3Gm8j8KFwBFUUiUoj7Kxu2ImKL+DZx5NYvA+ZPFjYyk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DriINBXa04sLCu9xPdZpY75JEPQfnObCF7nPvBTfpCSpvrXEp
	JWVyQSo50qK4+bV92FWVKhGYj07mo9lisHP8x/IjmIPTgXRWy9wwJaoeqElMvH1JxRU=
X-Gm-Gg: AZFdTZcSpmxpjwefYF6MKeqJooLq6uz1qpSmU8lFs8xwqaJqF63r2l6N/Npcboy07me
	RFRXfpCZKRtuPYyqJzzEeCCeLKkA1Z5B+HDpwC28FX46XJMw5evE81xXiP8ttuNjZHd3Zwcs04A
	a25i/6NBkPPNbV4MvssUrrCcFT9iGCYQubxzGHQwQbtSn/HutFI6XH7t5idwckcOsFjHKoD9+yO
	6cca/SBc/yHEDojnP0+j2c6AC7cICTVHB2qwoalVkQOW/s9Je0LzBsMEc7DDzKtURQ9MwVcIGt9
	/SUDaIi64jzrXKSeoTlXbezWToRzlbe8ppYxYUa8paV8/4HNv7HbFW8CSXhor+GKvoIdO/nA2C4
	bgF6kOK4f5yHjW8Ah4O3lmnKfwwtQqYW8y2gMkxeVmLgkq54zKgGpjQ27OvGnjwbIpNh0C6GNBy
	XdXKvfAopuEPozvd5lAMWAtKvRVngHWuDHPXkkdgC2ytO7wgCCteMhD1bxaFTzPn4m1T73rfq/Y
	X5xSx61t8CYO4BDmIefJMnnBy3xlIltfx3SG9FPI8AFKb5XAU4SimWDODPABCG/RVpE2PIbp+5W
	9ZXdcy0xZ6D1RIK96P9VbaZ50DMnFACR
X-Received: by 2002:a05:600c:3e0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bc34d3da67mr128374925e9.7.1797260533184;
        Mon, 14 Dec 2026 07:02:13 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:12 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:14 +0000
Subject: [PATCH v3 09/36] perf cs-etm: arm-spe: Use arch timestamp in HW
 tracers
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
Message-Id: <20261214-james-coresight-jit-v3-9-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

To allow the JIT dump records to be correlated with the HW timestamp in
trace, set JITDUMP_USE_ARCH_TIMESTAMP.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c    | 8 ++++++++
 tools/perf/arch/arm64/util/arm-spe.c | 6 ++++++
 2 files changed, 14 insertions(+)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 84a5d7392a5f..d061173e581c 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -909,6 +909,14 @@ struct auxtrace_record *cs_etm_record_init(int *err)
 		goto out;
 	}
 
+#if defined(__aarch64__)
+	/* The JVMTI agent only supports arch timestamps on arm64 */
+	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
+		*err = -errno;
+		return NULL;
+	}
+#endif
+
 	ptr = zalloc(sizeof(struct cs_etm_recording));
 	if (!ptr) {
 		*err = -ENOMEM;
diff --git a/tools/perf/arch/arm64/util/arm-spe.c b/tools/perf/arch/arm64/util/arm-spe.c
index 8d6a2bde2892..186e0d3c7f7b 100644
--- a/tools/perf/arch/arm64/util/arm-spe.c
+++ b/tools/perf/arch/arm64/util/arm-spe.c
@@ -11,6 +11,7 @@
 #include <linux/string.h>
 #include <linux/zalloc.h>
 #include <errno.h>
+#include <stdlib.h>
 #include <time.h>
 
 #include "../../../util/cpumap.h"
@@ -521,6 +522,11 @@ struct auxtrace_record *arm_spe_recording_init(int *err,
 		return NULL;
 	}
 
+	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
+		*err = -errno;
+		return NULL;
+	}
+
 	sper = zalloc(sizeof(struct arm_spe_recording));
 	if (!sper) {
 		*err = -ENOMEM;

-- 
2.43.0

