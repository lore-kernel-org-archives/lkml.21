Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798215;
	b=Vc0kv8CwwN7Qsgx1FvlMUPcK1okBHQdOQ/4cF58xCsWapSH5iQ1Yhx/QBjnaKzfPy254
	 8WkG0nWAH6KvLdMLKe6X9Q0UyX5kFsEAh3XzXMOP/NXfTrd+DRESk08pGv8G33/CDAdUT
	 dqkceQbi55LjTf5huB094AoSRqPOvkaRzvjQA094UEOT6nckfsvB3SrzMmI7tO25gZC8L
	 /WLx1UidBKNHCEltd+HYThpAUrPOvIGspOGdQwMR4WE7sezW7Xp44HwF59DtIVY03Li7S
	 tuEgsmoLlQ5I4VhRXA+hB99q6xdDsZ91ohPW7Eh9p1c03J03tqtsdCp3jV44eSxktdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=javDYOlSKSnRUR+PAm7aIV/PGJO5/77xvTL/UwSzQ6g=;
	b=4tU9MwmkweYjPo3khLQBzlUtRTRy6mPVt5oZUGlOkrHMXMODYmF+CrWGAYnAMk9FTLPE
	 K1Nm8UMOBu69lpQxjrz5aJi2rvWeb8ZD3kaQGShY2EJ2ZBpTJldBGaLsDOOU0A6gDk1yq
	 fArg31Ct3xkjJAceoXW35Ns6mL0hSKLdfiD4THOOU2Pce7Eg69nNpdPQJPs5P6K6qEWRG
	 kyYhytBq8eXtFuwKBMW/x5TKi1Z7Vf3dxUR6P5p95aGEwZQaYd19Um4SKUD9erj1ICjne
	 S26NmJVla+AsHiRiizDBgCKc+vt7aV1H5ecIfVAdZwuxuJAtS33KrqF+NHnPhA2WLRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAeg7mKo;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BFC606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BFC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAeg7mKo
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso4104505e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798213; x=1797403013; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=javDYOlSKSnRUR+PAm7aIV/PGJO5/77xvTL/UwSzQ6g=;
        b=NAeg7mKoLC5Wt98TUmVKFj1bYsAnSNL92Z3uvK4ohrhAX5Q3F5pyOJjfzxbQwEzgj+
         KpmD8HWQ2/ED948g4TE8BacpTRpThDe47lLGno9aLdOUgW4mQi2mxOCED+m0unLBVWFB
         fZRS0tuQl3BoqCXRK6/hhRNi3Vp2d17GsHi0fE4Wklc5xgeVUTEa5e5pHiXGsf3Pi3Zj
         OeJnMgcW1tkJnyEU3ug7ds7k2S8bVT/2xmGqLLF9pmGdLIYtVfkmEktiAFzaZDyZf1WN
         fSuBZs1c+UNBsSLn/Ra4ykEfdufYaOAdBCXC4WGvSPOOCeN0jV/cTRhUnmHhH97gYAU7
         3srA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798213; x=1797403013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=javDYOlSKSnRUR+PAm7aIV/PGJO5/77xvTL/UwSzQ6g=;
        b=SIPaI/Z5HEJpOodu2lWMrQYPAaRI0cKjb5JF71cdq5dDcTqiQ/vKKqCouMnEP/xcbJ
         tgkntp7pXwQ2xCEqa+mmmo/5P7HKD04l8NfCYyv1sQhWhkWA0uodAES5G2tWr80V9fZP
         nWx3EtfEh2Kd7T1OQfqovqJHLKrrdSz7IueP+n56P9hbe86+/1UyXZGoJlgjDgGfirw9
         pZWMzhLCbcYq3/360tOjPBeUXhRFDbXd9FLEUqmxEgQaqExjOmEN8ZEFGBMUNngLp9rh
         pYpIB5B1Kb1d0R1+0UEYsIDNxTL19Kw2Yj4mgqOUzFXc2l2+CRM1quBMn3iJVafZ1qCO
         /3dQ==
X-Forwarded-Encrypted: i=1; AL+hErHAFdQP8ABsDmgJ2UzXVI6jOP9DA3gSY4YF1jA8s9ZrJoe5OCVWyDCbwKGhJpONs6zK894MJHowFOy18/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vp4ph1QwXlRzYpj0+3/K3BIGuVXjt8kIDDV4LbJX8ujS+jNwf
	G6MGje49AlHVHg/UgMViX38/TN2dC5nsDl1yuIslKnTBIvhsfePYq78n
