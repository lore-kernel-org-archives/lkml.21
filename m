Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260533;
	b=hJjLMty+a/yRT1aBKcsRE+HXsBnIhkS74OZ7vLCUlKyUNoyWZ7q00J3YRnrruLdZPCMa
	 jWT5qz6d/W+yl2Xz9NqsAZdfIwOsjh9ZsiQcSCP5Uy4GK0f1HBlPpuvyyCMtoOpQ05y2/
	 UmZAf9//QUS98+rXku5RE6/nhUxBRL5dUaMDO2L3XlY5ET6UGlR0K+qSyA1RKs1ddTLv2
	 zmlIfp2F2SnoutpOZ2DjAyU9eHxAbNmiDrC2QUpSFrpan6kjwpZcY70D9vnYS017+dNoI
	 olbqLairNFJ5M2xaCW5SA+K7UBFKI4m6V37YLbQdoky5DoFbwN8eV/V9xpt8qr6sYPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
	b=SJJCg34fjY6s5qmGbh2xvzbL1CcRorC6ysBSEFfDyg3wjs/wPAr3vj0phVRfiWSu7iD6
	 1HUtgDTSgoUo7W+0qPUXUhl5UCqxAV/FY3teZO6/zh6cR36uWmhSvRXWbObjFj41JJ1KG
	 oR86so/BPjcziEHT+U1+qg4hdjH8X0ycIlKIqKpX1Zbf4s4k4V1xkJGBAJp8L4iDAmKab
	 +ceZSpX4dfmfJguCJXxqOed6tLV59l921m4h1VGMyu2VKfB6+LIJtSLgmq1xj6N7Wme72
	 uDfW68MjhKsOpx2Y75Su79HLuLNvW/8qtncfVusYUWvrDSbSrGjkUv/SK/nsV6jqRYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F37gAC8v;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F4660A2622
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F4660A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F37gAC8v
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so29814535e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260531; x=1797865331; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
        b=F37gAC8vPE1NCb+Xlnl/olfiMAWBXvtQC30t41wOVVMMn81oxT8dKxdV4vBe+snChx
         d/9NqMAX2VogsEe2YIY26gLTseyObe/v0T1hUtEUr444OpWv3+FdXdh5U/gY1EvSsQ98
         pGO8xswiCVnKYAJeTckkbvYAydvtMHoRxhCKUi8aXbbadvbtFwKiARrT3Sd8ql+88GEz
         RpQ7gX7fgzjbXQq4GNMNjGzJStkZ2bSBCcQIMy5P47Lbab7pxyOjLDApiglJGxHGFjPi
         B2wTcqIFmAqxMu8Vq/vmRL8NAiGODyfssnIe7qObNXRFmE7WZ6eG7lYWvPvuWKUSKCxM
         paSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260531; x=1797865331;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
        b=Fdz9Z1Of00z0JS7ew1Ah75rboNTTVNLb6wroAm30l2MOsQh42BK2+osigpAtxrMv+M
         kWjGFN7g3AVzTVsyKukCukqaTvaaq4eRkymQg8jB4Z30nOLsAdhNGz7zwxtVEFVSFth6
         WBVv2aeNg5s5/of9zVoTRTPMqupolPuEuv2TolQLMAP26lhP1DrEn35t/byd2Wgo4vBJ
         dbNCeQ1AahwbbhHngBkZGx1I0xoD/W6zmlYqNVsPn6eMVpiQSOMMWrN6AG+CUSD27yXR
         uqkNE70FezxsvSZP2RHa69FNroloWi0amWVOi8JqRxH6R4VHKICPZex9ThvPcRCHYIZB
         aJGg==
X-Forwarded-Encrypted: i=1; AL+hErEdb35fvbZotfX9nUtKqBoRkg1VVDtAb0sZhVyHEiwdLKZADZnRv9UN3U+ar6SdH76B0StSFS5+3GNfydE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wFwEI8YTGRddmtlMMpGNzcFdCX/YR1jBL8AbnImxCr5j+7qkk
	bg+indk5pVFkMUbeuim6L8LWXeZw5g7MM41AYJ8Uo3iZd7YsIPiJsX21zaQyL3iP9t4=
X-Gm-Gg: AZFdTZfDyT8AcoN4QAQC+kK/n4belI2vZ4IYQRG/6YRDoMnMLyiJYtihX5FMrcl0hOS
	j/VEYrKZ9slBU8uuVa4/oL2vXS/Tvnba4zNQ5Dw6OPnBp9kZYugMW/FQ3HwWlaHZzxSFRtqV8Yp
	XbigTXHDT6eKYmnpFfQt0Gr1LrofhL8brPaeEEmcK646+ZhSS0FJ4rNBVklL5+h041CY2RrO5EI
	EHM0dLKykKIEc8/o4SA+5ju8YJTRaugGHt8tGCiUW2TksZhMKgQKxBdK4R7EiO/X3PGnK7+ssWY
	y3PffO8DyDp+fcI04PIgX7qdxRLIvyrLTVxmTjjg2P00Q63SnigoiVJFVn93tqNPU1TgCT7lmvp
	qd2ljzMqDBsJ1lLUg8MUpvjNoBfCaIv4ZKGiaAooL19tW9eEl+yLPZp2PGKbgmH6Yn2uRiijz8t
	vCHCPQoaMltM6lN0st7ohyuqtt2jzmdO8UejkKYVgQxOJ9A6RvF5zMKgTA+P2N2mLtfKB4L2aub
	djpyVH29UVGz4zZcY+v7ktdT2uX/vBmlfD3XTVJPT+kNnJ6X7WO26gtdFr6hYptolE933RGExfk
	Lou0HfSOeyKV4iJpdJYDUEWP9lNx4nF9
X-Received: by 2002:a05:600c:a46:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd834864cdmr49610095e9.29.1797260531110;
        Mon, 14 Dec 2026 07:02:11 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:10 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:12 +0000
Subject: [PATCH v3 07/36] perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on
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
Message-Id: <20261214-james-coresight-jit-v3-7-ded477841da5@linaro.org>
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

