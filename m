Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588111;
	b=toDN8+qM/YL0IQzNIPOyMyITqkx3l1CULaSnu2C8cZRXnjt4ZgYTGGhACvKNjnZsEg91
	 Gbj9gwAtGjOGAr6Jf8V0iAlq8rjfXPkqs2dbyQs/d9RARKGKw5WEgI9puZBT62XAasLB9
	 HYTWxCalF5zeRGaB8+EQ/a2ITs3733PCR1oVbfuKZKiaFsRYN6y/m+GIDFgq3Zgm7AA82
	 7RwN/A/B2nREemZ8jGiBoY86ub9UJaFREd3HmrAaBb/C4OkcP6NHamwUJI0zWDUV6T/X0
	 Mg6HG+6lGh9arRYumJsh4oQUj+mQKS55RRhzZFkJ+i55UAfKKMG/YnPniWVDqA+Cjrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nu1K7G2E3v286kT+ltQZOUEuwXcbnL48XE8Xo9+5bGY=;
	b=gJrG6twTAdmlBsGCyuU4W+257tb7O3f3IcItHipt/MI+KXsQb0je/JsllTy5eefkwlbD
	 hvxGtAS6iwUHlp/7XbMwueRJSJs0hLecyMTDpkUrAceskXDoBblS+1Z2RovaP4+K5BTxc
	 KMUPvvLQJt3aS6nma9KKbWlB/mg3qeRod1RDVURdwYXGpGSzziH3MtPOG+Qv/RbGNUILk
	 Y6SXuAXGCOJFmGk09j52nJmy4oYXuz9suzUButiWBAFruygnmu5oaAv5GpP36Dc5p4SAU
	 yC3z79cX5jbQqJNda/6G30QIwxbwK4x40HDLzQgDN8+m0M0cT+jFpgnr5mAB/Pt/EXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RujjDrlg;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FA4606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03FA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RujjDrlg
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c71feeeaso3398665eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588110; x=1797192910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu1K7G2E3v286kT+ltQZOUEuwXcbnL48XE8Xo9+5bGY=;
        b=RujjDrlg9PafFbDYRCeU1Za3ksw0AppI921XtcZqE2wcqgzYtfrXtvLEFx9e8lddLE
         GYPkxHQhcAASVOsGpGoClOKexQSTOXEOeTXy7qT4moMClkOyFdMKU6ubvAw97rVekaLL
         snyPAdxpVeSCcQaayFL1un+EHwQQPAmHIiVXemkuDRFlxxyYOudw1k1747/YxyEyQ8mi
         EuDToiNTnOKc5zzLnneLtJFjin3wUKSUG2ZoazoftkBxXomYgy3tQNSZ/TZGBpdZ8m+Q
         qCXRcGzVtKYlP8woUScSqZEkftS1EWqZMFaNK4TY1VOL7RPniyeg2X/crDxtsp5YOnGz
         sBvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588110; x=1797192910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nu1K7G2E3v286kT+ltQZOUEuwXcbnL48XE8Xo9+5bGY=;
        b=MoUw1hHyUayp+ARv9acTiKmwMQg3Le18l56Tp5TwJNMKlIfTX+gbVLA/l3bjq+d7QG
         dAyMpRSwZtobhjs+mgQTP9ZV6nzCMOoWKmDDjPryrVcQ05T4wStNJR0AfAdIczmD4T7Q
         BeGJ/C833bFT7Cvz7mjacm35NMNaMHChzvwWq3Unbz5WfUyyVgUcNfFxlCGyNirDD+mF
         UMiA3Cq5TLPckjzMdLSlbyaRm+S3qdxRYDwQQDLKf+CJkEaO5IN9sHAHR6tbtLlKs55e
         xLrzLZfdI1+6fpS0t/L1uKXs2X7iJpQYUUG+6t1/7y1b8Rb6A2J44m9yfHRaFZg1tyAO
         9Bag==
X-Forwarded-Encrypted: i=1; AL+hErHaEqdbBhWYMvNgxX8m9BELgklc5LTVDiui1hjavFpmqvG3nqSitX+c1VrvGIijHKp9iMye8X1tbY5JHVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbEwmInzSmnJzvCipWWr/6Rdxf36hlmUUYjmgljE56Je9NsAqj
	MCh2IuHaKD734L4JpMOb+6w216ll3XnUoooKpNZRc3gz3kim9p74Ftb2vPZPtNLL