X-Gm-Gg: AZFdTZdw6zXOCmdghTFpPMu9yXMIOgfJrGbXJUfizbY9DN6/W93lrqOTSekZ9f7xpHs
	a33UC9yDnMBQ4HiAf29w32Wl0+WctK1rGJkfDUrjvACRRk4YASw6ILB/8Ix7nt60AsJffEkfJ6O
	uO+KHSp1SqWF7dWBIni2n01q3M2vlzr2G1h36+KmSMYd22/kWcBnqZAcwjfOH7YyXfACPiD2M6+
	L4DvLv36kC284pz98hAMLjScH76HOv9z3f+mVsMtOcJ7EAtkXk34/5ye50tlHZfbJiIScgD6WVI
	QS41I0NOYMJWk5WJbvBtZ2zJfCazTycNe72VBxudGyDgJnl2vKfWvV8DuTFBAZx+NwY1t0OTkTw
	OwVuyRuPab7pspqCWrEWH8Tmoy5FlBEGQsZx8yl0QM/G8qiDBGN9PnzRuk4M4OtXHtAiPmMoIuG
	FlbJk9noU8+EudTZR0OlHsXLqX7Z425meElOUCAeEI13fSl5PMGFZPBsrygBLrubt/ct2i4Zwzv
	Sq1jAwOJi2DRTOA3thjjW/7lji3Qs8smXbwEui28jzhU605m9DT3EsNvS28QGdM3joOXOO5SM6f
	+NooeYlE5oTwqkBV75pwt9s3IN1FIzWAHI9ukA==
X-Received: by 2002:a05:600c:6304:b0:4bb:6a2d:b438 with SMTP id 5b1f17b1804b1-4bc0ec703e8mr37604185e9.0.1796798212465;
        Tue, 08 Dec 2026 22:36:52 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm4133837f8f.52.2026.12.08.22.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:36:51 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 07:36:37 +0100
Subject: [PATCH RESEND v4 1/2] drm/vkms: count the composer users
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
Message-Id: <20261209-composer-v4-1-ca5df3773e80@gmail.com>
References: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
In-Reply-To: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Liviu Dudau <liviu.dudau@arm.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The composer has one on/off switch, shared by the CRC reader and the
writeback jobs, so either of them can turn it off for the other.  Replace
the switch with a count of users:

  - the CRC source takes and drops one reference per open()/release(), and
    returns the error of a failed take, so that the open fails instead of
    leaving a release without a matching get();
  - a writeback job keeps whether the take succeeded and only drops a
    reference it actually took, because a job can be cleaned up after a
    commit that never reached the composer.

vkms_set_composer() becomes vkms_composer_get() and vkms_composer_put().

Fixes: dbd9d80c1b2e ("drm/vkms: Add support for writeback")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 Documentation/gpu/vkms.rst            |  5 -----
 drivers/gpu/drm/vkms/vkms_composer.c  | 39 +++++++++++++++++++++++++++--------
 drivers/gpu/drm/vkms/vkms_crtc.c      |  2 +-
 drivers/gpu/drm/vkms/vkms_drv.h       | 30 +++++++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_writeback.c |  7 ++++---
 5 files changed, 61 insertions(+), 22 deletions(-)

diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
index 1e79e62a6bc4..fe7dc8def44a 100644
--- a/Documentation/gpu/vkms.rst
+++ b/Documentation/gpu/vkms.rst
@@ -246,11 +246,6 @@ module through configfs. Use/Test-cases:
 Writeback support
 -----------------
 
-- The writeback and CRC capture operations share the use of composer_enabled
-  boolean to ensure vblanks. Probably, when these operations work together,
-  composer_enabled needs to refcounting the composer state to proper work.
-  [Good to get started]
-
 - Add support for cloned writeback outputs and related test cases using a
   cloned output in the IGT kms_writeback.
 
diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 0fc915a954ba..9ff9e030ad13 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -711,19 +711,35 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *src_name,
 	return 0;
 }
 
-void vkms_set_composer(struct vkms_output *out, bool enabled)
+int vkms_composer_get(struct vkms_output *out)
 {
-	bool old_enabled;
+	unsigned int users;
+	int ret;
 
-	if (enabled)
-		drm_crtc_vblank_get(&out->crtc);
+	ret = drm_crtc_vblank_get(&out->crtc);
+	if (ret)
+		return ret;
+
+	spin_lock_irq(&out->lock);
+	users = out->composer_users++;
+	spin_unlock_irq(&out->lock);
+
+	/* All users share a single vblank reference. */
+	if (users)
+		drm_crtc_vblank_put(&out->crtc);
+
+	return 0;
+}
+
+void vkms_composer_put(struct vkms_output *out)
+{
+	unsigned int users;
 
 	spin_lock_irq(&out->lock);
-	old_enabled = out->composer_enabled;
-	out->composer_enabled = enabled;
+	users = --out->composer_users;
 	spin_unlock_irq(&out->lock);
 
-	if (old_enabled)
+	if (!users)
 		drm_crtc_vblank_put(&out->crtc);
 }
 
