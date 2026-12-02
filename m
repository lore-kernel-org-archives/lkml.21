Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250978;
	b=u5E7QfX49lT6bPS60Gr2/NICRhDqO/S2qH1OzyVQMZzW59gU1dCDU1ng84c2QInAihEx
	 6Qs0JhUVPcTL2laQ65UVo5IsRkoiWE+u2Pf/YD5CZh5T4+til1Qd2YI5h6wHTqVryQtIN
	 K2Zg31kQVd0wTgJwhFJsX+ur10sBtVtAHKM50NLcCEIxjEl+4VdoMY3h6/QzhAxbJk7rJ
	 fWYBqsI8HXVzESlxw56M+AWlfP6UYBzcqh7jG3+3EwlAipwzcNlZlZt/ZXcGoW0kG5tPw
	 EpuHOJodK/FYPtB1uDmVy+sL32z/RH9gcRqmGmEoSVH9W6PTHokD94spml0Sou7WbYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NrTe/aVxF7ZATkQeyYf6Em6SvrMDF4pWrP3fijIlkYY=;
	b=Hn8jJhYX2D0Ib4sQY8UjSkdzmPZ617O0pB4aRqJ/C11b02yYbYSWuk4qB5d5Ttn5E36s
	 /oojZSTL8cChReaGB1CU3put+a6m9LLufYuojlfT0jewSFSWG6iM7euq/VsAJi6Gfr5T3
	 pmzelm/1yq+Q9TiuJIfbxM9ykA0aEB+Tn8umD+r/kTJoOUWCui3IlHWjdei2gZ2WloOcR
	 Ye+TT6astN9c3JgI5vLnAkLq2e4eUKVkM6byg7fPlC07PS6gWaOz7Vd5sUP7XdLI3BLvS
	 e6yqHg1QOMJrE1OQfQcbBylusCKKoBhdp+tYaBFL0L+BvoWo/MOQcjTRcEy102vegyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RqUB/x2u";
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3208606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3208606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqUB/x2u
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b32daac9d7so2799167b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250977; x=1796855777; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NrTe/aVxF7ZATkQeyYf6Em6SvrMDF4pWrP3fijIlkYY=;
        b=RqUB/x2uX9993EPLYjOh3w2dEG4JGLsApzKyVDDoVKVO+lRwpVzN+qvg+ZF9LbcXN6
         iHIfR5xMs4uvw5nYLP5k/PJxouWCefhGPf9QRx8b3HRrnqSIuNMTNFIoqlCZRkEYnAsL
         dHTDOa/u0LOgTfFekOSE3eK+EpKp25ZupfC2llDcKwlnnFMCP53B5158NA/spWm5fwdm
         RTQpaerUiWKKcwZZPY2lfPxRLf8dmd65xdsXH9NBcMJ/29Lc4smP3iexDoKzMf0Sbx8r
         CqMzbzd7/XboYns4yosgHxkPStAPdBXoN+VXIvQSHni+pqtX7/G3hHwvwEOhHQ3047gb
         BKcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250977; x=1796855777;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NrTe/aVxF7ZATkQeyYf6Em6SvrMDF4pWrP3fijIlkYY=;
        b=s82d6sjCASf49f/Hygl4/hGconPpDxerr5yG3DOMupB3NsBzJJ8ng4YYydjPZ8CFDq
         cGROLSy452ddGb8w9n73sbE9CuRFEIBfIEB6rs3DBYiO/+apPItsHbYKvk2GZfT7BD5m
         5enO2xzFZW5UQBebZn+q1YeUC3pnJ0Yww/OIFCxmbiDDGMZwpwDEidqC0jkizTdLQgv2
         av4tuJg/wVtdpE9kyOvnuEXvuFHhs6+W1Cz3px4r5r334vKmN/xcr0Hqll39rJDcxx1T
         q3bKzoXPzk9Z7js8zHGfiX5U4Zztt6gaVAMoDro5THYSOMxYTqodVlaf7YSQtsyy0KEd
         nnOw==
X-Forwarded-Encrypted: i=1; AL+hErGdDg6C7W4uIfTv45+Yhnzub88ya7BUg6Q3bQW2L8Y5Q2sXvn99ulXrPDF40qlSs1k7XzpoBv6REo6SR2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+o5K2LlDZFAeGEpfj2PMx66AOU6bGrY0MwC9V1adv4A0fMW+o+
	5IwvA01nsJzlylD3RrLSVP9GO6UAjGJZTrAF6KLY6m2Kw08Y9Ap7xEPl
