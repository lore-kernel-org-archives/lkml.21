Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371871;
	b=iMLwZkQUEFIkuwJWWGiRJ9/l4kBOaHikseqsyKen9DOjrWCGiIUsz0MwGgY+6HZCOFC/
	 bApcddbBgk2WaJNLOCNQFT2K7wkzDtvdH0SXzfa/fJgEeFiwVJVyt6Duyfd5NYEvrVFnQ
	 YioL8G5kCpX99FoT/4Tjc8aiVSbZNnGzqGrLoQOyL7fsj1PMLikADqRL0aRWNTAp1H1CK
	 5L05NVVsQkPVMdpehUh1/+qtMVjWKRIQS6Bz7HWvMGlY4K+q2d6Wb3EV+/0zjopQmgOnG
	 NU3GvjeqpLHY1ZoOaEu4fbcfXfV1uO2CfdCNB0XB0m4XN/JCYyJDIGNDaV3L+BwDpwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=;
	b=HnJDdyZCXai15u3ZwGdNXAciQOGkCWE0h8gXj2fpoZRwkSn8WGJoYlQnRJptc6h5aegF
	 M6BxVgVb3ytLY4d0bMTZw0KRpBjC0PMdk6KZHztJbSBf4kHEGyr1wfLvwFuQf7P4NLjyr
	 fJsA6Wo2spuuLkCu9DPWqH2jR37UqfL80t7jA6lLuHM2XXEBAPshuFEDN227Sgn5fouWt
	 GhWA4BfqwD6EUSOmO9wbsvfWV1UkoTd6xKvRxEQ9i1sZjMWa9YlI4SLstP48kE3vc9R4B
	 f8VRkMbZP5NNUtA6muiH+nBhaqQovGESI/8nMOXetjq79uS/9Y8E7QEBjfTHjt4AeLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jZ26148s;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EA7606A695
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99EA7606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jZ26148s
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so641476f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371869; x=1796976669; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=;
        b=jZ26148sjoMxxgcNQpp8kCtmh0xqn8eLNOdN9xwzWFXktoxGbTZuIoTrJ9pb1bOXCs
         whLoGpOjP2KGnDo2PbosCX7Z0mrBlRYXvUu+XevvC7pzVomcXWA9LpBUKDMJVNg1fVIN
         4m0QBJ9u45bk4e+qwKyH01L8JyCEwTsPTWGg8IGPBXK7rPfzmCcl5MSrbujkF8Mc32sS
         fJK1TeNhTY0uSPtTmh16Ln6+9lNs7BDgv8AivKHI7n4FhaFcVt3P5V00HUyuHo17Ks2F
         3gxLicOWKGTJ5pSMFeh9AmPL4SNB9/9meVYAv87/teDSySFabXvsNVZ4goeFAm395gAc
         4R7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371869; x=1796976669;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=;
        b=zZ72W1So4mv2cGeg0DgKUPOAuvIa5gPCKh2hzIJ3XF7YzEDhqP7g/3N+SfR1fNQMXv
         Gkd0WaBNuQq9EoSeHk2S8NcOe5TzuI4uyK/qgUMhrTfhFvrZOCcjUO9fXRxTDFj0/2br
         mSuXzxc7RWzlsHNP3Hw9jFUmhLf99cPA0RbsIKIwY+9EAmsUL7A2PLBbtP09AMrDriBG
         +Wx7PTv1xY1Q8w2u37r7gty4caE0u16Z4zT+PTvI3COxs843ygtWYeJIE6ToVoKT/Fr6
         bBSt1MIoHPKMFvicqCJiEBVixSXjNZFKYOtI3Oa+P2lA/RFMoo21nSdHGO+u8xneewFI
         RcTA==
X-Forwarded-Encrypted: i=1; AL+hErFhl5a21hUJm0j9Y127LU9M3YQ8SbOB5yT8ihEnVBPqOL1/EcxNngGWW3vQNxwzBxrzIsQUxSYJnsqn1i0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/BEHozW9KV35XA4aIIk9D5nKVG7koPCttpceyiHXS1NHwlep2
	93IPWPbhCHKG6DDKKNo6Toy6XyBMbPVgU9HvjnGGAM3iYEhm57gx340WxwGK5fFhOsQ=