@@ -734,8 +750,13 @@ int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
 	int ret = 0;
 
 	ret = vkms_crc_parse_source(src_name, &enabled);
+	if (ret)
+		return ret;
 
-	vkms_set_composer(out, enabled);
+	if (enabled)
+		return vkms_composer_get(out);
 
-	return ret;
+	vkms_composer_put(out);
+
+	return 0;
 }
diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index fe17f49305a9..4e15abfd92a0 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -29,7 +29,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 	state = output->composer_state;
 	spin_unlock(&output->lock);
 
-	if (state && output->composer_enabled) {
+	if (state && READ_ONCE(output->composer_users)) {
 		u64 frame = drm_crtc_accurate_vblank_count(crtc);
 
 		/* update frame_start only if a queued vkms_composer_worker()
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index dea6cad3f1b9..4f9f1614281a 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -89,6 +89,8 @@ struct vkms_writeback_job {
 	struct iosys_map data[DRM_FORMAT_MAX_PLANES];
 	struct vkms_frame_info wb_frame_info;
 	pixel_write_t pixel_write;
+	/* Whether this job holds a reference to the composer. */
+	bool composer_wb_holds;
 };
 
 /**
@@ -210,8 +212,9 @@ struct vkms_crtc_state {
  *	       vblank timestamps
  * @composer_workq: Ordered workqueue for @composer_state.composer_work.
  * @lock: Lock used to protect concurrent access to the composer
- * @composer_enabled: Protected by @lock, true when the VKMS composer is active (crc needed or
- *		      writeback)
+ * @composer_users: Number of users that currently hold a composer reference; the composer
+ *		    is active only while it is non-zero. Updated under @lock and read with
+ *		    READ_ONCE() from the vblank timeout.
  * @composer_state: Protected by @lock, current state of this VKMS output
  * @composer_lock: Lock used internally to protect @composer_state members
  */
@@ -222,7 +225,7 @@ struct vkms_output {
 	struct workqueue_struct *composer_workq;
 	spinlock_t lock;
 
-	bool composer_enabled;
+	unsigned int composer_users;
 	struct vkms_crtc_state *composer_state;
 
 	spinlock_t composer_lock;
@@ -317,7 +320,26 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *source_name,
 
 /* Composer Support */
 void vkms_composer_worker(struct work_struct *work);
-void vkms_set_composer(struct vkms_output *out, bool enabled);
+
+/**
+ * vkms_composer_get() - Take a composer reference
+ * @out: VKMS output
+ *
+ * The composer stays active while at least one reference is held.  Users
+ * whose get() and put() calls are not guaranteed to pair have to keep the
+ * return value and only call vkms_composer_put() for a reference they took.
+ *
+ * Returns: 0 on success, or the error from drm_crtc_vblank_get() if no
+ * reference was taken.
+ */
+int vkms_composer_get(struct vkms_output *out);
+
+/**
+ * vkms_composer_put() - Drop a composer reference
+ * @out: VKMS output
+ */
+void vkms_composer_put(struct vkms_output *out);
+
 void vkms_writeback_row(struct vkms_writeback_job *wb, const struct line_buffer *src_buffer, int y);
 
 /* Writeback */
diff --git a/drivers/gpu/drm/vkms/vkms_writeback.c b/drivers/gpu/drm/vkms/vkms_writeback.c
index 858df1f89f66..8891e928930e 100644
--- a/drivers/gpu/drm/vkms/vkms_writeback.c
+++ b/drivers/gpu/drm/vkms/vkms_writeback.c
@@ -118,7 +118,8 @@ static void vkms_wb_cleanup_job(struct drm_writeback_connector *connector,
 
 	drm_framebuffer_put(vkmsjob->wb_frame_info.fb);
 
-	vkms_set_composer(vkms_output, false);
+	if (vkmsjob->composer_wb_holds)
+		vkms_composer_put(vkms_output);
 	kfree(vkmsjob);
 }
 
@@ -141,11 +142,11 @@ static void vkms_wb_atomic_commit(struct drm_connector *conn,
 	if (!conn_state)
 		return;
 
-	vkms_set_composer(output, true);
-
 	active_wb = conn_state->writeback_job->priv;
 	wb_frame_info = &active_wb->wb_frame_info;
 
+	active_wb->composer_wb_holds = !vkms_composer_get(output);
+
 	spin_lock_irq(&output->composer_lock);
 	crtc_state->active_writeback = active_wb;
 	crtc_state->wb_pending = true;

-- 
2.56.1