X-Gm-Gg: AZFdTZccQypRFsuakG+J0IblwIHB8H6NM8RNTxfcPLZ2EyWltdCyyq4TE22c+hZ4jtZ
	/YfBC0rsG6d04ut1ZKOE9BVb6gdsTJrFjfWOqrCb+6APx5nqw/ywy5BmbMY6JCQtbEfz4bLLzP9
	H/9Gh8T7AuS8uDB6h4F2tE8UGKyAmT91PgRBoQz8hRNKaSiJj3xvu3nKJPPPDGy/TdpZpjHAjDL
	mXFsyZ9kp/s+pfgmRqgNp5B/QL8OZ8SblUSdbJ501IeowDlj7FfXJCjvTg5NmriTrSbe1CVkSgD
	XKCuewllfjR0EoVtzupylIOYXMC9z91yXYeAA22XnrXHTQWo8pLeSPNolXrth8VwznKzxMk/zf9
	Q7FoterAwtRqWKVHN+WF0H1IGtIzTv8ArBTizh6LG565oam4hXRKa+V/9qbldIpnUmMUz9M1FE0
	bzpXJziKLl1y+8OqOYHg4PjJB2naIMFHRpOgfQRRbGoGdt5+V9qrHyChJTTjVt3upCi1jtGjkX4
	SE2R3Te1aixo7SiuNKs5IZRhOJ5Rj8SzG31Mk1lONOatVd6d7w9HXpwCCGgBM/0kWgbi5EgUM/r
	jG/S+3QCQF0wYJzw+MMdATPqXwVT0w4RWJLctTgtySzlr5ucrPVQRCAypAGpBlipJcBeY6idUC9
	7RkEm5mJ+GWpZZazu++AAz1xqe+K7da9H4YW8C2AlNXxpdLOCsCjmACldJzCrmibRIGY8jKtce2
	Qz+4W3zZVuHMJyTDPUZA==
X-Received: by 2002:a05:690c:288:b0:8b4:c891:69b with SMTP id 00721157ae682-8b5f5f33616mr1212087b3.22.1796250976515;
        Wed, 02 Dec 2026 14:36:16 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33554b5sm18708066d50.13.2026.12.02.14.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:36:15 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:09 -0500
Subject: [PATCH 03/14] drm/amdgpu: don't overwrite the IP state while a
 coredump is formatted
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
Message-Id: <20261202-amdgpu-devcoredump-v1-3-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8218; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=tjK2hH0qFH8VcWFgQQJhwpMQ5YfUwUB2rjbwpmCpoRw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kbcDl57iTf8clDBLdYFt7ub4iYyXJAz9VArKdbRL
 pBXTLjV8ZGFQYyLYaaYIkvcekWWWW07lvqclv4FM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RvEQOT0Gjczi4tLUIt20giKHvPySxJLM/LxivfyC1LyC9AK9tMy0koyM/KLiVKARenmpJaa
 ujm5GhgYmlo4WZk4WjqYmzs5Ohk5ujo7Ork5GluYmBs6WjiauluYMXJwCMNf4MjMyTFRymh/Vuk
 dpxu2NL9wqTet5ju1Vu8FcncDLz+cgwJ8jwshw9Ern/LdP7O9rvo+f5Coi6Vr35sgTnd1hF3cy1
 LrNvryBGQA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The IP blocks' dump_ip_state() saves their registers into per device
arrays, and the coredump worker prints them from there with
print_ip_state() while it formats the dump, concurrently with recovery.
A hang detected while the worker is still busy runs dump_ip_state()
again and overwrites the arrays under the worker, so the first dump can
mix the registers of two hangs. The second hang's coredump is then
dropped because the worker is busy, so the overwrite gains nothing.

Move the dump into amdgpu_coredump_dump_ip_state(), which skips it while
the worker is busy and records whether it ran. amdgpu_coredump() takes
that into the coredump and clears it, so if the worker finishes between
the two, the new dump says the IP state is unavailable instead of
showing the previous hang's registers. The callers all run on the reset
domain's workqueue, so no other dump can come in between.

