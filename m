Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716366;
	b=scWyarokuQ6vUEAKGUlNaEI0HuZgyqYRCZUmPeKUPNrYOmtWdHH9uOHVWpU6NCUq4rcj
	 J5zqnauWzbIYYGlNNiIIVU68FHtZdiIDUHHZdzVAH5C8D35S8CgEQ8sjH7nbrzUmJr4G/
	 oJMI9Cqk4KLG3eMyTpKg3b+OGXZWJT+/5xvcjkrCpMXaz6cxKAbpqLvsmhwlWfFlJrlH9
	 e76lmbdDlIio/3ICYu3NLGBG2PF6Ogqywu2mzugp8RYMOQ4k8rZVSLmOBMiPpUfP2RO0R
	 +laBzkFiWSQFUmc0rbX01WefleIW2htolmYLVlxJqjIo+uSc7vW36Pd8QZsWrWeh0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uFqAlXK5HcaA6yeq04JnNBs6dwi4fPgkL54CsVhYBEg=;
	b=YHcN9magAaYezDVAg2fryrE1IxbQGvzHLudCfwNgc3viyKIbKC+jsiB2djqUUSBntlzS
	 Q6J9Fd23gbNEgi/MW+dXZd+sLLJBu5g8jd/4d2Wh3nCWbylzJpmuoBa26n9TYSKhAm24K
	 OcA80pscZvOgbZMEs20ckcscA9NwOEC0dmhYOK2L0S5HTUB6ss9WSOf89OrxHLbm7pkIC
	 k8fP7epgTn/IIUttc0CxqspjUdur4cQ0yD9koxMBDLiFO2f4Hg9l+LBBUuXvVZ++N9Vln
	 4rVdogcFIOLcDzk9c8KV4951T/u4qgOYlgZAukeFww+es2tUC3V+SFhC0YJQN5N3O3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnA3Pyk0;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78790606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78790606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnA3Pyk0
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so1302555e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716364; x=1798321164; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uFqAlXK5HcaA6yeq04JnNBs6dwi4fPgkL54CsVhYBEg=;
        b=pnA3Pyk0oJvXruJJsOHJDUfxKs3RCA6gavlepWw6p7UPkdxXxaKeW2JTPoYwUaG1vh
         TgY2dwnpK/J+5t8aRSFUAb3B0G4DHaRqpEb784ofYvDISqVLiEgUIKwfN5PpPqhZsmwb
         yCnHe0XP2NJ0xPfZ6DE/mTVow4UofGcrkUc3E54dBZS5s836fTJ6mO+Z5Gf4zGpZlWTQ
         Is4Uz2FiX5kaZADAYKuTbdk0Y1eB99pRE4zGG5aWfUrKM+2A0LZK7sUtBskw+zA2kvon
         9L2bWETg1V50M+8bxXXm0c3Y54EmNMAZFTRlVT2zELZjXrRCElN8/gUbh13Jrcu+zjBH
         Ld2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716364; x=1798321164;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uFqAlXK5HcaA6yeq04JnNBs6dwi4fPgkL54CsVhYBEg=;
        b=BSIzJXAoqfwjLf+vo9IMEC+zb58N/Q89TEDQ4KOf1kaSGuZHEOG2e+VV8+5iqyOhiC
         JhV/b3Az8EO3pB1In4QNrA4ufIvMhtl8cQ8CzFpAJk5zd3LM9HpNFNocNEoQ3hvDEuTd
         IdeLeloV7zG6oelAVrdDEt2wTab9RQhvYAZMG9ahRK9D6xO84AhcxL2E1UoblUDSdVyF
         Fx2cB8pfeuEl35zVUVRtV7HSTLeOGBqM6SXMu4dxC841QxEZIN8J46Js8HbCD3BLrg2V
         HK5VZwGKvKS3Tf9fHjvXQ3zTp53ogoHBhGRKHpWUeNI7/Rvt8a+tBiQFUDWBNc5gbXVD
         9B7g==
X-Forwarded-Encrypted: i=1; AL+hErHLMpaDTn/TrKMe+wTcLKI68q/pky8VauSQPWEQpWd60RZ6vx5PpWfl6Bujb6I7UAJd0ZLi7cjV3gSlKg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9GDsj1bRjVZr2EFQ824HOHalwnvvkvAWE/P5v5HRJ0yyc8XE8
	1LO2sN3b/eVZsJo0cdeBwJ3yZAiLpCdApHzDTpJjf20LG8tbyrFr4DbOpIudhNV7
