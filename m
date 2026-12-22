Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962378;
	b=opmkfRBJYWkjCi8P/XwWXUsaKw3H712kikY5VtZIxFbmIYw3N3pieLuLLF1WrSSJV/cm
	 GKhip7VdneNVdZoCIhl7O8CjFQ45LWWLp7o/9NzYdPV5OZVor7DQrFvFZBGqbBixuju6v
	 +tVI63zadKrF1moca6DbvUx119lsn+BP9UITjtvoFCcowg06WFC6Q9C3CsCCpe4UlEJuu
	 ifuzdkt7UUTRMtxnxWJcjcp75uGbRzVU5FIVqglq+erJ1NpZgIgZIWBTGAFjpz+oTMvuf
	 EafDPiIyxwrVTyOS9rn3OJYc6Z3S8Sn9gUzpUDHqUNiipnnB008h8O+9RbQ7WPYzhBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PfxmD4P9dRMuoxpYfZnPKFJgVOhPkh7ndfUG/7Z0PHc=;
	b=x43lGLQq4LbxwwEDmlZjb9BVNTEDFxFWgq5KuuwqLsUYFnKIFgiOj77/8ZIBeqeGFwj8
	 hoYIVbufCPkr4w4rWTSZJtuI8ZsV4XekFg2qvdVxGe39aVejKZmHdH/97VZVWAFuD1uYR
	 BYLUEMRBDlVcIjM80jLol7HQ3Ald+0htfz49jrZuq+R1XdR9+em15Y1bsJhdr/mlSPgsT
	 0EkVxWRePRDS7AoGBI3MNlSA+7BkAfLxctoV7iC+Qh11o+t/L/OlaZpeXdVLpGYIdR0ec
	 vuWk6ZqDmtze9Cas8DFMHSa3OUPKLQuS8cHh065ZNGfNjYogZ6Fm4MK8WrezZu92mpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Kd9WUqV/";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE00606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE00606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kd9WUqV/
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-95270c9b52eso96449985a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962376; x=1798567176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PfxmD4P9dRMuoxpYfZnPKFJgVOhPkh7ndfUG/7Z0PHc=;
        b=Kd9WUqV/0I7ATPw5AbxYdw5IcpL5xFCMSzPfvS5gPRrHVA+FBoBo8RMXSoVl3tjT03
         uYEDxCe3PcNH26nj5w95dTFQp6+VCiXGLbwieFdDbhEW+KJXDeMVra7eqddz1GkU2y1u
         1iElCs5wFNaVJM6ItvX6Xs19FkShXyZW9qpHVmdQ6/fmR15EUTSsV7+7cxPCmj6lfu3v
         TLYKvGoxFPpLibZfKSd9h1vFFG9vq15zAP5S2bXZHFrr/CMCjAd6I+0WG2JNSnaRSgJw
         SnJ7brg8T6ywrJobuxl8qSN6Xx5R0wLt1IcWwhbdAkx721zzHPRixvSIpqqdc0UdCh91
         a47g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962376; x=1798567176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfxmD4P9dRMuoxpYfZnPKFJgVOhPkh7ndfUG/7Z0PHc=;
        b=sN6nj+ROpQayo3vsm+WwXrlAfauL9359dV5BlQE8QP7+/6A9xJPxXcbAg7RAKydARc
         /o0TtmTgsF+ubZjeoM2uwJ7mef8SLQ+w41SQqoaHO/B8i9AOSNseKbcKxy2WzdvVsgXQ
         8jJU9jYWRdOyYfsCIYR/HUhJwELXg9OdE0aYMDfiaht7jNwL3Vg+cbLK0xlgBsZzQNtw
         TiIHvgXIFBhvQCA6luob9NO6Q+V3RHPORw7XhbLksz2f6f+oZPq+FS4CTxvnLHgHKZwx
         UnG1SZnsc4KhcLRxbfPGD9OSGhBNqYndt5unOTi455tPPBzHlzk1a3iXPBiXxMuYUkWi
         LgUQ==
