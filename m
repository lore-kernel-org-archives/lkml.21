Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250995;
	b=zvXiLlVyjMGwCyO+BbH3FQjovViTRxyRRk15hrpx5uB3cCMc4gsk+fzKeVQs8E0yatWZ
	 QMPivRzwnLMGA0Gz3oBG02DLXg4wLpjbFjK5mJtW7UrJbw5yiRPtSp0MvfB5dZJ7tt9/q
	 wZlas1aXJYGrP5iaAQZl8Zgj9+7iwvXcrCWID2rC1dJXH/T18LBLW/s1TYEnsNF0eyRLB
	 WktArkte/Bx0GAH+IWcKjvDsyXoIBGpvadAzIuOXyv+bAPZ5CINl1rpZ+4CBEKXllesPy
	 VObcZcK1AVZbLWtpfBi0RMJnH4piKL5/LEprX7zgvtBruiRYTcebu39LlqfAmHzkMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Q8iR5gZSmLjfans4S2aPuzYbZHymnbK8VrzdqGQaVk8=;
	b=bG7IEavmEBvi6BfGCyLx1jIOa8/AdUFNHyFY26BaidOnKzU8e7Jt+GoFgN7OiEEDHuUd
	 QtzKV88bQZG89tCNUkPDC2BWkQlJoizB/OI57LhApFj6fkx14OI+oL3fRLL+MGn+nGV88
	 3gPfYG5QdwYC5dYgYac5ZxPt4Dl8lvOd+6/WubjuWkmkX655dLhRaoVK1/bWgrhQTigC3
	 mzPgOfPxa/rFiXDD+oZhn4zGNsyc0Hetzqj+1P5PZqd4uF7C0MWTk43I0QZkKCqCFJbDw
	 4dKznp7q8EokTGUPa4xsc0afQ85ToJrzwl28+Btv7KZgKnyAGauvR2ar7QwSgCrU/ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrKns7ab;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A39B606A681
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A39B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrKns7ab
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso16374606d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250994; x=1796855794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8iR5gZSmLjfans4S2aPuzYbZHymnbK8VrzdqGQaVk8=;
        b=HrKns7abwVxsLahxmu5nyHruBpPR0xVyyaLPVh4irInT+i3L6+dizBeEKhKSrCbikR
         z3lHhit7OO6IzmFrxNLMNpEp2C0SOu61qVR4o6OLApfeYqDL/C2jcaOwqRQRoyQgEpgY
         aY5h5bojjGbPa2ujahKGaijSAB6amMk3rqzk7t9Xcz+dVP5qEVrhBLDfAnPKZJhqmXO6
         6XtDDrMdpClMy18ZqJTczkDBhVnE0Wy2/WDz2fQO2nDEZSx/aMrRITqgCUQtKI4d7oOi
         F9kNhebKphzZ8Pl99Fr9nuYOIqWQQI/UFZ2v4qIN1TQzyiOqojD6ysNYLAhLIgxxmc3R
         6cHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250994; x=1796855794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8iR5gZSmLjfans4S2aPuzYbZHymnbK8VrzdqGQaVk8=;
        b=rcozJG1Nxu3FjKyatyQzY1zAOs70bcIzP8vi6nyaAyl6F2b9tH4kkQvRxAOv9P1u0b
         ocIlfcXKMAqHS0ztapLoJjbm6gkSImEG/v+BtQTiPpBi16foPyL32s1VaQPJlZdb26nh
         tHi+jnFCsAXlaPhKFSy8t0yTRwYDj3Fa5IjyGi9fud6++2DWmYIeJ3sYEL7TXh6bHlmT
         /1KDAsHP9QZyi+uMWJpMU+B5WZjpiG7hoWIReFH4qsoBeqygMg+9VZ64apnw6u6zY/wR
         SYao+2Bj8b3mKHSN5HjJDSAbcVZlLn5VyUzosyAVx/8JwWY0BHgVA4DzpTSnzWgh3PJO
         XOCw==
X-Forwarded-Encrypted: i=1; AL+hErHkLru4ckTP5r8Yp/gEBqpNuB5DI31OD1J7BGLe8+rFE0UMH/sLhCUCLeV8p3scm1nP1QMBo7TOzZwcE6Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZDr2NZEEQTYfLgSAyPa7B+Cu/rMmGWewA9IrgeNgEHC6bxKDn
	1KzI5dKFz1gE5Uar4y+QVwn+yUecTNigBL8zx5npefyNXDHQTexZgRy2
X-Gm-Gg: AZFdTZfzjp9YPqEULS/5aFtcY0UVvFbDhJ00E2ib2Ilb8up8O8CQn2fBvyHB8SVv/Nv
	BJWdZlTCN7oEPTQ3CWDVcSkRTmlzzbi6cTgzvAetrvC4TmeRF5AiI+50y5h1VSHgI0DjXTxev9p
	GyPPJc/fjsrL92bctWsmM1odY1dlRNlMgfsJkcXVENiUbPvKudWUk/6+MdIoYNgcxsn/Rasi/jG
	UgKIPd6vXWdESs+LamN6bwW8rQFTN8whvcn2EoDYRzdZQbRMnZFhZk3iEA7IWvk6TnvJWgNEqlt
	9aiibQwW8RteRTim3poyATDRpwB8AfgRIe7s3PRO9/xVOdftyYGTlQ/PzXDrDojZmqwYYtPZdxN
	1dDGq/btV416EsCP32hhjKGTzkUd+4+duk+paCU8J+oSDoxr8b9YpvEXUsi5TieFbI+OsK482NE
	T9tiqp3SuuphRSOfqEOVUGN4BBgquWVjjP3a1X+9ltrXQ4CfUMWoolg3zVvoYMjA99vklerBMWv
	13VM5/MkGCLKIdh4Ek6PmjXVr0wrugjP6SnvIOXp1p35RedtBNHtpGMlsmud5H3I0Xm2po78SvO
	bMh2qey0ikUG1XSMZ+OUN4Jt5vpRz6C6ug9t8yS+6tBGxInOzmpvjbe+sOjSJtYCIq9CGIMpyDy
	tuaB/AbanDU26ypJdVenVABkwFpsdhPMNlsn+hnJw03xLX5EWJrWiPKO9+f6n12AdNqCqjlny8e
	uzl9242dk2PXIC/YaaVw==
