Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806212;
	b=AteN3RJIUWrov88CEe2oUth+TkBx+Clz5wEEI00UM/BqtaUbiw34ngvtSc1vUkjXAykI
	 FAbTzjmdmF/fANWYnHO0heEi4Et17tF9Nk+/xnDaL1x/dNfip6GWAtOmeJQLO2Ox7SiEA
	 O/0fUmGV9TSjF4a+3Mo7kgESm3Yk+XqR1MyBab2aPesEQ3LniuJF4glz/MzLnAxNM5i2U
	 9j29+k1V1h/xa+Cj9elVxE3sD4KmVFkmA/HD2i6o0K7jY/kknB0QdNFnhEXrna73QeiVM
	 PBRvK359VsGcC/NhE66efjipn+oCrm/svR3LN483ftXHvqXDUdttUOeO/L1vU/yoq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L+2s5UWxYLacF8zTx+YbWv7YKMI8Op1PdUS6Vk8mV7c=;
	b=hpQ03ZkD5oxykJ43Z1csKaBRFuk7VmaQ+MIdwT4TlYt1QYigwGM0L8/rxk3CTtEBBfyS
	 W/jfr+FHdcX+MdqpFI+JcFpcCWddDwRa9MID0uNXoQEiRrjav/JtNpAoLawFP6+bM+TqB
	 GSu+YjG8Uej2NHl/nlnBmYuilA1Iz/iPBOfPil6NdZb8YB7KWYCabw/TPU/Or6EJpNO//
	 uvhyeTA/H52a4ZyjZbaieobxjUI9/F3ZEqc3THQrjffR8ObeJLp20JGHhUNubsT/DEVZ6
	 oiYmFEGdFirjftGll4ZZKSTa6li9bP2BfFA/GoFs4hSA2O7lIWe71NgXikYIIOjT7xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7GIeVnZ;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A59F606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A59F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7GIeVnZ
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso6034174b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 04:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806212; x=1799411012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+2s5UWxYLacF8zTx+YbWv7YKMI8Op1PdUS6Vk8mV7c=;
        b=H7GIeVnZbrWkROCmT4kKMamZf0GCx1qzWuccWXt72YM62eJ08a1nF0MARG0p/ylB0O
         NZTY7/VSaRGqBauO7fj0z0Iz5blq5LP42F/rDRo05Onr6xpjn4BT8XqSvIMuP0RuJ4zv
         WAAn0yi/JWr8KCyr1OErr8a7c3bOiJ1QUmxxwnMzNAluPltAmErnAmqzxHimdps5VOt3
         QHR8Khk/JriqzpJtPn9swSBfWj1sYAM0onY6xwnmpgSdYVKdHza1lFQftXs4qK/atZFy
         i2o6SpUfhfmmUwRCMOn4Nqmz1j8uJZRuC+N34rXpoO3fI4eQ25+uAp3NR12XtZGDBnKw
         oB8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806212; x=1799411012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+2s5UWxYLacF8zTx+YbWv7YKMI8Op1PdUS6Vk8mV7c=;
        b=PUniLl68AeklniUFn1AWHgrrrZLbDgGpRvb8WTNZt8femKOhKt67aPAkO/wHQzD4Hh
         l0sb1oaiTIxqfBL+e13QTewatSfPAsLQ08s8wwvOGqXzcKh21ga9+CmruOyzg2VEJcNe
         tZJF3Y3Y+Xkb0PUCclLbp8rNbQYneq87vhRzvoX5KLsdC/svmIdmhj/BqCqcGS2IqAMM
         BJtrqGunPXXI9kOe/5UdPXSq203t2ADgaTjjfdisxLrKYgX5XsS0amBu0kt69L5lScKD
         MoNft4mXvhEJvvKAB1T1rZFVpvnznpV7EzcX1Xbo9j2reuXZBMvY/YfNDABV4DDj/u+Q
         8a8w==
X-Forwarded-Encrypted: i=1; AL+hErE/KB8YqfRkdvwMvgWT+bLzEQXQYfFWwo3V1Ntbn7TWHIPy/FcZ1LcH4IQU94BqHcxCm8OJFP0g6UL0FM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoKT6K5qoVsFzpaCsBesAeSv5Lq9ylPW8kfKLJqBtcovPJ/Y5L
	qQHImXxB6k+Rh+or7/+api/1CUkb1I/TSpx9ApiO3jW4jk+SlysAR2L174dE
