Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817067;
	b=KsKDfB3k4BfcbF0cCAPLKokzunwl6FosdWZmcLuwd9STrBmiBMDnXusXZ3yiTW5hNXxC
	 PBn+vsGphCzw+i6ZywMJsjIWFHZ8JNN+rDlJ4aM0RuozlLVGixnCspBTDJKcbT6b6KRE/
	 fBc1/Qd0A4bifLqm0CX0ss3H0zshWwsPJ5UWMgyrsDq1jn7K961hEAbMPzAoBUSpcOj4Z
	 MK96rsos23ymIOrf29r19XicF5Jwf1Za2v/oMyUvRJV2sAFuRm4MiNxmAxDyPKfO+Aiuq
	 +y8aWl/JcynVw0sH6iLrOqLDFHyq49AsoX6PwJP9rLnjlfFau93seiUWgiz7XME8TUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TphpzgXxJ0HPiIuhErFoskV7tHY8TY/ke8jX5ub+F+I=;
	b=GxCNfreEd1sYmzAfdBctZUCdNB4/SUv/Nau9dDTuUfUPcE0JCjuzL1VnOccoeT9sYkSp
	 mNT/KoI4m3/0dCyz/WO/CliMzc9ilsKMvuj+rMDyoKcWVqM3v0wEHNN8GIk00ZARMVN00
	 P7/OkGubFr/Z0guXxkYATUcszBQmr7B6I6xDRKchRpt+2jfb77qW/BRky2wBnHQqKeHZS
	 uH1K1sXvjC78eWNpgFhpJR6V7nI1K1Pw1ajdDkVoXmwmjPK0EFFDaKq7PeVQIqDbYHDBH
	 ARRy8Zv0w1iGhtOYoOCE9AVbzrchREJ2LnqgJRcbD2s5XyRDYJCcIGiDK7+KZ+IDHAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy+Wv2IV;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A914E606A686
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A914E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oy+Wv2IV
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f156ce1844so4954527b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 07:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817066; x=1799421866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TphpzgXxJ0HPiIuhErFoskV7tHY8TY/ke8jX5ub+F+I=;
        b=Oy+Wv2IVs0QRSwtNK58CSFbN069giN8d45GRGBfgoYH1nncQlybgO1sRsmVkCxq5dI
         jps66R1GFxoOZRWsmcikJ/kgkXHQQDUzvnnH3b+2h3Vcke59vzeOz2r+09rOr/9yyoKh
         K1VRGhGAKYSME6i+CNc4xkS7lv/b7PspGOhaeS9pvu/wACrzjhzriU3Ot2OvcCYIHOjU
         L4INHZDDNnwMg49H08m1Qp/U2wmZ01c40azrEQv8K87RuzRdb+r+GOh3f6oMV5CmdHju
         hYaN/FFZ95mdcWTxTrLo8XTMEVL5y6djFWHAOnkn+jJK/Sd01rzSYI5ZEIsgb1tdjcNE
         HBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817066; x=1799421866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TphpzgXxJ0HPiIuhErFoskV7tHY8TY/ke8jX5ub+F+I=;
        b=fHTqmb5U1f793RBBQFqgQ7ecZmvEJ/Q2RZgX3mDlwsQIpAq+52Wvp5T1A0tHZlMAmu
         SvJuzMUxLZFMdnPcmm4ccwI9MgfFT6fdaUgZstsJzqSGXOMEqpRvILJa4Y0ULcfPrd0r
         iITyptw1heAMf6YkwkJ0esRa7rVia+bdZDQfiwJ26G3X07rl9q4ZsSRbRVNvaNppNMmB
         YqUNnmLkrVhgnJQgrgiyRWjmc0I8/BBYnjYVdjopqZ+uCQ34RBD+kd7iPAF0HreWDyls
         1WLyQBd5Agw8qG7DP3DQscWZzZsn8cu6X6vycXFJ7SzidH3AAiQLvqfaPbhR7lk7O7D9
         2uaA==