X-Gm-Gg: AZFdTZfnnR/HML1U3WaRuZzWE79eMBBWE5Z7Y4mLD1uAOOEZ5Tg8q9XwE1694wpPfRR
	+X6OUgGhNb7falgfdujwKBpywoD+tGp2RjYG4hQa57OYhJ/wAVMqEBC5YVsiQF+R/yTRnEXHrDO
	IQgXznJi13+ooebobKXlY8L9grRsEW9X21DdHhBIQLDAXZa9oejGGzK1F2CLHvbmpWEXMenUjBr
	zhoI9Jm8NJu5Wn8K/5+FoDwnhDbyhBja8MuW5XwaBtmBenLYFRjph6KX0EVOIPRI5qO6YWOzSpO
	t1SuThWiwfhp9+LiDnR0BGV6EhxBFdLtIFFKCiTOYiPzUJZcZR3S7LvRSyinFaHiUrPt3f0lZnb
	YwQgNGoZa0DH3yaZdW+FDJ9yMz/Pf3FLn0V3oTz4xSuUZY4u6q9w2hS2ew90nY/LJNAejEd00E9
	Rzrl6Mjnwv86KsKdOJFfxusjihL1Jf4Ud8I6ijElHGjIZ4jt3vighm/qXFANJWeSEGk9IQsf30G
	RWBAomctSqlXy2iUNTcIruCXld47ydA1uNeCKNHwvRt5m8PlUQb6KsxTENJLUMXygcdEyPdkZZ7
	lZtDbeOOUCUz6K3vwlkx/UQ2HoDY2FK0CO2rw3TKCsWJerrqt6JRMgTwX3hR00mFyCbzcFMS5AI
	FFGzYIYhviWYSsA8CH253GQzsl1wTGJSEct6G5binjNzQCOfrkQpHjPISjsOpXFqmBm3XXupO
X-Received: by 2002:a05:600d:82c4:b0:4bd:a234:fc32 with SMTP id 5b1f17b1804b1-4bdb253d3cemr46885115e9.6.1797716363789;
        Sat, 19 Dec 2026 13:39:23 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:22 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:12 +0100
Subject: [PATCH v2 1/7] drm/etnaviv: Don't set up a GPU on resume that is
 not initialized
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
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-1-3cbae1b35172@igalia.com>
References: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
In-Reply-To: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Christian Gmeiner <cgmeiner@igalia.com>

etnaviv_gpu_init(..) can fail, for example for a VG core with FE2.0,
which is ignored on purpose. The device stays bound and is runtime
suspended and resumed later.

etnaviv_gpu_rpm_suspend(..) sets the state to identified without
looking at the old state. So the next resume programs the clock and
runs etnaviv_gpu_hw_init(..) on a GPU that is not initialized. An
unbound GPU keeps the identified state as well, so the next bind sets
it up before it is reset.

Go back to the unknown state when etnaviv_gpu_init(..) fails and in
etnaviv_gpu_unbind(..), and keep it in etnaviv_gpu_rpm_suspend(..).

Seen on an i.MX6Q with its ignored GC355, and with its GC320 on every
bind after the first.

Fixes: 647d817d8071 ("drm/etnaviv: better track GPU state")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 2744a2b6e74e..3a1a81fcf6d2 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -951,6 +951,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 	return 0;
 
 fail:
+	/* the init failed, treat the GPU as in an unknown state */
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
 	pm_runtime_mark_last_busy(gpu->dev);
 pm_put:
 	pm_runtime_put_autosuspend(gpu->dev);
@@ -1866,6 +1868,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
+	/* an unbound GPU is in an unknown state */
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
 
@@ -2011,7 +2016,8 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 
 	etnaviv_gpu_hw_suspend(gpu);
 
-	gpu->state = ETNA_GPU_STATE_IDENTIFIED;
+	if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
+		gpu->state = ETNA_GPU_STATE_IDENTIFIED;
 
 	return etnaviv_gpu_clk_disable(gpu);
 }

-- 
2.56.1

