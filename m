Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572979;
	b=YRlvnJ5VqrGShY1ET1C1B01Fg1XzQlf5d/oCnYS9cwjc4QJlv1GRz3QQk2xePmsQquJp
	 RqKQ4KNLlrio+rnuRIhQsD8g8As5jEKNDKOeZOgInSDd1dfLv+69GfhfQfG2bKiNXqgN9
	 vrt+ye7Lg69QEBDTS7is45oOJsaDgZptnIPiJfKAXhDin0m4aFGmS7QV10/TWMhh9zGoZ
	 pbtDcS9TIM7GsRlrsXU3s4c3k9s5MLzzhIfebG4P0xIEe6B/jzcyeWpncBBoTghI+I6+l
	 f/l6jZCjCVjlEgxFHSyyr2fFZcZHLfVLHUPz3/bK4Ossan4kbo1wv8cDsX5VuARc7tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jrHxII+xmNOg/BToE4jhAAPbmpSiG3OgIpIApfEBI/s=;
	b=H89MXR5PzWAjMaCUgN2snVbAmsdrA7F8mhYxFzjsAbqOcYZDVbF5j4d6nmzGNGvcEfjQ
	 Swzky6G5k7kd4O0cNUu/p3iDGWZVt/jajk10BSg06B9s76eULc2rDYQS3I0dgnFD+f4ad
	 q6u1OLVXeDkmw3gUhiTQCIJrH9Xtqfz4MIoGf33d55z2yALW6q4B3X+s+4u0FYVToy4Xt
	 KjvfR0VXwBCMDqtXbO1lMv7BPJq2gBmbAxu5JeXSzYof2wG6mz2Ns8D08RSEFC9OgxnFi
	 4ggpc/moLPtGFOLz5ZMlctSuXz2WStdj4rC94b0/P7BR5XJYDgxXGCvoAX+NcjfmWUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3Qr2GBK;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D6A606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D6A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3Qr2GBK
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so4319449eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572978; x=1797177778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jrHxII+xmNOg/BToE4jhAAPbmpSiG3OgIpIApfEBI/s=;
        b=r3Qr2GBKVh4afynwxYn28hIWxPgHHoj0Ze9N/ktq0/Q4+vPzBKhin2/GR+Pqd6rlSS
         3SqkoeNkbcTMZ4iOTs7Ue5nLetkugrX7fLs8zUjsMfOao5saY/0zv+PERk4h4i7c81YL
         vjDjk7tCQAfTalQ6nVL5J2ZgJZTfxMYGlE6FGnTsRPKVubfyJkD65GYiJpcSYrPaFw0W
         UfsDuRQFamQwUENXzenSRKIVHQt4RBUWxTCOgU7UbwhTKvyJ/J2UIYQfeiSaT5Ra7LUd
         wG5e5Ocb8Q3wl1eqdVJBx6Lo89UbbZZ0eHx9JTaJ2dzysI5g7EmtaHnP191RsODwcaPU
         wGbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572978; x=1797177778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jrHxII+xmNOg/BToE4jhAAPbmpSiG3OgIpIApfEBI/s=;
        b=Km01VAKn1C/crhWLzvJE4uRlnDB7shZLo/7REYd1/wme0StGodTRE0BSqtINUlFBEA
         TH1HS4wPjXJucJFZ3+3IF5GIM0nOoaOjNk3rtEFZLlnCvagVLoyQLN/g78B/KGfvYURs
         1DoyMsUdkePHaatb/pGtJipmXDJ7WMHUP6NQaw0IV5rif1d/SHNDstZyvf9lfPAi/UxJ
         iN9tLw8YsGfAXZU6tWbwL585AaIzhWeRxVaJi+jj8thl6I9ubau6tiPiCXgIVGL/k74l
         rReYSHEZ76f+Gx87BD26Mp7prRCPwbUfIEqbphFekbSCoQCGR9n/N/IXUcspfL0d8n/I
         sw7Q==
X-Forwarded-Encrypted: i=1; AL+hErHgYibxBVRNELwVpKIkuUXYeQ9OFqva1UI9R9v0MWODGY0bRJZfnlyFoB8X9YEJ2kTh3pvq7ZxfH34qvds=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaJWXE7GXrO1p0BeSqBimJQJqsOiwrOuqP0c6QOEtDr9xiGIR0
	lNxLLw8EoSjvvasWJWvCTLrkgE5uq6PDo7K1EW+8JWXI2huS3LYGYvkI