X-Gm-Gg: AZFdTZcmzVTOuqaG0L358wUFpA5bd56bfX13bljgQob9XMSxEy5vlPKx7kwThZ9OwGY
	xXcCJeYz15hsieEuJq+N5sa/l96zy7Y8wjkC5CpNyIu6CG/ow7YKtoDvcCisGTXnWn+QcD7ASbd
	Z81nMn5TebdLMiT2yJVjPIfvJaoEii1eNjgb+13q6oEkQF7i2+4T2EXf8H48Foi3va2SOg/YD3G
	98wPw14l8VG9wSg0QroiJ6mDJuUrlN5Ip4ZoFfCqlzknpZn4E7/62DBWMoww/YypD1HX6H/janm
	y8PyhPimK7h9rO3seN3qzAZBvJj8AWbHoWjLO/bmdT/EkpGzxdXS6Ly6RUWjYyLbxGd9kqibsuI
	tuM9hkuxvOobDeYwx+Wa845orgqDnVlc7k2iQVuhlyBAG75QDomYCK9d5nndD6olNYx3DMmhW+S
	0zBfKi7nvY5QNtCrZyVBYGYmezs2gIXb8xsR7hLG6Egrm8be5qgwBBgY5VWYU0MP/OxnCHFOJPE
	1Fu1PFIWEwDe3NHVu7jtZGzjxCdybvFOEOMl/ni+jq7w5ZtvVxwVdAPAk3M1/bAmd/kqTGk/Yqi
	Sz5j3/odFYmUcshAg/RCV++oKEw/q/RU1RrCQoqOHTcswFT3dNo=
X-Received: by 2002:adf:e013:0:20b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4d1e8fa5e76mr1784897f8f.15.1796371869110;
        Fri, 04 Dec 2026 00:11:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:08 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:08 +0100
Subject: [PATCH v4 7/9] drm/meson: serialize OSD state updates with the IRQ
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
Message-Id: <20261204-meson-g12a-osd2-v4-7-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=4291;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=OkbhxHlf+Jp8Kqct4lS5d8MBTAj4TJfp5cI39TCVA8I=;
 b=VRL4kev5CCgVrl1zi8Rao/sjXq5cjjv2M6BoHHYNPHlgT3meQiJThdAhF+wY48wst3LXsWA8P
 AhB/dHL+2d+BlPVvNPkwaJzVSCbRvMSR+eq8oUfGEorSNb/Kl6ZwBR6
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

Use event_lock when the IRQ consumes the cached OSD state and when atomic
flush publishes the commit flags, matching the lock held by plane update.

Clear the cached enable state under the same lock before disabling the
primary hardware. This prevents the IRQ from programming it during
teardown and prepares the shared state handling for a second OSD.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 13 +++++++++++++
 drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 71efaa58c183..70acb034b812 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -168,13 +168,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -193,11 +196,13 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
 
@@ -208,6 +213,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
 			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
 			    priv->io_base + _REG(VPP_MISC));
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
 		spin_lock_irq(&crtc->dev->event_lock);
@@ -239,9 +245,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].commit = true;
 	priv->viu.vd1_commit = true;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
@@ -333,6 +342,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
 	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
@@ -393,6 +404,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 		priv->viu.osd[0].commit = false;
 	}
 
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 7e8b87382fff..2a45f5653f48 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -425,6 +425,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 {
 	struct meson_plane *meson_plane = to_meson_plane(plane);
 	struct meson_drm *priv = meson_plane->priv;
+	unsigned long flags;
+
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	meson_plane->enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {
 		priv->afbcd.ops->reset(priv);
@@ -438,9 +444,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	else
 		writel_bits_relaxed(VPP_OSD1_POSTBLEND, 0,
 				    priv->io_base + _REG(VPP_MISC));
-
-	meson_plane->enabled = false;
-	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {

-- 
2.34.1

