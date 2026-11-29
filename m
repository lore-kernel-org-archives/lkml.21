Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986354;
	b=VthgoJTa9njoOn7Eznh97q9rrvQTlDa5AJHK4MGB/nDeKtZmQh/WawFVeoN/mSOC5GBg
	 8UeBZJiHM59R4hGvRXlM4iNLpM4YU1KobT8/KEyiZAGtRmJloB+BKr9MUIAUowjAoAlCK
	 2+EJugFdNhi0LfxfLrllrHtXZ4UBB9Lye1ITVcmwWPwFQZpUFHHwUGn2P7XHvkIWxQm57
	 kjp0IfPBuy0msUnxQaskadFPU1AUdB5OnvYLvbpPLE/h8HAFNWjj7Hje6GWCYV5DhYI4h
	 7ylvrLM8RY/A4+I6UQ1j/ReJ/oVJN69UNP3z3E7XrGfimuA9QDkuRyhrhbOnYk755TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zrTvKCW3cYxQZq9g3kgf8QjaOKjbaLJA8UYrhrmPDAs=;
	b=xdD1h62MYVNvYDjKdO47Z2wZpsltobb3JOooZpt3GIuCpzoB/dQeex88hSh7hXWyduEY
	 5rim8Jlyp5LUS3lBmtfmvlUBmZQmr2N79UF+zYFxesZRjZHSgIhwpaYCLz+3zSK4PaIGl
	 IIZRR5DiepCXLir3E5T0Sw0I2xkQEU3CTS1q0FrbWG6HtK8dxFYqSRTbWoaiykMa8CSgx
	 xdQfINgf7SJncdpUbFdpXFm8098CGR8aTWPIL4JS5MTQehHwAiYYESxKs1WQw4PODxP6d
	 ccCbCceA2WLM2YgD+Z3WA0bZClgY3t08URDL4d+efs46KhwTPMskix5cl3E7uMF/YuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MG7rK8Ci;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322C9606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 322C9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MG7rK8Ci
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4d02cee5554so815327fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795986352; x=1796591152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrTvKCW3cYxQZq9g3kgf8QjaOKjbaLJA8UYrhrmPDAs=;
        b=MG7rK8Cixrz72jeGMuXGBK80DDs9S/UEd4MDIS/Z4xYp+FPy2/mrd+9SE1AkNep6iX
         W4Ncy83JRcfn6vFzFqZ1gs8ZAhGV21XPfoWvrAc6zvwavY+QObNLjqzm7BCt1SjcMD6x
         QY5Dv53OEsDd2CxsLWCWOXmjD9ZLxtNWQ4jEq+Krsbqm148U33aYbXFLvMnF593FVHFL
         vqqxP+mbe8+n7hY+Q/bFN0zRrcBaEh4s4LpFlGhxbZ1MKuSjfW6iuvycZKnYLEcqPn0A
         54G0i4ufbrkVhpTWJKRgzTIPX9HBr2zGx7ubfBknQQgq3nJrR8EtUAEMk77o/hPcaACw
         vDWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795986352; x=1796591152;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrTvKCW3cYxQZq9g3kgf8QjaOKjbaLJA8UYrhrmPDAs=;
        b=RAqmz6+qsQN6hDQJVlyYMhIBBPk1kdvgmjYs1nd/g+WBoVAJp/FkqHxYC/4XA3+l3a
         Wir0Y7xLcXuTLNMr99RLGVAK8Yt/f8ApTIhG/9MJ8iaidLNc3knSnN7HXamIqLBvNerQ
         o7s/Z6TNLlFTKMfbbYSK/lXUZd4o/cUJimGJS8qk1OghrPx0IQ5sVfjLRmXejKMQ584a
         nMGC07VsVUEztjlWBsGos0/ICz7DBvjqcqVFR4X9FIpbQgm4ftn+j2Gfs7vGZCX1w7vd
         WVyEuuPya70atdWqkyW+KLzanxzgSAZLKoUMIy/kgZysBQkis9OM1GqwoarO2NKgncGz
         HGVw==
X-Forwarded-Encrypted: i=1; AL+hErGJ5byNfA+BD+SLQqt8azC+o4SYRXE0wV1HA1eA8nHtaLO04JPq9wUQ7Qv8KDkAoE5GfVjeFD21dWIMNo4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EvM5Ihq1N2ZQIHlOjJABDoNlXUYPiwnKyNt50rOZ+yiZXwIQ9
	i3Pt1xRusqjBmIJUyAPRFoCz0Qec4AnpeqGVVrMuDrFFVZV2IEGNW72y
