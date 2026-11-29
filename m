Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977710;
	b=u7HErn5/CmutB+8Pz3ibhbvHEwXJodrkKS8+CA6ZeYDajARWPMWyXopHo6bfR4T2WiUb
	 5Lkdlg4hwV5nOFYhsX3XdCyTyqRYZsBNNRo/MQaFizwnUK+ZILRTAKv1Bk4q/iR7eYDHt
	 C9S7so5vUvQ9WLBVlwzsZOJOFkeqXsFRkxN+yZ08F2VA0FvYNV8K0JKKCXlriKw2lSX1T
	 LhVhIUWaakmhXuAI1jDKayipgAcoIpQNAPdKqxnun4aWEbCH4/vlUYAl2pvpkXHhw+Far
	 815bz/MzU5h17eXUttdMcWP9rNY+uv38YM9HMxvr4MZeBnEt/0zUE83tYyCzz42qAZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0FWnnfnaVde/Fv7mKzqndoQGLgBJmw7Qa5RO5vl4J+0=;
	b=aLbL5Mofz8J7gq9P0xRdDd9NgP1uWH+8Q7xFuuyktXSwOgkIDofHAecLUIsJctV8SUXC
	 2XWSRe2lVdvUepYfp8KJ6RSM+ppSxHXREiOjz71Inn+5nyfXlmYjMtvA4F0gnQ7HuuK0V
	 gJCd7x0VvuNsr7I7ABdBlChMUcnSYZu7o4/7JprHH9RjppWr14qB7OxdoH8GxzZwaRZps
	 sAa/+VW1IYHgeRftPXQNZbBeGxB+O2SqkFDXAuCWKiyzUE3LUWlzV2ITjvxaU8jdmpRNU
	 O3ScqCH8+gAkGtQBC4oZ2umRTyioblJSVHvmnMPcME94fFx/kyUjOEyZTvTCup4TvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxHRvtWQ;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADB9606A69B
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADB9606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxHRvtWQ
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862b98b2e47so3795356a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795977707; x=1796582507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0FWnnfnaVde/Fv7mKzqndoQGLgBJmw7Qa5RO5vl4J+0=;
        b=wxHRvtWQHS1S8VJvsk0v3nd8Eb6WSTRrXDVrYxczYvsMmSQvo4+dIilP1s0E+weHHN
         C0U1aCFAgVxtNWpNvbyrBVvU0ndQ2/H1Zm7PG9NesAa0GUB7v62Ypu964XEeFXH2NP7k
         ffeEtGkOv8OwiSjWml/UbAkjQ1mOI6u/jJBhPEwflyZdfZJGXxgCx8pWWuYqj0jbIT3w
         G4gwOhwRWfZJqKe31VKMODMb1LwhLwzHwaV6ncXdsBaaVmajlrQ8uIM+5603BdqyqKRG
         WFDhM+bH/S5MPaushw20iwapX5Exq00Y8iaXv55dHSPsM87/7jJWSNIDmufG/C+03K0f
         MCeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977707; x=1796582507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0FWnnfnaVde/Fv7mKzqndoQGLgBJmw7Qa5RO5vl4J+0=;
        b=OZe2REDvBONLrs40Ey/EUDRuDmBmC5UasmF1zMl42df3jmI/4LWxztA2TXvfJ8lK+b
         SrTyYI/Iyv6EYhwTI+ZRDLpPvEIQCGRDY+VH9ZJJQ8wf2DmFRsyg6vv/I69xND43FrU0
         fCo1blCG9u4ovbIrwzhHm5AS2CE+lPqby5NYJOjr5CNjPn2R/vKwZdvbgqyiMnd9McIB
         2A3Xjn+bE16KEzvzh7QYpUWPkAowKaU2YG0jAQuzhoYU9GIUgwGq5gR9neb7lM0BpGdN
         RGgv2t9HksgiFMtahuzdPQvheIJhZ9749+1+UY7NMcfrStodwPNAQY5UN6OG2LmqbUSe
         G5ng==
