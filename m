Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970007;
	b=GMSZzv1vDPpxdlpUMZ3fvIqE8Ghmrw31+Y3T0ZMy89Wwfim/75coe6txz+foJMhQ2oqx
	 nvXSX2SQKKc50n5WhJ9cdq5aNGoc8lk+RBLlbHFFpV+s3ae0tPbRPxfS2mYOW6LNH1XCE
	 /Y3guFPO+QjvOr6jDwM2t1suw9jIl01NWX/UafxMhh84SL1TcS2pRdCyklbOKxDjfx7ua
	 HTYiuwPMW54qFE4aRUR9MnHs+owZJBuDgtBE3gCFJY2kXTA591w9lY4lK0z2XpCzu3qAk
	 aQRGLZ0P1ouJMqZKazAfytcV6mGMS14fbdHzfYUZEMdeuF3cVvpi6FZi2HCUrFQPTsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Wg4mCJn+Yd9GDxaxkrTFs8hynsrltNrLzkK2dGAX4Es=;
	b=Lho77ERr6OH0SysIZeQI9FDXk2MBKq8z4PEqmzQjBmbSTog4sc67XpUj8Ibi1wRx7YZn
	 b0XUF11LK0UErDexClgbsr6Tb8QNCwxhWRvS0kgGXJQ35ZLOl+pTmNCzG+vHms+zJTHL7
	 4ESvbAmiuuwMkj6bpRyqfnQ5qc2rOb/cVMGfWWErtEL9dGBJG4Ho+6973rM/7K4yKVFqQ
	 l07fw8gMzbCqQYIVCCd8FgvX3sc/R5/gOGsQkqZCHCpBULoCXYMnZFBuYQFeBVCL/TuTf
	 hlIstJZ4+ivsjZ1gRIOxLbR0rLtLO6okabqyOsokkniUNms/i6kwytcYNkFAmHVc32Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=c+IahPZW;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44594606A6B0
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44594606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=c+IahPZW
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so825454f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970006; x=1798574806; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wg4mCJn+Yd9GDxaxkrTFs8hynsrltNrLzkK2dGAX4Es=;
        b=c+IahPZW6A0LeAObg6QVrFRQP+WxElILtLn2zkPbGQDNGJLUl5EtveMBu7/ngwfvhL
         b/s3bmzoPi6vBbYDb8el1m5mNP1MzF4D6rIuLg76ESD+YyAs6+/ncLwkWPRIW2a2KQaU
         SpuiZpvQ6s7EUTfowx3CBa4KL0R1RU/0UGOP+MHd/ezgz6rypX0UlmpaScSfSYL3Co3K
         1MFaRFq+pBvTV00QXPWiaKlnKbJ+PjmxQ0QNbeCr/iqBxrC9jD0Cbr/KCqK6htX/3gkr
         EYLPVVmBLCRe1C3ifFKNS/LoYzNQ8uB2FXoJtoVcNTH8sINNKwUKq9SIXrt6HOmdFpEK
         XJuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970006; x=1798574806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wg4mCJn+Yd9GDxaxkrTFs8hynsrltNrLzkK2dGAX4Es=;
        b=MQC2l/0qeFG0tVzz1S+cNTq9Okj7V0mB+zVK0ad9JPuZSm/pFMQr/+3fO2YxlZ4MnB
         Fq7XCkd93e2aOS6ZkOumyOPKUeuD476HtSz+RMHGtGpK/Vz6B88eQI093n9qDoRLLpPN
         hdXor2C9OSD8NpY3Vbbrv+Q9ukp2b1Cbb0LABfTS2PWnZXTeGR3gLh1wzlsdQbCaxX9l
         QFE8Bc4ecQslDbryvR9baFGfnZD7ljV5xijGiK5qN5i/eIz8pDpiu/F7biveEVnJvgvR
         CVZbwfzKIDr89XSfGrP1rz1/TjLdU0XPuCTrWgnFN5OJdX07Ik9I+q+C6LXW0PMouthL
         pUow==
X-Forwarded-Encrypted: i=1; AL+hErHcPOJd7OT5khvf0OzWtlOWKqdLVHYdYE5nx6DXhaGLHsfiU3Uo9qQoIM85WuqgU+WXoqvzZrZjHDkm2UA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAlpfEn5iTsSy0WSYEAKKtg9CNmAxyOUgpYXFc8793FuMoZE+E
	fN1O/LtcEO4E5Xv+PYcg9m+Jampo5Th5Fo+6q0uvv9nIy4MthIl5lteKnmYXUH0cVmI=