X-Gm-Gg: AZFdTZe3vc9taRP99DWLP/v0Emw/FHM020tT6B6oNd1X2C4HJ+H0Sr4uwEcY9PNNM2O
	mCzhlSQjtxWrcHhO7mlafytgmE+QFnd9e7UWGi/+V809FLQN11J8orG+D07V8C5pIJKx3V3K7ri
	vjHL5/G7jAs8mQdOO6ZZQrFz1n3uhayhpbpN1VlpZSh0/ArtAiNfkNlRS7zzPBwYS6cNF428IH/
	q1NMpv0Tx+7OIO/NojpRvEfGAsuT4nCgLuYCv3zy/3XJpehw6zzZmVfFfSHibJ1gRMlZhak56/f
	v623CZvPmDl6JvU8kJBQ/+KR4Kb30hO5wF2635wDa5MvipQ8TUZKRmMZR7pFg9zSj9mYG5B1DHC
	s7KFmymDzPB47T3BFGeVPgi6M4BnhqTTCkcmDOO1PQfBPMkIzkiNhC+1OR+fUd6//jL0y60LRr+
	JhTa0t0jGel2iW+4ruEkFTTF7wAqYh1t7xZNkTU/xNCpT2V1BO23JrN7MECR8/qKLADd51NJS1u
	sM3QlIO1WbOaMf5ZYHspBlyEHVX8w/BS+p5EKsk0fM4eSGgvkOoia6wTkmmaD0z1DTZJsVbsUsL
	v3Dw5WySkPLW8hr120KUEWYrlNiL7vk/GsVU/BGlzIdXXPrpRb4x1ow31iIbcQ==
X-Received: by 2002:a05:6a00:4f89:b0:8e3:1dbe:2bc0 with SMTP id d2e1a72fcca58-8f274c6bd15mr26283980b3a.19.1798806211988;
        Fri, 01 Jan 2027 04:23:31 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm29075211b3a.21.2027.01.01.04.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:23:31 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] accel: ethosu: Use a soft reset on job timeout
Date: Fri,  1 Jan 2027 19:23:22 +0700
Message-ID: <20270101122322.637080-3-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com>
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

The timeout handler power cycles the NPU while it may still be running.
On i.MX93, this can hang the whole SoC. Without CONFIG_PM_SLEEP,
pm_runtime_force_resume() is a stub, so the NPU also stays off and later
submits can fail with -EACCES.

Use ethosu_reset() instead. According to the Ethos-U65 TRM, a soft reset
waits for all AXI transactions to complete. Only power cycle the NPU if
the soft reset fails.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
 drivers/accel/ethosu/ethosu_drv.c |  2 +-
 drivers/accel/ethosu/ethosu_drv.h |  3 +++
 drivers/accel/ethosu/ethosu_job.c | 10 +++++++---
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
index 6ae941ebb956..3e6c787368ad 100644
--- a/drivers/accel/ethosu/ethosu_drv.c
+++ b/drivers/accel/ethosu/ethosu_drv.c
@@ -216,7 +216,7 @@ static const struct drm_driver ethosu_drm_driver = {
 #define U85_MEM_ATTR0_CFG	0x00000000
 #define U85_MEM_ATTR2_CFG	0x000000b7
 
-static int ethosu_reset(struct ethosu_device *ethosudev)
+int ethosu_reset(struct ethosu_device *ethosudev)
 {
 	int ret;
 	u32 reg;
diff --git a/drivers/accel/ethosu/ethosu_drv.h b/drivers/accel/ethosu/ethosu_drv.h
index 2193bc51d425..6d2e2afddfd2 100644
--- a/drivers/accel/ethosu/ethosu_drv.h
+++ b/drivers/accel/ethosu/ethosu_drv.h
@@ -49,6 +49,9 @@ struct ethosu_perfmon {
 	u64 values[] __counted_by(ncounters);
 };
 
+/* ethosu_drv.c */
+int ethosu_reset(struct ethosu_device *ethosudev);
+
 /* ethosu_perfmon.c */
 void ethosu_perfmon_get(struct ethosu_perfmon *perfmon);
 void ethosu_perfmon_put(struct ethosu_perfmon *perfmon);
diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index 9d9542021456..8886e15bdc3c 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -313,9 +313,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 
 	WRITE_ONCE(dev->in_flight_job, NULL);
 
-	/* Proceed with reset now. */
-	pm_runtime_force_suspend(dev->base.dev);
-	pm_runtime_force_resume(dev->base.dev);
+	/* Stop the NPU before the buffers of the job can be freed. */
+	if (ethosu_reset(dev)) {
+		/* Power cycle the NPU as a last resort. */
+		dev_err(dev->base.dev, "NPU reset failed\n");
+		pm_runtime_force_suspend(dev->base.dev);
+		pm_runtime_force_resume(dev->base.dev);
+	}
 	enable_irq(dev->irq);
 
 	/* Restart the scheduler */
-- 
2.34.1