X-Forwarded-Encrypted: i=1; AL+hErEwsrW5hu/yhIwTxNIW7kqNbgSEvFjU4HkwZtPqwxxaDw9mCVAvb6zjhmjWnNwJtVwb9kwMbBxLkUxvwNM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qWWvOIbtndykJTEC0AJNp9enhc55Z9YgS+3XHxc+gW3CPxAnH
	JKQnbwDrkFGmOBw7Sso3xcRXqvsqJ6aTo4fijyXqJLx68IY3YMqNgUTI
X-Gm-Gg: AZFdTZeSvyFTO4isj5w9b56QW+d9lm6qyuMCbx0WQLrw9PiJvXyQimOTwdQXI7WEpg6
	lip+/Ws0TE6ocdqTejIlanxPEcKwCDE8MY2XcdJ3lfjgqMr4PBJQ1SEe8gtOec4l2t9HqqwLLws
	norsgOeSneHR3817Avpv+5qwBtWIGXDTomwP3vpc2cRZKlvZ3b7XOlpLEJhCz/vgmVSHjj9HZXV
	HYWoiQ4R7AftM+DL3ARkrQ9XItdKs7I+e9o0Gdb5JOa1RZEHNQhtOm3tPijh9+E14TxronDyu2D
	8in0PpX2FKZaRchIHDo5bVtvyjER9dLjIqN2f5MpwG2yV5A2B2+5gUj8Zq8iOTpYTI/3pD2As6F
	0m5vMD8Rb3O2eFtbbkUnECdrx8DtbWvUWQotAA+fPuSrvBAJiZTadrW5oHK5SC7IXDJ/bCKYpCp
	Z2rWzo0DT7ZsqtwayFwTQjGmPndaIMBPWiph34+2RupsLLBSuhmiRWlSLGOnzEZluGNtfNnF6nt
	ySX/3SzrlKFcvKMYX8WCffXgKU0hZG/IZ90AqwOR25bz9ZR6toJm7EAibphYKn6udWNFQ2UMTsU
	M2dJmUgqy69xc8zhZ4AR2aGZe2hTD68fQ8+SFHtPaOJUZgxqN+fEw7fPUYFsqLdySoJ2Rd348DG
	u9szh2OYwMe0=
X-Received: by 2002:a05:6808:6d92:b0:574:93c0:5aea with SMTP id 5614622812f47-57a0c6c050dmr28385344b6e.63.1795977706843;
        Sun, 29 Nov 2026 10:41:46 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35e5ab03sm22929710b6e.16.2026.11.29.10.41.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 10:41:46 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org,
	hamohammed.sa@gmail.com,
	simona@ffwll.ch,
	melissa.srw@gmail.com,
	oaroraetimis@gmail.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipreaditya@gmail.com
Subject: [PATCH RESEND] drm/vkms: Keep composition enabled for concurrent users
Date: Sun, 29 Nov 2026 13:41:41 -0500
Message-ID: <20261129184141.14809-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261025194727.89093-1-tipreaditya@gmail.com>
References: <20261025194727.89093-1-tipreaditya@gmail.com>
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

From: atipre <tipreaditya@gmail.com>

CRC capture and writeback share composer_enabled. Cleaning up a writeback
clears this flag even when CRC capture is still active. The composer then
stops producing CRC samples while the CRC data file remains open. Cleanup
of a prepared but uncommitted writeback can also disable composition for
another user.

Replace the shared boolean with a user count protected by the output lock.
Hold one vblank reference for the combined lifetime of all composer users,
refunding redundant references when concurrent first users race. Track
whether each writeback job acquired a composer reference so its cleanup
only releases a reference it owns. Propagate CRC acquisition errors and
signal a failed writeback's own fence before cleaning up the unqueued job.
Read the user count under the output lock in the vblank callback and remove
the resolved documentation TODO.

A local IGT kms_writeback@writeback-preserves-crc regression times out
reading CRCs on the unmodified kernel and passes with this change on ARM64
QEMU with one and two CPUs. All four existing applicable writeback subtests
also pass; two unsupported XRGB2101010 subtests skip on both kernels.