X-Gm-Gg: AZFdTZcPVsVeaR0DbhHzTkas7UGTEOpS0YC5fBpK+C73AppzRcXEX0uI/e4BAnzSnX7
	oWlwGTe5IOFiv/De1FzQldcf+5iIH9o2sTC4lyXdK4QNipNZvGZUoK3+xAbVfb9O+hgwcHZbzoA
	8qA3TtmjSdnp7kaOLvLwBGNvStDAHqZqiTR3VE3HoANjPFQrMG6mbCWztFpOn4Qx9F5dmNPV8Bd
	rbdQaHmMMOxsjP0YraRTrabCrkYZwfht2O75rNvx8QSFIO0sAx/KEyX78kE1re1wEdV6WcCxAqe
	nuVyiKbLBh0GBNllQmSj+m4dEUoMK4aFof1JO3gUWhT2DvFe/oWOUKzdwI6bhZ6GJxh0plH52D/
	s9FYuIaPMOJ/nhDqDjFKHKWEUMvZMqZe6/VJlo8GNkLcr/+zLfOLrPcsZ+kGh5WoxvIH2c1MwJs
	V+Lf8wqc5hezKEe9the6K9t4C+7/kp3M6U03fFNKXSoFnL623Z4qxOr1WByfDBBncA6opAdO2zx
	vuKLq9e0v+BwT5I+fpQk5flutXB7Jv/SEnGec5TIOLD/rc+l3XdUxI4AuO8fDV5X6O7U9yOCqzf
	teOA5Xehx5cNSstF7MCeO+ooU1VAoyl8JSdXRK7QylMAeLq+RYZ8yb2Z/IFTbg7QQSxxMcPF
X-Received: by 2002:a05:6000:2311:b0:4f1:384d:e03c with SMTP id ffacd0b85a97d-4f1384de2a7mr4189331f8f.18.1797970005623;
        Tue, 22 Dec 2026 12:06:45 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:45 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:52 +0100
Subject: [PATCH 8/8] drm/meson: keep the old buffers on a flip timeout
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
Message-Id: <20261222-meson-flip-fixes-v1-8-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=5302;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=IvEM+fHTLfvWzvjK+u3QIVOA5BpnOxfYwXS70OxpZ88=;
 b=F5+XlExFNM8AkQlnYYWcoLAaswlQQgNlrWlQzRyWlfPhym6bwjZ1E/CKdFC3mCzCzALrtE95C
 b2d4doH28UfAAQkl62lWPulAFFR7F5MC54rq5k2pmYYD44JvfP+E7XH
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

I masked VENC_INTCTRL on VIM3 to simulate a lost vsync. The flip
timed out and subsequent flips returned -EBUSY. The VPU may still
be reading the old buffers when the commit tail drops them.

Reprogram the VENC interrupt on timeout. This recovered the flip on
VIM3 but won't help if the encoder has stopped. Keep the old state
until the flip completes or the CRTC is disabled. Drop the reference
from a worker as freeing a framebuffer can sleep.

Fixes: 031cb26cef49 ("drm/meson: publish pending plane updates with the flip event")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 63 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 6f2d93332273..39e9cfdd5622 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -11,6 +11,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/interrupt.h>
+#include <linux/workqueue.h>
 #include <linux/soc/amlogic/meson-canvas.h>
 
 #include <drm/drm_atomic.h>
@@ -37,7 +38,9 @@
 struct meson_crtc {
 	struct drm_crtc base;
 	struct drm_pending_vblank_event *event;
-	/* Serialize commit programming with IRQ removal. */
+	struct drm_atomic_commit *stalled;
+	struct work_struct release_work;
+	/* Serialize commit programming and timeout recovery with IRQ removal. */
 	struct mutex hw_lock;
 	struct meson_drm *priv;
 	void (*enable_osd1)(struct meson_drm *priv);
@@ -229,6 +232,53 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 			    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
 }
 