X-Forwarded-Encrypted: i=1; AL+hErFNz+84VY7fjljyccIpwG/t2Ztz5IL4OcZVR6rfCZSR+OWYH2qzXh71OKeB2/tQvVxJqOp3aNFJMu8X37o=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3jgaQAF1TJyspOhUPlBfYaJS0HW3PPWlCt3wEm4pFuQgsDBAO
	Ua2ltqhfVRpgISoGXoHrztZIpnhFln+pFIJVVU1K0WuSisqmEeHJFyQ=
X-Gm-Gg: AZFdTZcfOV5Mt3K0g385bdrbJqZFHLjJN2tsmp5jElXi6a5UrDMgvL1sWUJqIZ2AFvX
	XQqD5bkUkVj9VnyKeiTHHv81cxOjVUB3+RzXZcOIPI7+9iLlsLVWbDjoztV15aPfc9hVBfm0LB0
	QaNIMwkp5pgeVYP+Smm4Nip2HjTkBt+0fQNIWxP2ULVgFjFdRHAs04+8DPw7mjN2WtCPlEyi+6k
	mUhZYefLaZZW29hehBdGmCDHZltcxqZU1dmBeyyj9UszOXu96JMr9CVAOw6l0RG0pdGGUd8C4d9
	VXQf62qpwm64Ak+7YoBjHtsz2VuhG0s7A7NlyHcrlwQiFkYC9UCenIxLHTcfjuIwZ5Q9DQlDYcR
	QzqIBHaI7NtDVZ34Q8aLnMPIedmzsbIrDCAWWxRcUP0E7Vz9ydS5FUflX4BriPw9Pn2f+z799kJ
	v79GZvHEogmtZO+13e4fAQyiD0eIfJBPg4lej/rkHqVCo99UGloYcKioR2qXVgQuM0sebaXNPLI
	KCEBXmxHuGB6djw5LrexotUUrXKmgd3cnfW0krwl7cFCpX0fYPeKGZjfh4lOKzDwdGFcHULUlwW
	jUs2yDr92tzuWeOtNNVO4BvxBaomoAdLG2ldGTUSvmWig3BKq2FqutTUkeUKUw==
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr236720785ad.37.1798817065964;
        Fri, 01 Jan 2027 07:24:25 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ee188cafsm138273355ad.23.2027.01.01.07.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:24:25 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] accel: ethosu: Fix race between job timeout and completion
Date: Fri,  1 Jan 2027 22:24:13 +0700
Message-ID: <20270101152414.685388-2-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
References: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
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

If a job completes while ethosu_job_timedout() runs, the next job starts
and gets cancelled instead, even if it belongs to another process.

Pause the scheduler, wait for the IRQ handler, and return early if the
job has already completed.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
 drivers/accel/ethosu/ethosu_job.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index 820d9761f3ca..003a1329e5d0 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -298,6 +298,14 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 			return DRM_GPU_SCHED_STAT_NO_HANG;
 	}
 
+	/* The job may have completed by now. Do not let the next one start. */
+	drm_sched_wqueue_stop(&dev->sched);
+	synchronize_irq(dev->irq);
+	if (dma_fence_is_signaled(&bad->s_fence->finished)) {
+		drm_sched_wqueue_start(&dev->sched);
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	dev_err(dev->base.dev, "NPU sched timed out: NPU %s, cmdstream offset 0x%x: 0x%x\n",
 		running ? "running" : "stopped",
 		cmdaddr, bocmds[cmdaddr / 4]);
@@ -310,6 +318,9 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 	pm_runtime_force_suspend(dev->base.dev);
 	pm_runtime_force_resume(dev->base.dev);
 
+	/* A late IRQ must not complete the next job. */
+	synchronize_irq(dev->irq);
+
 	/* Restart the scheduler */
 	drm_sched_start(&dev->sched, 0);
 
-- 
2.34.1

