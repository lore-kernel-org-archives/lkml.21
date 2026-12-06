Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575298;
	b=D1DgHhXaTA4aUrXNg5KxqE7DQDZcSqZqQrudiouDX2FwKNlA2smMF6kjS0L+uhqRrJF9
	 I2a5plPbUZ1LRTO67h38zMGa5bwQxCSwCNGiUMCJ7EQhrYqGdkysFE2gquZrmTAHosJrc
	 Cs6YiASVIKvjTgFWRUYNjXRTdrzv56o4MYHGltz3zKwNiysCJk2Hzxs58/DGzOja9H0gm
	 UC7DBEh8OrJf7KlCEmykZU09cXeYjHcV0Ku/o+qDiRtvDj/IKzSGc7io39PfRxSwX7tgL
	 JjwYE3GulEtueVy2XPPmPH3aSXtCO1nQMtSXNOPb6alNo3ZqxCJSjhqWqE8j9s6ztWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A3z4tImTdi0e9XNIlOHcxB9NKYQEDlqKrXPRREhq1w8=;
	b=AedGdlIxhGjYrJLa5xhcV5uLYGBJDaFlqxdewNf3GP5U2Z0sUX3eELGnsxzzSasCsR86
	 ulh5E4s48RdCpztmmzkJ7RcB8uDqqPNFxA7dX3xMq8ywW1kpqFE97VVhR4ZZn+7cMy53H
	 01vB08rE8Z2p6tvi7uO+S9jtA5FakCu4UV21zbW6+X0uIG1a29hEpWm9gzAUaMgg9W0E3
	 b8IrNcI9FtgMttXAMPSncVGmHK/xLDWj+o6snz9j4KW9y1jEcwQhqRtDJ5wlWDraxyg/J
	 qp61ZVndDpmQWE0cTj7y/7QmJjslx/Rq9mdseCS4B1NjcRvbKXfJLTaskwKYrSadIMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moKEKOPr;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF7D606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moKEKOPr
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4933435c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575297; x=1797180097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3z4tImTdi0e9XNIlOHcxB9NKYQEDlqKrXPRREhq1w8=;
        b=moKEKOPrNzj6SmABZboFnZrYDMgxuRY1TYJUEsXVpVsyaWBzbGoiQgaGKbKOTIeDiv
         tvtEnGEOkcD1ncRXmWnXyJ2vfhNJAokTtleaXJYLKtl39W2mzPSUxA/Z3T84gMQ5rK0z
         0uQUqdiaOerDqa2i3NH+mQw5Ixek1R6lrxQ6/ifcRwfG7XAiI5iudqKl7ekswt5DSMbA
         t93iDQmFa6r8fErsz8mdsehRYwUmkqNy4EtPlVp7jlRk310IrvSUEAtEydwFtwK0e/zr
         DQPGHcsoQbk1kvp0YS5dK9y2fDN1PIO/AC2cKnhNXPyY4va6/WqCTKyxBw1cOVmZpIUo
         IpQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575297; x=1797180097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3z4tImTdi0e9XNIlOHcxB9NKYQEDlqKrXPRREhq1w8=;
        b=Up7sVm9RVZXXOdLrenAnqRL/nv8p3VxU9XzC4D5e/v53RxBIIXT8rscEnJSguLNqEx
         jePD86a3X9kcvlW70kn7i/Ic8p98MuiLozCkl6Dpn7Vbl8nGglNp5BAXmRHSDWCK8WYD
         Y1aQUsqkDP9cAoGfqBPeAnixxllZIUrBIIUb0OPxgfxEpttuf25vx9QqBNFZZUmbOVVw
         wdhBOnQMB8jP/lpwQYNN2u9BtIoJ/Q/uZMhsFPfvlOMNL9v8vcW3ndWEW50QBN9+MnwY
         iK6peLzdEBjTcvkDYfoRyMjKwtJ6j7kNIaQwrpkQl8SJlfkvgjXOe5dJ/SWlc4akJXnd
         PPjA==
X-Forwarded-Encrypted: i=1; AL+hErEKtgKe0qiZWqGaAzU8u5Fnr8QbKvsbKxUObFx8ofXFBmkwxzJ9ewkUdYnUWylaMFkNGsG9EDzw00IjWjk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FUdgKOz/qCz8TY1Ngln+S0jbI4uIEdMaLwFJ/E0OJpcW0rXEn
	tVm/iRZgz6gFoWn2GYBXa1OStOLq8lWwmOojylPN8EG5/Q+BFDYzfFNEL0ldQljX