Fixes: af8644121e3e ("drm/amdgpu: add ip dump for each ip in devcoredump")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h              |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 56 +++++++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  3 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       | 12 ++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          | 10 +----
 5 files changed, 59 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 5dfb57e7c0b3..7eff62f4cdda 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -930,6 +930,8 @@ struct amdgpu_device {
 #ifdef CONFIG_DEV_COREDUMP
 	struct amdgpu_coredump_info	*coredump;
 	struct work_struct		coredump_work;
+	/* the IP state was dumped for the next coredump */
+	bool				coredump_ip_state_valid;
 #endif
 
 	struct mutex			benchmark_mutex;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 0c6533b950f6..0e235096977b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -29,6 +29,9 @@
 #include "atom.h"
 
 #ifndef CONFIG_DEV_COREDUMP
+void amdgpu_coredump_dump_ip_state(struct amdgpu_device *adev)
+{
+}
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job)
 {
@@ -451,12 +454,17 @@ amdgpu_devcoredump_format(char *buffer, size_t count, struct amdgpu_coredump_inf
 
 	/* dump the ip state for each ip */
 	drm_printf(&p, "IP Dump\n");
-	for (int i = 0; i < coredump->adev->num_ip_blocks; i++) {
-		ip_block = &coredump->adev->ip_blocks[i];
-		if (ip_block->version->funcs->print_ip_state) {
-			drm_printf(&p, "IP: %s\n", ip_block->version->funcs->name);
-			ip_block->version->funcs->print_ip_state(ip_block, &p);
-			drm_printf(&p, "\n");
+	if (!coredump->ip_state_valid) {
+		drm_printf(&p, "unavailable\n\n");
+	} else {
+		for (int i = 0; i < coredump->adev->num_ip_blocks; i++) {
+			ip_block = &coredump->adev->ip_blocks[i];
+			if (ip_block->version->funcs->print_ip_state) {
+				drm_printf(&p, "IP: %s\n",
+					   ip_block->version->funcs->name);
+				ip_block->version->funcs->print_ip_state(ip_block, &p);
+				drm_printf(&p, "\n");
+			}
 		}
 	}
 
@@ -566,6 +574,36 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	adev->coredump = NULL;
 }
 
+/**
+ * amdgpu_coredump_dump_ip_state - save the IP state for the next coredump
+ * @adev: amdgpu device pointer
+ *
+ * Run each IP block's dump_ip_state() so that the following amdgpu_coredump()
+ * can include the register state at the time of the hang.
+ *
+ * The coredump worker reads the saved registers while it formats a dump, so
+ * skip this while the worker is busy. Callers run on the reset domain's
+ * single threaded workqueue, so no other hang can be dumped in between.
+ */
+void amdgpu_coredump_dump_ip_state(struct amdgpu_device *adev)
+{
+	int i;
+
+	adev->coredump_ip_state_valid = false;
+
+	if (work_busy(&adev->coredump_work))
+		return;
+
+	dev_info(adev->dev, "Dumping IP State\n");
+	for (i = 0; i < adev->num_ip_blocks; i++)
+		if (adev->ip_blocks[i].version->funcs->dump_ip_state)
+			adev->ip_blocks[i].version->funcs
+				->dump_ip_state((void *)&adev->ip_blocks[i]);
+	dev_info(adev->dev, "Dumping IP State Completed\n");
+
+	adev->coredump_ip_state_valid = true;
+}
+
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job)
 {
@@ -575,8 +613,13 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	struct drm_sched_job *s_job;
 	u64 ring_count;
 	struct amdgpu_ring *ring;
+	bool ip_state_valid;
 	int i, idx;
 
+	/* Don't let a later coredump print this hang's IP state. */
+	ip_state_valid = adev->coredump_ip_state_valid;
+	adev->coredump_ip_state_valid = false;
+
 	/* No need to generate a new coredump if there's one in progress already. */
 	if (work_busy(&adev->coredump_work))
 		return;
@@ -590,6 +633,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
+	coredump->ip_state_valid = ip_state_valid;
 
 	if (job && job->pasid) {
 		struct amdgpu_task_info *ti;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index cb874d8c3394..54b323b007db 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -51,6 +51,8 @@ struct amdgpu_coredump_info {
 	bool                            skip_vram_check;
 	bool                            reset_vram_lost;
 	struct amdgpu_ring              *ring;
+	/* the IP blocks' dump_ip_state() was run for this hang */
+	bool				ip_state_valid;
 
 	struct amdgpu_coredump_ring	*rings;
 	u32				num_rings;
@@ -68,6 +70,7 @@ struct amdgpu_coredump_info {
 };
 #endif
 
+void amdgpu_coredump_dump_ip_state(struct amdgpu_device *adev);
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job);
 void amdgpu_coredump_init(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 4a98a667526d..9b61589b891e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5197,15 +5197,9 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 	if (!amdgpu_sriov_vf(adev)) {
 		need_full_reset = true;
 
-		if (!test_bit(AMDGPU_SKIP_COREDUMP, &reset_context->flags)) {
-			dev_info(adev->dev, "Dumping IP State\n");
-			/* Trigger ip dump before we reset the asic */
-			for (i = 0; i < adev->num_ip_blocks; i++)
-				if (adev->ip_blocks[i].version->funcs->dump_ip_state)
-					adev->ip_blocks[i].version->funcs
-						->dump_ip_state((void *)&adev->ip_blocks[i]);
-			dev_info(adev->dev, "Dumping IP State Completed\n");
-		}
+		/* Trigger ip dump before we reset the asic */
+		if (!test_bit(AMDGPU_SKIP_COREDUMP, &reset_context->flags))
+			amdgpu_coredump_dump_ip_state(adev);
 
 		if (need_full_reset)
 			r = amdgpu_device_ip_suspend(adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index fa13d7beba80..e6d7514b0a02 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -36,15 +36,7 @@
 static void amdgpu_job_do_core_dump(struct amdgpu_device *adev,
 				    struct amdgpu_job *job)
 {
-	int i;
-
-	dev_info(adev->dev, "Dumping IP State\n");
-	for (i = 0; i < adev->num_ip_blocks; i++)
-		if (adev->ip_blocks[i].version->funcs->dump_ip_state)
-			adev->ip_blocks[i].version->funcs
-				->dump_ip_state((void *)&adev->ip_blocks[i]);
-	dev_info(adev->dev, "Dumping IP State Completed\n");
-
+	amdgpu_coredump_dump_ip_state(adev);
 	amdgpu_coredump(adev, true, false, job);
 }
 

-- 
2.56.1