X-Forwarded-Encrypted: i=1; AL+hErGKQYMABL7EXatlXHWhp4S6RHDPpzaixW8Q1KzIqTUreg5HBzo+Cd76RoVxQTzAt174R+xz/4g0falTT4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7OMEVr0Z5yh0CxWAvmXsHK7HEh9lMH5vyyj0hBJ5i+XrBS5Bn
	IOFzTAMGL80XfoVgvcZYj23cxLX7YrgUYkQC25qwNGXDVLa+auMx7qWk
X-Gm-Gg: AZFdTZdNdfnULSuPN5jnRuSH7aRhRcGds7jyY6RfELbdy0EYLvZwNgdXZQl7mdAzIi9
	NaaVLmjcDVTO9aMm7Xbe7ktifXIibqXtN7H2oJdrS6ekDvUHzH2QwPYMFho3I+kxzdE3itQkKQP
	ef4ECZVwqMBf6q6NBTWKJBhKtp1I1i0X6iglwPH8LUt923YCaW3HS/c7DzPBxkP6no3C4Jd6LiL
	D7DWWRQ6Acx9jVFy68BszsFWOV6fUR06ak2UxOkfZZH6f3fcJI4zPp0aRGIkpba7x3A3/TpU5Sj
	+i+9rSOL3TYb+nJIWNrM3HFEeSc1X4cmum0FIqIGtACs6t/4aXTZGB+RpvPAr1oRXgu8d0QBWwt
	rRDpzNKNloB7qUbYhUHCvvwEgm1uHDUt46GtM/eguXli3/nxKhsHMOIsyuKGy7SW6G/9tZBiaYc
	VnMselULvRhUpfG1DKd+6byImJxZxL6SrJ7ePj2fsX+veMrcT6QAiK9bOztA/1Y/cljtFGlXnma
	1fh8Ig5AurqcSD5PJG6/eMZGuf4sTy1KRJfGPxLAbJZSxl4LAp6zXwdC2ottWR3YEe/ZWlMAL0k
	ynbuZegmX0mB7OCWomWclVYyegqfTMvAdauOP8aXYJFliTIFFweLJ1Gal+NcWi80ciD9un0Itxm
	G+XndeVPipRsDEMWNBUcM+VlzY/C3dDw/T2RGRWCFUfMagxtWk73MV2juKOaAVenjyls=
X-Received: by 2002:a05:620a:290d:b0:94c:9b36:73db with SMTP id af79cd13be357-9562a7bdda8mr517967885a.29.1797962376455;
        Tue, 22 Dec 2026 09:59:36 -0800 (PST)
Received: from localhost.localdomain (c-69-141-67-19.hsd1.nj.comcast.net. [69.141.67.19])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm848433185a.6.2026.12.22.09.59.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:59:35 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org,
	ssaha2000@gmail.com,
	oaroraetimis@gmail.com,
	hamohammed.sa@gmail.com,
	simona@ffwll.ch,
	melissa.srw@gmail.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipreaditya@gmail.com
Subject: [PATCH v3] drm/vkms: Keep composition enabled for concurrent users
Date: Tue, 22 Dec 2026 12:59:26 -0500
Message-ID: <20261222175926.99863-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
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

CRC capture and writeback share a single composer_enabled flag. When
writeback cleanup clears the flag during CRC capture, the composer
stops producing samples and reads from the CRC data file stall.

Writeback alone can trigger the same bug. DRM signals a job's fence
before scheduling cleanup. Even if userspace waits for that fence,
the next job can enable composition before the first job's cleanup
disables it. Userspace can then time out waiting for the second fence.

Count composer users under the output lock and check the count under
the same lock in the vblank callback. Hold one vblank reference from
the first user until the last user leaves. If two users race to start
composition, drop the extra vblank reference.

Track whether each writeback job acquired a composer reference so
cleanup of a prepared but uncommitted job cannot drop another user's
reference. Propagate errors when starting CRC capture, which can race
with CRTC disable. Warn if acquiring the reference for writeback fails
since the atomic helpers enable the CRTC before issuing writeback.

