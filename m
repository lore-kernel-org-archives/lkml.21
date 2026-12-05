Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486512;
	b=aR7Z+dsefSbD8oI+dg8IYiTuMgppNFXNNMtGFJaakO/TcUjO1Xo97tKWpbqlG6DJF/lz
	 eGEzOn87c/kT0hftpaQZm7zPxmRrixdr2HHoapcXJyoQOkeOVzwxOBF+ZAlQPYi5uh+68
	 CtO+YxbaRMPjosLOXMqMSbzZm3D9mp3d+YHti7fi+bYkD7oc4tP9eZN4eXzfiHsQHm1D1
	 y4jvUUkusIDNMBGbWmsfvFlufixHAh03yXVVgDmbMKVhMBIYUSDM06MyrFIjV4bP3J9lz
	 gyeGxQofbgi/YoCVvjbV1nt156seDGV4qPsDnkZxs7vP3lmMUUJPjUDyNceTP7uRFbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=efGqqkN0292SUUXtQ9m4h/ApWh/Ve2e0UbEPqg2EV6M=;
	b=1nQfuR0YtF19qQfDBXyPEG2aLT3EzVBY1SjVnqT6G5T10OSpLKIgVL/FljWMmpB0z8or
	 NWfsQJxJtuHQVazIy6qpubt5xjeNYV1x5AdgmlGvG8zmuTnY0tJ5awNRfaoLi4usGyRFy
	 I4oS2wZnpWm8bgrB6x8FAQXEPyo6E3yUVtjwf7o8FQ03nl25dS+A0snXXm24XQXuZ7VUd
	 D1gd9LUnbmPlgt7+h7bP0ycjT2BE/d2FrKZ0r1smpw0LUqXW+xJZJaLx2zYOQFiZ82fAx
	 CWSkeTobqEaaKgDx/uLRt2SE4nnWnhQmnqXxbvbZeYVgqu7Wubh/Bi9p+Bpln88nejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0vIh6Zs;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86B9606A336
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E86B9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0vIh6Zs
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b467581b98so15247475e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796486510; x=1797091310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efGqqkN0292SUUXtQ9m4h/ApWh/Ve2e0UbEPqg2EV6M=;
        b=h0vIh6ZstwOEg1uCc3ZGA1yxO/aFBx+sd3zoAFunpPi453v1Wi5ucA2dizpgWckHYV
         72ZXDrH2iPDYWHc9520pdL/WOI0IBzssk4hzghCQmSZF0SygkXZvejjnr2zprNaJaQit
         C4v4zePlModDBM4+uy1e/1VqAIQP3Ozr6Jmmo/JjAgLImrDdjm4ZJDTIN9hoB0xkq0WS
         swGz0zVM8/n7QL6EJgb/YAYITyLkUHdK6am58DEuABA/FaGtqkMj6jtGrEgVVCETOzA/
         ElBckgZW9UU9bxNIiQsGa12yjTXvuqoDsrXYrHiGYNZgqqVfIsHImWhVFTMnF8OO3YcO
         z33Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796486510; x=1797091310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=efGqqkN0292SUUXtQ9m4h/ApWh/Ve2e0UbEPqg2EV6M=;
        b=KNNahSF+EL3wNuH6Vm1qPYLlwyqkP+tt7HrFWAk4aEl3m1BGEwlUGDn0Gy+BmoviDu
         HJh29FQasWkbK9D9r4p22KrKObDt1FFPhasGEUPQu9vKpnlN40jxjACpt7MPkCZ5J6jJ
         PnHGZjAWNs2HwcNCgbBL3T7yf3bV2Y7+J1DBzLurvfea0NCjDAQv7BPVtSeu4eMLFSzZ
         0C49joTDnUevBHboiLTvGDA3XyerB5WQVNag7i4nSJjd1gpgrdUd3dQcwui01TJi2cED
         +RhwVYz8wHPfltrKXiQVlnR0fr/5PyaMElXEAGlPN2fIgfjYva+MMHWaq7K1A7DDJsi6
         2N9g==