X-Gm-Gg: AZFdTZcoatQMpuHccLXEbUSKbVZoeRccVhr1JU2BmgRcD5SqY2UCNvMeBjQVwockG0u
	HLpEnVCqAkCyUGYZWJwvJvYtwNYhKdHvQQTaIjZMmBFpVVU0EQX1X3+vhISpeiKgOrH4uXnmV77
	sf98imd7WrIRbiJGaWtIZK/Eaz/yQdiijN8Cfec4KJa/9FmZwJvuHJikjmUaxYbp5Tyzw5A3FnB
	iEVpPdr9QNDzKWKk1vvmbXRZxYxsyX0TXfYh65Op6T4jfWUjBbfaINbBLSqx4KPzsbdCPs753gk
	JZd8fgD/uC0ccAAyX84CEnpkh1JxfCwE/tTzuVUVqKiWwD2dSfVwG8W+vP1pjDWTFxnXpTZiCv4
	vMqhdxmhSuFLQe1OGkfjiRIIeDFiWhNpmGHQRtOUw4FPIBGHLoaQie7D+h7Nf9k0CPZuQ2mlsTQ
	SwqTJNO/So8LYyIZDW73xLHVPCO/FXZz2g0CVRgiI5tI8sZqhBuoKCawgyqAyjH8B/WWYzkfZFi
	pzOSO0vK9DnpwN7kOqJvulXcIApoMdJLp/PJVmgiHu2q0Jo0Zli4BFEt7yQ18gqg/B/7UtrqLPi
	POMPrGPdeCdSvUca8sLyEh37zz7lvwASogQLlA==
X-Received: by 2002:a05:7301:1804:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38752015b25mr8846740eec.2.1796588109943;
        Sun, 06 Dec 2026 12:15:09 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm37576780eec.19.2026.12.06.12.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:15:09 -0800 (PST)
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
Subject: [PATCH v6 2/2] drm/nouveau/dispnv50: read back hardware mode timings on probe
Date: Sun,  6 Dec 2026 17:14:57 -0300
Message-ID: <20261206201457.19052-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
References: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
 <20261206201457.19052-1-muniquefeitoz4@gmail.com>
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
adjusted_mode from the head state reported by nvif_head_state(),
install mode_blob via drm_atomic_set_mode_for_crtc(), initialize the
timestamping constants and enable vblank handling. A commit that does
not modeset and runs before the first modeset therefore no longer sees
a zero dotclock.

Fill in the private head atom the way nv50_head_atomic_check() would for
a modeset (raster timings, view, sync polarities, OR depth and bpc), so
that later commits that don't modeset don't push zeroed state to the
hardware. The depth is taken from the head itself rather than from the
connector, whose display_info and DP link parameters are not valid yet
this early in probe. Interlaced rasters and the fixed VGA clocks are
handled, and the readout is validated so that the timestamping
constants and the vertical blanking duration cannot overflow.

If the readout fails, don't mark the head active and release the OR that
was inherited, instead of leaving an enabled CRTC without a mode blob.
Skip the readout when armh->state.active is already set on cloned
firmware heads.

Also program HEAD_SET_HEAD_USAGE_BOUNDS for all heads at init on
Volta through Ada, as is already done on Blackwell. It was only pushed
as part of a modeset, but with an inherited mode the first commit can
use the cursor or the output LUT without one.

Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for reading IOR state")
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/corec37d.c |  16 ++-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c |  17 ++-
 drivers/gpu/drm/nouveau/dispnv50/disp.c     | 142 +++++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c     |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h     |   2 +
 5 files changed, 173 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
index 83eec2f091f02e..80f6f694f9a293 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
@@ -128,10 +128,13 @@ static int
 corec37d_init(struct nv50_core *core)
 {
 	struct nvif_push *push = &core->chan.push;
+	const unsigned long head_mask = core->disp->disp->head_mask;
 	const u32 windows = 8; /*XXX*/
+	const u32 heads = hweight_long(head_mask);
 	int ret, i;
 
-	if ((ret = PUSH_WAIT(push, 2 + windows * 5)))
+	ret = PUSH_WAIT(push, 2 + windows * 5 + heads * 2);
+	if (ret)
 		return ret;
 
 	PUSH_MTHD(push, NVC37D, SET_CONTEXT_DMA_NOTIFIER, core->chan.sync.handle);
@@ -153,6 +156,17 @@ corec37d_init(struct nv50_core *core)
 			  NVDEF(NVC37D, WINDOW_SET_WINDOW_USAGE_BOUNDS, UPSCALING_ALLOWED, FALSE));
 	}
 
+	/* Head usage bounds must be in place before anything that uses the
+	 * cursor or output LUT is pushed, which can happen from a commit that
+	 * doesn't modeset (eg. on a head inherited from firmware).
+	 */
+	for_each_set_bit(i, &head_mask, sizeof(head_mask) * 8) {
+		PUSH_MTHD(push, NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS(i),
+			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, CURSOR, USAGE_W256_H256) |
+			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, OUTPUT_LUT, USAGE_1025) |
+			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, UPSCALING_ALLOWED, TRUE));
+	}
+
 	core->assign_windows = true;
 	return PUSH_KICK(push);
 }