Fixes: dbd9d80c1b2e ("drm/vkms: Add support for writeback")
Signed-off-by: atipre <tipreaditya@gmail.com>
---
Resending the October 25 submission; no changes to the code or commit
message.

Retested on November 29 against mainline
ca20d5a011d35fc25e328fe31ac47f7aae557c5a (7.4-rc4), using the
posted IGT v4 series based on c9e2cc3119d9. Fresh baseline and patched
ARM64 kernels used the same configuration, with lockdep and atomic-sleep
checks enabled. With one and two CPUs in QEMU/HVF:
- The standalone regression times out reading CRCs on baseline and passes
  with the fix.
- The full writeback suite reproduces the same distinction; all four
  existing applicable subtests pass on both kernels. The two unsupported
  XRGB2101010 subtests skip on both.
- No kernel WARN, Oops, panic, or hung-task diagnostics were detected.

Both normal kernel builds and a focused W=1 VKMS build pass without
compiler warnings. An initial full-tree W=1 attempt stopped on existing
ARM64 syscall-table override-init diagnostics before applying the patch.

Original submission:
https://lore.kernel.org/dri-devel/20261025194727.89093-1-tipreaditya@gmail.com/

The accompanying IGT regression is now available as v4:
https://lore.kernel.org/dri-devel/20261129180700.89278-1-tipreaditya@gmail.com/

There is also an overlapping composer-user series:
https://lore.kernel.org/dri-devel/20261119-composer-v4-0-5973fc9296ee@gmail.com/
Please advise which implementation should move forward and how best to
coordinate.

 Documentation/gpu/vkms.rst            |  5 ---
 drivers/gpu/drm/vkms/vkms_composer.c  | 47 ++++++++++++++++++++++-----
 drivers/gpu/drm/vkms/vkms_crtc.c      |  5 +--
 drivers/gpu/drm/vkms/vkms_drv.h       |  9 ++---
 drivers/gpu/drm/vkms/vkms_writeback.c | 21 ++++++++++--
 5 files changed, 64 insertions(+), 23 deletions(-)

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
index 0fc915a954ba..5860e86e66b6 100644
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
index fe17f49305a9..69ec6b14a864 100644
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
index 381483aa4fb0..4919d8036668 100644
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
index ecf29a2c0c8e..584a71862aaf 100644
--- a/drivers/gpu/drm/vkms/vkms_writeback.c
+++ b/drivers/gpu/drm/vkms/vkms_writeback.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0+
 
+#include <linux/dma-fence.h>
 #include <linux/iosys-map.h>
 
 #include <drm/drm_atomic.h>
@@ -118,7 +119,9 @@ static void vkms_wb_cleanup_job(struct drm_writeback_connector *connector,
 
 	drm_framebuffer_put(vkmsjob->wb_frame_info.fb);
 
-	vkms_set_composer(vkms_output, false);
+	/* Prepared jobs can be cleaned up without ever being committed. */
+	if (vkmsjob->composer_ref)
+		vkms_composer_put(vkms_output);
 	kfree(vkmsjob);
 }
 
@@ -137,13 +140,25 @@ static void vkms_wb_atomic_commit(struct drm_connector *conn,
 	struct vkms_writeback_job *active_wb;
 	struct vkms_frame_info *wb_frame_info;
 	u32 wb_format = fb->format->format;
+	int ret;
 
 	if (!conn_state)
 		return;
 
-	vkms_set_composer(output, true);
-
 	active_wb = conn_state->writeback_job->priv;
+	ret = vkms_composer_get(output);
+	if (ret) {
+		struct drm_writeback_job *job = conn_state->writeback_job;
+
+		conn_state->writeback_job = NULL;
+		if (job->out_fence) {
+			dma_fence_set_error(job->out_fence, ret);
+			dma_fence_signal(job->out_fence);
+		}
+		drm_writeback_cleanup_job(job);
+		return;
+	}
+	active_wb->composer_ref = true;
 	wb_frame_info = &active_wb->wb_frame_info;
 
 	spin_lock_irq(&output->composer_lock);
-- 
2.50.1 (Apple Git-155)