X-Forwarded-Encrypted: i=1; AL+hErFDu9xKjnQKhvzM+9YdSWqESDvOvIxhHmqExZCCiobEOlC3KyjWbYj8ygfPeBIBPLBSsiI15dORa3qjBzs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gTIS4VF/ry/ZlHlyunzmFuUMFVkJwgMg0yD00r/8jeoW8gQ7X
	2NPz79L+vvWh4dSsEamJy+2jop1f2ZDjuLRe0A6qCtb+9sUVryTmN28=
X-Gm-Gg: AZFdTZfMRTLECxxFTl9r4rWT1UFbTpGBG6Pm1lqt9pVc2D+kz4Wo/0vYcJGxsiwuHx6
	tQKhb+nc+Pyrl+PGQ+zhuypDk2MJdTHLBeZWa2QHuIk5BqWP81ujZF86gJrkeGDWEvwpFMyKidm
	eyL8R/Y3I2BWheBP9Td039xswwujkj27eW6z0/MIcLrRRR4juGSV7UlAYLE3HMkBLWMizXPsMZY
	dU+7+0elSUNbushq8cBK4AAmyQtYlx6zVUvUzB2Eu4mWRVuBJmUUMG0huB7igww72x5ba1/UXCV
	H+XCHnP8Cjziz7uiRmICz2d1PvRKGgLnYNkV2XXk0HxnF7phm0vBw2Wu7temcG5qZr6J4XhhPJc
	AuIx49YEGkQ5Pd8Jmj+wrdQc53AebtoGdm6R+2SINnTn8HajQ5FAw8BG/u54hQvvbPKZBeOPaR6
	FMCQ4GwbcoKMyazklkFrlOig1IJCvkgnoN7wTwJZtWFr4e4/plZhJidQVPmKmE0xbxNPUuoMZ3v
	bwqRonb+VBvvFMhBxOhk3X08tsumaZJ1CzOZYMM2ueSAi9Qb2PYg++8Xhf7dkHT6X/E8yzQ8OLL
	Ng6zypXhXS8gkAwb/MAFRP3PcrnOl7KS/EuzZPhOH5pATTo=
X-Received: by 2002:a05:600c:628b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bbeb8dc311mr109973995e9.14.1796486510210;
        Sat, 05 Dec 2026 08:01:50 -0800 (PST)
Received: from [192.168.1.67] ([2001:b07:2ec:601d:4b26:1672:75c7:805a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm7811920f8f.1.2026.12.05.08.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:01:49 -0800 (PST)
From: Anna Maniscalco <anna.maniscalco2000@gmail.com>
Date: Sat, 05 Dec 2026 17:01:46 +0100
Subject: [PATCH v4 1/2] drm/msm: Add an helper to trigger recovery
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
Message-Id: <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
References: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
In-Reply-To: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Anna Maniscalco <anna.maniscalco2000@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796486507; l=5305;
 i=anna.maniscalco2000@gmail.com; s=20240815; h=from:subject:message-id;
 bh=7iWEVwLsmvfGuFmfkd/Xlf/Qh85mK4NkqAe6M+7QE7k=;
 b=NWUPBx77uirtzpop7v3iEKz+PV1jiBZFaPcyx6zwDZ3RMKK3/Ky6kNn2l8khZslFDfa78G6lO
 rHzz/K7I0MOBtwuu3WEriZbuqLsykzTxvaFit7v0IaTqfQGu5Qhd2DM
X-Developer-Key: i=anna.maniscalco2000@gmail.com; a=ed25519;
 pk=0zicFb38tVla+iHRo4kWpOMsmtUrpGBEa7LkFF81lyY=

Move the code to reset the timer and queue recovery to an helper to make
a subsequent change cleaner.
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c     |  5 +----
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     |  6 +-----
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 12 +++---------
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c |  2 +-
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c     | 12 +++---------
 drivers/gpu/drm/msm/msm_gpu.h             |  7 +++++++
 6 files changed, 16 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 16c7335c4b1f..8800352455df 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1251,10 +1251,7 @@ static void a5xx_fault_detect_irq(struct msm_gpu *gpu)
 		gpu_read64(gpu, REG_A5XX_CP_IB2_BASE),
 		gpu_read(gpu, REG_A5XX_CP_IB2_BUFSZ));
 
-	/* Turn off the hangcheck timer to keep it from bothering us */
-	timer_delete(&gpu->hangcheck_timer);
-
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 #define RBBM_ERROR_MASK \
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index bba5468db42e..bcbe1b949217 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -28,11 +28,7 @@ static void a6xx_gmu_fault(struct a6xx_gmu *gmu)
 	/* FIXME: add a banner here */
 	gmu->hung = true;
 
-	/* Turn off the hangcheck timer while we are resetting */
-	timer_delete(&gpu->hangcheck_timer);
-
-	/* Queue the GPU handler because we need to treat this as a recovery */
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static irqreturn_t a6xx_gmu_irq(int irq, void *data)
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 773c1727dd31..af4c4d5712d3 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1838,13 +1838,10 @@ static void a6xx_fault_detect_irq(struct msm_gpu *gpu)
 		gpu_read64(gpu, REG_A6XX_CP_IB2_BASE),
 		gpu_read(gpu, REG_A6XX_CP_IB2_REM_SIZE));
 