+static void meson_crtc_release_work(struct work_struct *work)
+{
+	struct meson_crtc *meson_crtc = container_of(work, struct meson_crtc, release_work);
+	struct drm_crtc *crtc = &meson_crtc->base;
+	struct drm_atomic_commit *state;
+
+	spin_lock_irq(&crtc->dev->event_lock);
+	state = meson_crtc->stalled;
+	if (state && completion_done(&state->crtcs[drm_crtc_index(crtc)].commit->flip_done))
+		meson_crtc->stalled = NULL;
+	else
+		state = NULL;
+	spin_unlock_irq(&crtc->dev->event_lock);
+
+	if (state)
+		drm_atomic_commit_put(state);
+}
+
+static void meson_crtc_wait_for_flip(struct drm_crtc *crtc, struct drm_atomic_commit *state,
+				     struct drm_crtc_commit *commit)
+{
+	struct drm_device *dev = state->dev;
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct drm_atomic_commit *prev = NULL;
+
+	if (!commit || wait_for_completion_timeout(&commit->flip_done, 10 * HZ))
+		return;
+
+	drm_err(dev, "[CRTC:%d:%s] flip_done timed out\n", crtc->base.id, crtc->name);
+
+	mutex_lock(&meson_crtc->hw_lock);
+	spin_lock_irq(&dev->event_lock);
+	if (!meson_crtc->irq_removed && meson_crtc->event &&
+	    meson_crtc->event->base.completion == &commit->flip_done) {
+		/* The previous release work may not have run yet. */
+		prev = meson_crtc->stalled;
+		meson_crtc->stalled = drm_atomic_commit_get(state);
+		if (!READ_ONCE(meson_crtc->vsync_disabled))
+			meson_venc_enable_vsync(meson_crtc->priv);
+	}
+	spin_unlock_irq(&dev->event_lock);
+	mutex_unlock(&meson_crtc->hw_lock);
+
+	if (prev)
+		drm_atomic_commit_put(prev);
+}
+
 static void meson_crtc_send_state_event(struct drm_crtc_state *state)
 {
 	struct drm_crtc *crtc = state->crtc;
@@ -244,7 +294,7 @@ static void meson_crtc_send_state_event(struct drm_crtc_state *state)
 void meson_crtc_commit_tail(struct drm_atomic_commit *state)
 {
 	struct drm_device *dev = state->dev;
-	struct drm_crtc_state *new;
+	struct drm_crtc_state *old, *new;
 	struct drm_crtc *crtc;
 	int i;
 
@@ -268,7 +318,8 @@ void meson_crtc_commit_tail(struct drm_atomic_commit *state)
 
 	drm_atomic_helper_fake_vblank(state);
 	drm_atomic_helper_commit_hw_done(state);
-	drm_atomic_helper_wait_for_flip_done(dev, state);
+	for_each_old_crtc_in_state(state, crtc, old, i)
+		meson_crtc_wait_for_flip(crtc, state, old->commit);
 	drm_atomic_helper_cleanup_planes(dev, state);
 }
 
@@ -284,6 +335,8 @@ static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
 	if (!meson_crtc->event)
 		return;
 
+	if (meson_crtc->stalled)
+		schedule_work(&meson_crtc->release_work);
 	drm_crtc_send_vblank_event(crtc, meson_crtc->event);
 	drm_crtc_vblank_put(crtc);
 	meson_crtc->event = NULL;
@@ -394,6 +447,7 @@ void meson_crtc_free_irq(void *data)
 	meson_crtc_send_pending_event(priv->crtc);
 	spin_unlock_irq(&priv->drm->event_lock);
 	mutex_unlock(&meson_crtc->hw_lock);
+	flush_work(&meson_crtc->release_work);
 }
 
 static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
@@ -890,6 +944,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	if (event) {
+		if (meson_crtc->stalled)
+			schedule_work(&meson_crtc->release_work);
 		drm_crtc_send_vblank_event(priv->crtc, event);
 		drm_crtc_vblank_put(priv->crtc);
 	}
@@ -904,6 +960,7 @@ int meson_crtc_alloc(struct meson_drm *priv)
 	if (!meson_crtc)
 		return -ENOMEM;
 
+	INIT_WORK(&meson_crtc->release_work, meson_crtc_release_work);
 	meson_crtc->priv = priv;
 	priv->crtc = &meson_crtc->base;
 

-- 
2.34.1