X-Gm-Gg: AZFdTZcdDYHErV38fupNj1Nzvs+/SfnCYrZeprnaztpJ6LpaD/DLA0C6Z3JL5Wp1rk+
	QznJMqTjZChQc1bClSsqbMpJ2X4xPH0iS5HC0ix20FNE79bhh73DP7EAELNZv50HxlMKbLQVfzi
	MMZ7/lX2YxvJte7xWSMAg1bGWucriKuUIlTBCfIbpksDIcukGoc0z6GaWWohsc8xkSHLuGoryXX
	qlXSWYuAmWdK8PCqoP4GmW4QzjTR5lFGKwOCUKxFCfnoCrO4ZsQxpFUI4N8E/wG2KLg3zofyUJ3
	OjJs6vpiFnBZ74wJ5mSLlU5qF19KrIx4HarxdyDLUpAJkPe+a6nipZRkNrAP6sExNJD3+hGNZZ1
	Hp6fwE3LORFTJza7JRe/Q7Q5rxRmHpkVfBT1YAOGhF/cdp0YOsNBItWy8thQCkpOtUKtKBtaOnX
	PNHCK/5cvPKlpMhSqCI85VxrwAqNdWRE4uSH+A5CKr/FxsvrLA5Qh7SQNvnljmE8mM1LwN5C5W7
	31u8/2PR8tB3dEbfuTvDjLBRTSqMIj5Uiu59C1mZs+EIcSnu2ap5JDMLcgtMOBj6MgiDoL5DGTW
	otYls537UVpFu8TgZ4ubKHnJ1rlYbkCn5iOuAcSv9xSpEHyXpsyTXeW67aKZaXpfbV4y34+f7l5
	kWFfLRRai+g/F2IK+tWzbRqWOSxEZS8w=
X-Received: by 2002:a05:6870:b155:b0:4bf:1877:9efc with SMTP id 586e51a60fabf-4bf1877c3b8mr26583952fac.41.1795986351803;
        Sun, 29 Nov 2026 13:05:51 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm25988993fac.8.2026.11.29.13.05.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 13:05:51 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org,
	oaroraetimis@gmail.com,
	hamohammed.sa@gmail.com,
	simona@ffwll.ch,
	melissa.srw@gmail.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipreaditya@gmail.com
Subject: [PATCH v2] drm/vkms: Keep composition enabled for concurrent users
Date: Sun, 29 Nov 2026 16:05:42 -0500
Message-ID: <20261129210542.53757-1-tipreaditya@gmail.com>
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

CRC capture and writeback share composer_enabled. Cleaning up a writeback
clears this flag even when CRC capture is still active. The composer then
stops producing CRC samples while the CRC data file remains open. Cleanup
of a prepared but uncommitted writeback can also disable composition for
another user.

Replace the shared boolean with a user count protected by the output lock.
Hold one vblank reference for the combined lifetime of all composer users,
refunding redundant references when concurrent first users race. Track
whether each writeback job acquired a composer reference so its cleanup
only releases a reference it owns. Read the user count under the output
lock in the vblank callback and remove the resolved documentation TODO.

The atomic helpers enable the CRTC before issuing writeback, so warn if
acquiring the writeback reference unexpectedly fails. Opening the CRC
data file can race with a CRTC disable, so return any error from
acquiring its composer reference.

The IGT kms_writeback@writeback-preserves-crc regression times out reading
CRCs on unmodified mainline and passes with this change on ARM64 QEMU
with one and two CPUs. Four existing writeback subtests pass on both
kernels. IGT skips the two XRGB2101010 subtests because the format is
unsupported.

Fixes: dbd9d80c1b2e ("drm/vkms: Add support for writeback")
Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>
---
Changes in v2:
- Remove the manual fence-error and job-cleanup branch from the writeback
  commit hook. DRM enables the CRTC and makes vblank available before
  dispatching writeback. Record a successful get for job cleanup and warn
  if this invariant fails. Keep CRC-open error propagation (Oarora Etimis).
- Retest the IGT v4 standalone regression and writeback suite with one and
  two CPUs on ARM64 QEMU/HVF, with lockdep and atomic-sleep checks enabled.
  Baseline and v2 use mainline ca20d5a011d3 and the same configuration.
  The focused VKMS W=1 build is clean.

Original submission:
https://lore.kernel.org/r/20261025194727.89093-1-tipreaditya@gmail.com/
Review:
https://lore.kernel.org/r/9cd4ada9-00e1-4032-84a4-7ccd12b54f35@gmail.com/
IGT regression:
https://lore.kernel.org/r/20261129180700.89278-1-tipreaditya@gmail.com/

 Documentation/gpu/vkms.rst            |  5 ---
 drivers/gpu/drm/vkms/vkms_composer.c  | 47 ++++++++++++++++++++++-----
 drivers/gpu/drm/vkms/vkms_crtc.c      |  5 +--
 drivers/gpu/drm/vkms/vkms_drv.h       |  9 ++---
 drivers/gpu/drm/vkms/vkms_writeback.c |  9 +++--
 5 files changed, 52 insertions(+), 23 deletions(-)

diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
index 1e79e62a6bc4c478299e38325688cdacba1850ba..fe7dc8def44a95071c033e66f9790946738c56da 100644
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
index 0fc915a954badb04792b0ce180ec95a5242a71e9..5860e86e66b69dcddc54a870a7f84ead9dfce418 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -711,19 +711,44 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *src_name,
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
 
 	spin_lock_irq(&out->lock);
-	old_enabled = out->composer_enabled;
-	out->composer_enabled = enabled;
+	already_enabled = out->composer_users != 0;
+	out->composer_users++;
 	spin_unlock_irq(&out->lock);
 
-	if (old_enabled)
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
+
+	spin_lock_irq(&out->lock);
+	last_user = --out->composer_users == 0;
+	spin_unlock_irq(&out->lock);
+
+	if (last_user)
 		drm_crtc_vblank_put(&out->crtc);
 }
 
@@ -734,8 +759,12 @@ int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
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
index fe17f49305a9e30ba1229fefb1d3d26ebea95d2d..69ec6b14a864382566a15a47c6b7037b30e21f12 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -17,7 +17,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 {
 	struct vkms_output *output = drm_crtc_to_vkms_output(crtc);
 	struct vkms_crtc_state *state;
-	bool ret, fence_cookie;
+	bool ret, fence_cookie, composer_enabled;
 
 	fence_cookie = dma_fence_begin_signalling();
 
@@ -27,9 +27,10 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 		DRM_ERROR("vkms failure on handling vblank");
 
 	state = output->composer_state;
+	composer_enabled = output->composer_users != 0;
 	spin_unlock(&output->lock);
 
-	if (state && output->composer_enabled) {
+	if (state && composer_enabled) {
 		u64 frame = drm_crtc_accurate_vblank_count(crtc);
 
 		/* update frame_start only if a queued vkms_composer_worker()
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 381483aa4fb05c240b2a2fc5f328241ed23f6648..4919d8036668256e38423a081a651702304904a8 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -89,6 +89,7 @@ struct vkms_writeback_job {
 	struct iosys_map data[DRM_FORMAT_MAX_PLANES];
 	struct vkms_frame_info wb_frame_info;
 	pixel_write_t pixel_write;
+	bool composer_ref;
 };
 
 /**
@@ -210,8 +211,7 @@ struct vkms_crtc_state {
  *	       vblank timestamps
  * @composer_workq: Ordered workqueue for @composer_state.composer_work.
  * @lock: Lock used to protect concurrent access to the composer
- * @composer_enabled: Protected by @lock, true when the VKMS composer is active (crc needed or
- *		      writeback)
+ * @composer_users: Protected by @lock, number of CRC capture and writeback users
  * @composer_state: Protected by @lock, current state of this VKMS output
  * @composer_lock: Lock used internally to protect @composer_state members
  */
@@ -222,7 +222,7 @@ struct vkms_output {
 	struct workqueue_struct *composer_workq;
 	spinlock_t lock;
 
-	bool composer_enabled;
+	unsigned int composer_users;
 	struct vkms_crtc_state *composer_state;
 
 	spinlock_t composer_lock;
@@ -317,7 +317,8 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *source_name,
 
 /* Composer Support */
 void vkms_composer_worker(struct work_struct *work);
-void vkms_set_composer(struct vkms_output *out, bool enabled);
+int vkms_composer_get(struct vkms_output *out);
+void vkms_composer_put(struct vkms_output *out);
 void vkms_writeback_row(struct vkms_writeback_job *wb, const struct line_buffer *src_buffer, int y);
 
 /* Writeback */
diff --git a/drivers/gpu/drm/vkms/vkms_writeback.c b/drivers/gpu/drm/vkms/vkms_writeback.c
index ecf29a2c0c8e0b3348df43296c1453307f308b11..ea02675be635823dd29a86727097d1b89c1e9d80 100644
--- a/drivers/gpu/drm/vkms/vkms_writeback.c
+++ b/drivers/gpu/drm/vkms/vkms_writeback.c
@@ -118,7 +118,9 @@ static void vkms_wb_cleanup_job(struct drm_writeback_connector *connector,
 
 	drm_framebuffer_put(vkmsjob->wb_frame_info.fb);
 
-	vkms_set_composer(vkms_output, false);
+	/* Prepared jobs can be cleaned up without ever being committed. */
+	if (vkmsjob->composer_ref)
+		vkms_composer_put(vkms_output);
 	kfree(vkmsjob);
 }
 
@@ -141,9 +143,10 @@ static void vkms_wb_atomic_commit(struct drm_connector *conn,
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

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a

-- 
2.50.1 (Apple Git-155)