X-Gm-Gg: AZFdTZdn4Oj09WiWzsa2CvYyQIiZwtxpZJt+q1oyc9qE7eC96HzMlpKun1/B7i5UOiX
	oE2P5JVHFrhD88tPjGjWJ45jP2cK7uu8vrEaKE2d4lASkVG2k1H5Hy3InwPFcHOv+2tSCCgNe/r
	GfKrGQdROmYn9wMOV5V62ruzmz1RefRLI5OmTGKThOVljbBn9YR3mMmwtQrGdtgzqhLQv8oVkXA
	gSga9Ng7JgFVseBLm4UmP0CxkFCFk+V9mtrtX++SH+kLKVOb0+9HuqZqcyv0AYbz/I3VajBrP7J
	3zDK9aMTZ+2UAdZyLw8sdBq4Po3MFDEs0XMZzllfmqOhhWUznHjbFwzHChrZ4DThfzXN68KFw6b
	iAEqxFenDW9WVXvS05axEeUBIBHQCtTU4UvADNW2BXGf67AXbNxnyg7ySyR+QNDmNuMzFjEOPGS
	w24/SzUy8KXVWH+1TstR1yhnUCkO9Z6Q8JlpTen2TQLQFoMiAa0NqLvSPHnie9Zeuw/uvxhGe1k
	5ylAxf7HgpZgRosjvNG4GNpbV2XAMToU5vZGBEaDqS3ydlnCUciQKDnnMcuXzQxAsdCZFL/IEDr
	LdcO29Ygwv3UsEWqrlSMZku46RScnex+3A7mT05xZsPYzYcs22li/qP9Te0=
X-Received: by 2002:a05:701b:2509:b0:1ac:91b6:8dfd with SMTP id a92af1059eb24-1b5d710622dmr9978597c88.31.1796575297208;
        Sun, 06 Dec 2026 08:41:37 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm25245799c88.10.2026.12.06.08.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:41:36 -0800 (PST)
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
Subject: [PATCH v4 2/2] drm/nouveau/dispnv50: read back hardware mode timings on probe
Date: Sun,  6 Dec 2026 13:41:16 -0300
Message-ID: <20261206164116.172555-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
References: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
 <20261206164116.172555-1-muniquefeitoz4@gmail.com>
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
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 100 +++++++++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h |   1 +
 3 files changed, 99 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..a4a99b1e00fcd7 100644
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
@@ -2685,6 +2686,93 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static int
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh,
+		       struct drm_connector *conn, struct drm_encoder *encoder)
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
+	hsync_start = hw.htotal - hw.hblanke - 1;
+	hsync_end = hsync_start + hw.hsynce + 1;
+	vsync_start = vtotal - hw.vblanke - 1;
+	vsync_end = vsync_start + hw.vsynce + 1;
+
+	if (hsync_end > hw.htotal || vsync_end > vtotal)
+		return -EINVAL;
+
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
+	vdisplay = hw.vblanks - hw.vblanke;
+	if (hw.interlaced) {
+		mode.vdisplay = vdisplay * 2;
+		mode.vsync_start = vsync_start * 2;
+		mode.vsync_end = vsync_end * 2;
+		mode.vtotal = vtotal * 2;
+		mode.flags |= DRM_MODE_FLAG_INTERLACE;
+	} else {
+		mode.vdisplay = vdisplay;
+		mode.vsync_start = vsync_start;
+		mode.vsync_end = vsync_end;
+		mode.vtotal = vtotal;
+	}
+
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
+	armh->view.iW = mode.hdisplay;
+	armh->view.iH = mode.vdisplay;
+	armh->view.oW = mode.hdisplay;
+	armh->view.oH = mode.vdisplay;
+	armh->or.bpc = conn->display_info.bpc ?: 8;
+	nv50_outp_atomic_fix_depth(encoder, &armh->state);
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
@@ -2747,11 +2835,17 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	if (drm_WARN_ON(dev, !found_conn))
 		return;
 
+	if (!armh->state.active) {
+		ret = nv50_head_read_hw_mode(crtc, armh, conn, &outp->base.base);
+		if (ret)
+			return;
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
index 8bd2fcb1eff5eb..b1f6a9338305e3 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.h
@@ -26,6 +26,7 @@ void nv50_head_flush_set(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_set_wndw(struct nv50_head *head, struct nv50_head_atom *asyh);
 void nv50_head_flush_clr(struct nv50_head *head,
 			 struct nv50_head_atom *asyh, bool flush);
+void nv50_head_atomic_check_mode(struct nv50_head *, struct nv50_head_atom *);
 
 struct nv50_head_func {
 	int (*view)(struct nv50_head *, struct nv50_head_atom *);
-- 
2.56.1