Fixes: dbd9d80c1b2e ("drm/vkms: Add support for writeback")
Link: https://lore.kernel.org/r/c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com/
Tested-by: Sidharth Saha <ssaha2000@gmail.com>
Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>
---
Changes in v3
- Rebase onto drm-misc-next at 0e00e8557a1b. Only the surrounding
  context changed, including the gamma LUT comments in vkms_drv.h.
- Describe the writeback-only failure reported by Sidharth Saha
  and carry forward his Tested-by for v2.

Validation on ARM64 QEMU with one and two CPUs, KASAN and lockdep

With the IGT v4 series [1], writeback-preserves-crc timed out on the
unpatched kernel and passed with this change on both CPU counts.

Running writeback-fb-id followed by writeback-check-output in the
same process hit a fence timeout in one of three two-CPU runs on the
unpatched kernel. All six runs passed with this change, as did all
six with the proposed VKMS initialization changes [2] also applied.

With unmodified IGT at 45b7aef25, the one-CPU runs showed framebuffer
checksum mismatches both with and without this change. The first
patch in [1] waits for writeback before reusing the framebuffer.

VKMS unloaded successfully after writeback-fb-id in 20 cycles with
this change and 20 more with [2] applied. No KASAN or lockdep reports
were observed.

v2 https://lore.kernel.org/r/20261129210542.53757-1-tipreaditya@gmail.com/
[1] https://lore.kernel.org/r/20261129180700.89278-1-tipreaditya@gmail.com/
[2] https://lore.kernel.org/r/20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com/

 Documentation/gpu/vkms.rst            |  5 ---
 drivers/gpu/drm/vkms/vkms_composer.c  | 47 ++++++++++++++++++++++-----
 drivers/gpu/drm/vkms/vkms_crtc.c      |  5 +--
 drivers/gpu/drm/vkms/vkms_drv.h       |  9 ++---
 drivers/gpu/drm/vkms/vkms_writeback.c |  9 +++--
 5 files changed, 52 insertions(+), 23 deletions(-)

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
index 6ef98984183d..37fd435abe4a 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -827,19 +827,44 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *src_name,
 	return 0;
 }
 
-void vkms_set_composer(struct vkms_output *out, bool enabled)
+int vkms_composer_get(struct vkms_output *out)
 {
-	bool old_enabled;
+	bool already_enabled;
+	int ret;
 
-	if (enabled)
-		drm_crtc_vblank_get(&out->crtc);
+	spin_lock_irq(&out->lock);
+	if (out->composer_users) {
+		out->composer_users++;
+		spin_unlock_irq(&out->lock);
+		return 0;
+	}
+	spin_unlock_irq(&out->lock);
+
+	ret = drm_crtc_vblank_get(&out->crtc);
+	if (ret)
+		return ret;
+
+	spin_lock_irq(&out->lock);
+	already_enabled = out->composer_users != 0;
+	out->composer_users++;
+	spin_unlock_irq(&out->lock);
+
+	/* Another user may have enabled composition while we got vblank. */
+	if (already_enabled)
+		drm_crtc_vblank_put(&out->crtc);
+
+	return 0;
+}
+
+void vkms_composer_put(struct vkms_output *out)
+{
+	bool last_user;
 
 	spin_lock_irq(&out->lock);
-	old_enabled = out->composer_enabled;
-	out->composer_enabled = enabled;
+	last_user = --out->composer_users == 0;
 	spin_unlock_irq(&out->lock);
 
-	if (old_enabled)
+	if (last_user)
 		drm_crtc_vblank_put(&out->crtc);
 }
 
@@ -850,8 +875,12 @@ int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
 	int ret = 0;
 
 	ret = vkms_crc_parse_source(src_name, &enabled);
+	if (ret)
+		return ret;
 
-	vkms_set_composer(out, enabled);
+	if (enabled)
+		return vkms_composer_get(out);
 
-	return ret;
+	vkms_composer_put(out);
+	return 0;
 }
diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c4..10f954eef499 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -18,7 +18,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 {
 	struct vkms_output *output = drm_crtc_to_vkms_output(crtc);
 	struct vkms_crtc_state *state;
-	bool ret, fence_cookie;
+	bool ret, fence_cookie, composer_enabled;
 
 	fence_cookie = dma_fence_begin_signalling();
 
@@ -28,9 +28,10 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 		DRM_ERROR("vkms failure on handling vblank");
 
 	state = output->composer_state;
+	composer_enabled = output->composer_users != 0;
 	spin_unlock(&output->lock);
 
-	if (state && output->composer_enabled) {
+	if (state && composer_enabled) {
 		u64 frame = drm_crtc_accurate_vblank_count(crtc);
 
 		/* update frame_start only if a queued vkms_composer_worker()
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 2df905159abd..643f352a5bdc 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -89,6 +89,7 @@ struct vkms_writeback_job {
 	struct iosys_map data[DRM_FORMAT_MAX_PLANES];
 	struct vkms_frame_info wb_frame_info;
 	pixel_write_t pixel_write;
+	bool composer_ref;
 };
 
 /**
@@ -218,8 +219,7 @@ struct vkms_crtc_state {
  *	       vblank timestamps
  * @composer_workq: Ordered workqueue for @composer_state.composer_work.
  * @lock: Lock used to protect concurrent access to the composer
- * @composer_enabled: Protected by @lock, true when the VKMS composer is active (crc needed or
- *		      writeback)
+ * @composer_users: Protected by @lock, number of CRC capture and writeback users
  * @composer_state: Protected by @lock, current state of this VKMS output
  * @composer_lock: Lock used internally to protect @composer_state members
  * @gamma_lut_table: Precomputed gamma LUT indexed by the 16-bit channel value. Allocated
@@ -234,7 +234,7 @@ struct vkms_output {
 	struct workqueue_struct *composer_workq;
 	spinlock_t lock;
 
-	bool composer_enabled;
+	unsigned int composer_users;
 	struct vkms_crtc_state *composer_state;
 
 	spinlock_t composer_lock;
@@ -329,7 +329,8 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *source_name,
 
 /* Composer Support */
 void vkms_composer_worker(struct work_struct *work);
-void vkms_set_composer(struct vkms_output *out, bool enabled);
+int vkms_composer_get(struct vkms_output *out);
+void vkms_composer_put(struct vkms_output *out);
 void vkms_writeback_row(struct vkms_writeback_job *wb, const struct line_buffer *src_buffer, int y);
 
 /* Writeback */
diff --git a/drivers/gpu/drm/vkms/vkms_writeback.c b/drivers/gpu/drm/vkms/vkms_writeback.c
index 8e0218ac9cce..d99506fc817a 100644
--- a/drivers/gpu/drm/vkms/vkms_writeback.c
+++ b/drivers/gpu/drm/vkms/vkms_writeback.c
@@ -122,7 +122,9 @@ static void vkms_wb_cleanup_job(struct drm_connector *connector,
 
 	drm_framebuffer_put(vkmsjob->wb_frame_info.fb);
 
-	vkms_set_composer(vkms_output, false);
+	/* Prepared jobs can be cleaned up without ever being committed. */
+	if (vkmsjob->composer_ref)
+		vkms_composer_put(vkms_output);
 	kfree(vkmsjob);
 }
 
@@ -144,9 +146,10 @@ static void vkms_wb_atomic_commit(struct drm_connector *conn,
 	if (!conn_state)
 		return;
 
-	vkms_set_composer(output, true);
-
 	active_wb = conn_state->writeback_job->priv;
+	/* The commit helper enables the CRTC before issuing writeback. */
+	active_wb->composer_ref = !vkms_composer_get(output);
+	drm_WARN_ON_ONCE(conn->dev, !active_wb->composer_ref);
 	wb_frame_info = &active_wb->wb_frame_info;
 
 	spin_lock_irq(&output->composer_lock);

base-commit: 0e00e8557a1ba29cb5905808253fe1d594ab7964