-	/* Turn off the hangcheck timer to keep it from bothering us */
-	timer_delete(&gpu->hangcheck_timer);
-
 	/* Turn off interrupts to avoid triggering recovery again */
 	gpu_write(gpu, REG_A6XX_RBBM_INT_0_MASK, 0);
 
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static void a7xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
@@ -1861,11 +1858,8 @@ static void a7xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
 	 * to legacy blending.
 	 */
 	if (status & (A7XX_CX_MISC_SW_FUSE_VALUE_RAYTRACING |
-		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC)) {
-		timer_delete(&gpu->hangcheck_timer);
-
-		kthread_queue_work(gpu->worker, &gpu->recover_work);
-	}
+		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC))
+		msm_trigger_recovery(gpu);
 }
 
 static void a6xx_gpu_keepalive_vote(struct msm_gpu *gpu, bool on)
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index 1e599d4ddea1..fb3e77f7bcc6 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -21,7 +21,7 @@ static void a6xx_preempt_timer(struct timer_list *t)
 		return;
 
 	dev_err(dev->dev, "%s: preemption timed out\n", gpu->name);
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static void preempt_prepare_postamble(struct a6xx_gpu *a6xx_gpu)
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index b6250a2bd113..f83de4de8b35 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -1184,10 +1184,7 @@ static void a8xx_fault_detect_irq(struct msm_gpu *gpu)
 	a8xx_aperture_release(gpu, flags);
 	a8xx_aperture_clear(gpu);
 
-	/* Turn off the hangcheck timer to keep it from bothering us */
-	timer_delete(&gpu->hangcheck_timer);
-
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static void a8xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
@@ -1204,11 +1201,8 @@ static void a8xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
 	 * to legacy blending.
 	 */
 	if (status & (A7XX_CX_MISC_SW_FUSE_VALUE_RAYTRACING |
-		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC)) {
-		timer_delete(&gpu->hangcheck_timer);
-
-		kthread_queue_work(gpu->worker, &gpu->recover_work);
-	}
+		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC))
+		msm_trigger_recovery(gpu);
 }
 
 irqreturn_t a8xx_irq(struct msm_gpu *gpu)
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index e7912d2180a5..c87a6e32658f 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -816,6 +816,13 @@ static inline void msm_gpu_crashstate_put(struct msm_gpu *gpu)
 	mutex_unlock(&gpu->lock);
 }
 
+static inline void msm_trigger_recovery(struct msm_gpu *gpu)
+{
+	timer_delete(&gpu->hangcheck_timer);
+
+	kthread_queue_work(gpu->worker, &gpu->recover_work);
+}
+
 void msm_gpu_fault_crashstate_capture(struct msm_gpu *gpu, struct msm_gpu_fault_info *fault_info);
 
 /*

-- 
2.56.1