X-Received: by 2002:a05:690e:450d:20b0:67d:b995:a5af with SMTP id 956f58d0204a3-67df44829aamr10746867d50.116.1796250994098;
        Wed, 02 Dec 2026 14:36:34 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm18727116d50.23.2026.12.02.14.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:36:32 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:17 -0500
Subject: [PATCH 11/14] drm/amdgpu: report dropped devcoredumps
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
Message-Id: <20261202-amdgpu-devcoredump-v1-11-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4663; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=tXQiVEg37H8wGa+FuIFeMuzqmq9MIv/1g135oVZIB78=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kYYyOv91PJ7cjtt6sonOr8mnba7yTGhVs1zjkZN0
 gPfyb5XOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOYae25GhtZg1ROcEU
 2JDzqPtT0LD1Fcp33jssaNqZekWna/niqduIWRoTHfe124TNKNkvZ38zIC7p/MSDyv0mnlsNx0b
 /fMWt1udgA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

amdgpu_coredump() silently returns when the worker is still formatting
the previous dump or when allocating the dump fails, and the worker
silently frees the dump when allocating the formatted output fails.
Someone looking at a dump, or waiting for one, has no way to tell that
hangs were missed.

Warn when amdgpu drops a dump, count the dropped dumps, and print the
count in the header of each dump. It is a running total rather than the
count since the previous dump: dev_coredumpm() discards a new dump
while an earlier one for the device has not been read yet, without
telling the driver, and a count carried in the discarded dump would be
lost. Those discarded dumps are not counted, for the same reason.

Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h              |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 28 ++++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 3 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index c8ca96ce5bdc..f40b5f062fd9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -930,6 +930,8 @@ struct amdgpu_device {
 #ifdef CONFIG_DEV_COREDUMP
 	struct amdgpu_coredump_info	*coredump;
 	struct work_struct		coredump_work;
+	/* coredumps dropped since the device was initialized */
+	atomic_t			coredump_dropped;
 	/* the IP state was dumped for the next coredump */
 	bool				coredump_ip_state_valid;
 	/* the last VM fault when the IP state was dumped */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 3cb1927b0f47..19e3a47ded79 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -672,6 +672,8 @@ amdgpu_devcoredump_format(char *buffer, size_t count, struct amdgpu_coredump_inf
 	drm_printf(&p, "kernel: %s\n", init_utsname()->release);
 	drm_printf(&p, "module: " KBUILD_MODNAME "\n");
 	drm_printf(&p, "time: %ptSp\n", &coredump->reset_time);
+	if (coredump->dropped)
+		drm_printf(&p, "dropped coredumps: %u\n", coredump->dropped);
 	drm_printf(&p, "pasid: %u\n", coredump->pasid);
 	drm_printf(&p, "vmid: %u\n", coredump->vmid);
 
@@ -869,8 +871,13 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	 */
 	coredump->formatted_size = amdgpu_devcoredump_format(
 		NULL, AMDGPU_CORE_DUMP_SIZE_MAX, coredump);
-	coredump->formatted = kvzalloc(coredump->formatted_size, GFP_KERNEL);
+	coredump->formatted = kvzalloc(coredump->formatted_size,
+				       GFP_KERNEL | __GFP_NOWARN);
 	if (!coredump->formatted) {
+		atomic_inc(&adev->coredump_dropped);
+		drm_warn(adev_to_drm(adev),
+			 "failed to allocate %zd bytes for coredump\n",
+			 coredump->formatted_size);
 		amdgpu_devcoredump_free(coredump);
 		goto end;
 	}
@@ -943,15 +950,28 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	adev->coredump_ip_state_valid = false;
 
 	/* No need to generate a new coredump if there's one in progress already. */
-	if (work_busy(&adev->coredump_work))
+	if (work_busy(&adev->coredump_work)) {
+		atomic_inc(&adev->coredump_dropped);
+		drm_warn_ratelimited(dev,
+				     "previous coredump still being processed, dropping this one\n");
 		return;
+	}
 
 	if (job && job->pasid)
 		size += sizeof(struct amdgpu_coredump_ib_info) * job->num_ibs;
 
-	coredump = kvzalloc(size, GFP_NOWAIT);
-	if (!coredump)
+	coredump = kvzalloc(size, GFP_NOWAIT | __GFP_NOWARN);
+	if (!coredump) {
+		atomic_inc(&adev->coredump_dropped);
+		drm_warn_ratelimited(dev, "failed to allocate coredump\n");
 		return;
+	}
+
+	/*
+	 * A running total rather than the count since the previous dump, which
+	 * would be lost if dev_coredumpm() discards this dump.
+	 */
+	coredump->dropped = atomic_read(&adev->coredump_dropped);
 
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 6a51fbe357dc..97d5fbe8320e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -94,6 +94,7 @@ struct amdgpu_coredump_info {
 	ssize_t				formatted_size;
 	char				*formatted;
 
+	unsigned int			dropped;
 	unsigned int			pasid;
 	unsigned int			vmid;
 	pid_t				submit_tgid;

-- 
2.56.1