diff --git a/drivers/gpu/drm/nouveau/dispnv50/corec57d.c b/drivers/gpu/drm/nouveau/dispnv50/corec57d.c
index 39be576eadcb79..e56f31af2a62ea 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/corec57d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/corec57d.c
@@ -31,10 +31,13 @@ static int
 corec57d_init(struct nv50_core *core)
 {
 	struct nvif_push *push = &core->chan.push;
+	const unsigned long head_mask = core->disp->disp->head_mask;
 	const u32 windows = 8; /*XXX*/
+	const u32 heads = hweight_long(head_mask);
 	int ret, i;
 
-	if ((ret = PUSH_WAIT(push, 2 + windows * 5)))
+	ret = PUSH_WAIT(push, 2 + windows * 5 + heads * 2);
+	if (ret)
 		return ret;
 
 	PUSH_MTHD(push, NVC57D, SET_CONTEXT_DMA_NOTIFIER, core->chan.sync.handle);
@@ -55,6 +58,18 @@ corec57d_init(struct nv50_core *core)
 			  NVDEF(NVC57D, WINDOW_SET_WINDOW_USAGE_BOUNDS, UPSCALING_ALLOWED, FALSE));
 	}
 
+	/* Head usage bounds must be in place before anything that uses the
+	 * cursor or output LUT is pushed, which can happen from a commit that
+	 * doesn't modeset (eg. on a head inherited from firmware).
+	 */
+	for_each_set_bit(i, &head_mask, sizeof(head_mask) * 8) {
+		PUSH_MTHD(push, NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS(i),
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, CURSOR, USAGE_W256_H256) |
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, OLUT_ALLOWED, TRUE) |
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, OUTPUT_SCALER_TAPS, TAPS_2) |
+			  NVDEF(NVC57D, HEAD_SET_HEAD_USAGE_BOUNDS, UPSCALING_ALLOWED, TRUE));
+	}
+
 	core->assign_windows = true;
 	return PUSH_KICK(push);
 }
diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..64360a788e1e3f 100644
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
@@ -2685,6 +2686,132 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static int
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh)
+{
+	struct drm_display_mode mode = { };
+	struct nvif_head_state hw;
+	u32 vtotal, vdisplay;
+	u32 hsync_start, hsync_end, vsync_start, vsync_end;
+	u64 clock, frame_size;
+	int ret;
+
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return ret;
+
+	/* Interlaced rasters are programmed as (2 * field vtotal) + 1 lines,
+	 * with all other vertical values in field units.
+	 */
+	if (hw.interlaced) {
+		if (hw.vtotal <= 1 || !(hw.vtotal & 1))
+			return -EINVAL;
+		vtotal = (hw.vtotal - 1) / 2;
+	} else {
+		vtotal = hw.vtotal;
+	}
+
+	if (!hw.htotal || !vtotal || !hw.hz ||
+	    hw.hblanks <= hw.hblanke || hw.vblanks <= hw.vblanke ||
+	    hw.hblanks >= hw.htotal || hw.vblanks >= vtotal ||
+	    hw.hblanke + 1 >= hw.htotal || hw.vblanke + 1 >= vtotal)
+		return -EINVAL;
+
+	vdisplay = hw.vblanks - hw.vblanke;
+
+	/* nv50_head_atomic_check_mode() needs at least two lines of vertical
+	 * blanking to compute a non-negative blanking duration.
+	 */
+	if (vtotal < vdisplay + 2)
+		return -EINVAL;
+
+	hsync_start = hw.htotal - hw.hblanke - 1;
+	hsync_end = hsync_start + hw.hsynce + 1;
+	vsync_start = vtotal - hw.vblanke - 1;
+	vsync_end = vsync_start + hw.vsynce + 1;
+
+	if (hsync_end > hw.htotal || vsync_end > vtotal)
+		return -EINVAL;
+
+	/* drm_calc_timestamping_constants() uses signed 32-bit arithmetic. */
+	clock = DIV_ROUND_CLOSEST_ULL(hw.hz, 1000);
+	frame_size = (u64)hw.htotal * vtotal;
+	if (!clock || clock > INT_MAX || frame_size > INT_MAX ||
+	    div_u64(frame_size * 1000000ULL, clock) > INT_MAX)
+		return -EINVAL;
+
+	mode.hdisplay = hw.hblanks - hw.hblanke;
+	mode.hsync_start = hsync_start;
+	mode.hsync_end = hsync_end;
+	mode.htotal = hw.htotal;
+
+	if (hw.interlaced) {
+		mode.vdisplay = vdisplay * 2;
+		mode.vsync_start = vsync_start * 2;
+		mode.vsync_end = vsync_end * 2;
+		mode.vtotal = hw.vtotal;
+		mode.flags |= DRM_MODE_FLAG_INTERLACE;
+	} else {
+		mode.vdisplay = vdisplay;
+		mode.vsync_start = vsync_start;
+		mode.vsync_end = vsync_end;
+		mode.vtotal = vtotal;
+	}
+
+	if (hw.sync_valid) {
+		mode.flags |= hw.nhsync ? DRM_MODE_FLAG_NHSYNC : DRM_MODE_FLAG_PHSYNC;
+		mode.flags |= hw.nvsync ? DRM_MODE_FLAG_NVSYNC : DRM_MODE_FLAG_PVSYNC;
+	}
+	mode.clock = clock;
+	mode.type = DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(&mode);
+	drm_mode_set_crtcinfo(&mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE);
+
+	ret = drm_atomic_set_mode_for_crtc(&armh->state, &mode);
+	if (ret)
+		return ret;
+
+	drm_mode_copy(&armh->state.adjusted_mode, &mode);
+	nv50_head_atomic_check_mode(nv50_head(crtc), armh);
+
+	armh->view.iW = mode.hdisplay;
+	armh->view.iH = mode.vdisplay;
+	armh->view.oW = mode.hdisplay;
+	armh->view.oH = mode.vdisplay;
+
+	/* Take the output depth from what the head is actually scanning out
+	 * rather than from the connector, whose display_info and DP link
+	 * parameters are not yet valid this early in probe.  Heads before
+	 * GF119 don't report a depth: assume 8bpc and leave the OR depth to
+	 * be set by the encoder.
+	 */
+	switch (hw.depth) {
+	case 30:
+		armh->or.bpc = 10;
+		armh->or.depth = NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_30_444;
+		break;
+	case 24:
+		armh->or.bpc = 8;
+		armh->or.depth = NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_24_444;
+		break;
+	case 18:
+		armh->or.bpc = 6;
+		armh->or.depth = NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH_BPP_18_444;
+		break;
+	default:
+		armh->or.bpc = 8;
+		armh->or.depth = 0;
+		break;
+	}
+
+	armh->set.mask = 0;
+	armh->state.mode_changed = false;
+
+	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+	drm_crtc_vblank_on(crtc);
+	return 0;
+}
+
 static inline void
 nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 			      struct nouveau_encoder *outp)
@@ -2747,11 +2874,20 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	if (drm_WARN_ON(dev, !found_conn))
 		return;
 
+	if (!armh->state.active) {
+		ret = nv50_head_read_hw_mode(crtc, armh);
+		if (ret) {
+			drm_warn(dev, "Failed to read back hw mode for %s: %d\n",
+				 crtc->name, ret);
+			return;
+		}
+		armh->state.active = true;
+		armh->state.enable = true;
+		pm_runtime_get_noresume(dev->dev);
+	}
+
 	armh->state.encoder_mask = encoder_mask;
 	armh->state.connector_mask = drm_connector_mask(conn);
-	armh->state.active = true;
-	armh->state.enable = true;
-	pm_runtime_get_noresume(dev->dev);
 
 	outp->crtc = crtc;
 	outp->ctrl = NVVAL(NV507D, SOR_SET_CONTROL, PROTOCOL, proto) | BIT(crtc->index);
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.c b/drivers/gpu/drm/nouveau/dispnv50/head.c
index 6a3a93de0cbfe7..265cd3784442a1 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.c
@@ -279,7 +279,7 @@ nv50_head_atomic_check_lut(struct nv50_head *head,
 	return 0;
 }
 
-static void
+void
 nv50_head_atomic_check_mode(struct nv50_head *head, struct nv50_head_atom *asyh)
 {
 	struct drm_display_mode *mode = &asyh->state.adjusted_mode;
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.h b/drivers/gpu/drm/nouveau/dispnv50/head.h
index 8bd2fcb1eff5eb..dcee8931db2b81 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.h
@@ -26,6 +26,8 @@ void nv50_head_flush_set(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_set_wndw(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_clr(struct nv50_head *head,
 			 struct nv50_head_atom *asyh, bool flush);
+void nv50_head_atomic_check_mode(struct nv50_head *head,
+				 struct nv50_head_atom *asyh);
 
 struct nv50_head_func {
 	int (*view)(struct nv50_head *, struct nv50_head_atom *);
-- 
2.56.1