X-Gm-Gg: AZFdTZfyhI+HHA6dAWtBtnJE2d0b62efekm+ClwQJptLXp+CwCb0FNOKq9rHzjNPV5V
	uTFSpXfdP7C0Qomn4qUdfP2a5u4vEHeAW2RStHTHg1XdbFBLv0gMdJcvI8RJqgadeUrAKMBENRW
	YYG2W6/WmxEIrhAKHtywpbjvEUpMKd+iCGxuiKVysN06n8i1jsJBpRcRZdwjs4EFgimkwhcOfM5
	F6zDLE+c89x9ATIerpODUBJCIyCfpPKY7uKcq2Hb2WWw435EmjePB0shis1WlGTIojkLBnuKYie
	QosuZzbTPI7HdOEvPQ5hYyGfLSKtqfBkgEmllxriycbuJMyI9lo4B6E4alnfqwxzo//GQuzCzD6
	TNl8SBTR9f4BWezSxlowIvkhaaTMucqOTmA71tiKU0oWZ7Zwc7sdLGANLxiu9smx5dSDzTiNtBI
	0l8Ihr/t6Kos2Ijv2NOUKWaYmJ4JWgGUwcOl+noavPuh1WNc5ebp6dXAgJqcfnBGcaxu9Em6m26
	6DiomHhd5moEG/0//eX3/iWTpJsiWyD8HVo0/GOaqkoZQ2BSG1Ns5CF7znaEJvW1gnWarJVXSYH
	ipjGq6sIIO3qD+4H4U741OWnov5psyAnWcJM4w==
X-Received: by 2002:a05:7300:881c:b0:387:174a:3905 with SMTP id 5a478bee46e88-38742cf7d3emr11698810eec.9.1796572977745;
        Sun, 06 Dec 2026 08:02:57 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35775940eec.3.2026.12.06.08.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:02:57 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v3 2/2] drm/nouveau/dispnv50: read back hardware mode timings on probe
Date: Sun,  6 Dec 2026 13:02:45 -0300
Message-ID: <20261206160245.108965-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
References: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
 <20261206160245.108965-1-muniquefeitoz4@gmail.com>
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

When inheriting an active firmware display output in
nv50_display_read_hw_or_state(), reconstruct the CRTC's mode and
adjusted_mode from the hardware head timings via nvif_head_state(),
install mode_blob via drm_atomic_set_mode_for_crtc(), initialize
timestamping constants, and enable vblank state.

Avoid u16 wraparound and zero-clock gaps during validation, and skip
re-running readout when armh->state.active is already set on cloned
firmware heads.

Tested on NVIDIA GF108 (Fermi, dispnv50).

Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for reading IOR state")
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 66 +++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..3c4244571401d3 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -38,6 +38,7 @@
 #include <drm/display/drm_scdc_helper.h>
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_uapi.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_eld.h>
 #include <drm/drm_fixed.h>
@@ -2685,6 +2686,62 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static void
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh)
+{
+	struct drm_display_mode mode = { };
+	struct nvif_head_state hw;
+	u32 hsync_start, hsync_end, vsync_start, vsync_end;
+	u64 clock;
+	int ret;
+
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return;
+
+	if (!hw.htotal || !hw.vtotal || !hw.hz ||
+	    hw.hblanks <= hw.hblanke || hw.vblanks <= hw.vblanke ||
+	    hw.hblanks >= hw.htotal || hw.vblanks >= hw.vtotal ||
+	    hw.hblanke + 1 >= hw.htotal || hw.vblanke + 1 >= hw.vtotal)
+		return;
+
+	hsync_start = hw.htotal - hw.hblanke - 1;
+	hsync_end = hsync_start + hw.hsynce + 1;
+	vsync_start = hw.vtotal - hw.vblanke - 1;
+	vsync_end = vsync_start + hw.vsynce + 1;
+
+	if (hsync_end > hw.htotal || vsync_end > hw.vtotal)
+		return;
+
+	clock = DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
+	if (!clock || clock > INT_MAX)
+		return;
+
+	mode.hdisplay = hw.hblanks - hw.hblanke;
+	mode.hsync_start = hsync_start;
+	mode.hsync_end = hsync_end;
+	mode.htotal = hw.htotal;
+
+	mode.vdisplay = hw.vblanks - hw.vblanke;
+	mode.vsync_start = vsync_start;
+	mode.vsync_end = vsync_end;
+	mode.vtotal = hw.vtotal;
+
+	mode.clock = clock;
+	mode.type = DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(&mode);
+	drm_mode_set_crtcinfo(&mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE);
+
+	ret = drm_atomic_set_mode_for_crtc(&armh->state, &mode);
+	if (ret)
+		return;
+
+	armh->state.mode_changed = false;
+	drm_mode_copy(&armh->state.adjusted_mode, &mode);
+	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+	drm_crtc_vblank_on(crtc);
+}
+
 static inline void
 nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 			      struct nouveau_encoder *outp)
@@ -2749,9 +2806,12 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 
 	armh->state.encoder_mask = encoder_mask;
 	armh->state.connector_mask = drm_connector_mask(conn);
-	armh->state.active = true;
-	armh->state.enable = true;
-	pm_runtime_get_noresume(dev->dev);
+	if (!armh->state.active) {
+		nv50_head_read_hw_mode(crtc, armh);
+		armh->state.active = true;
+		armh->state.enable = true;
+		pm_runtime_get_noresume(dev->dev);
+	}
 
 	outp->crtc = crtc;
 	outp->ctrl = NVVAL(NV507D, SOR_SET_CONTROL, PROTOCOL, proto) | BIT(crtc->index);
-- 
2.56.1

