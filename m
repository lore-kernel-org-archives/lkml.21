Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545920;
	b=J5pWXhNV/tKvQNi8gZQLtc3EUkoxas8dxEHfZKy+QOyPObVF2jvGnW91GIrSXapybNqI
	 gwNXhc3AhyDfwIKrrS4tZ8hX8MLl/796RdW+RGAdUdb6j+FQjiapFQmJ8oqnqg21OOcV+
	 Wi+wvyA6QkqzGgfl21VNQZfgGqqNte6YSNcqVHAt8oVX5QrTiH58tCAtGvvG5XQlzkYSE
	 sNPpp8nnGPGZ43BkZx1z1NVlqVymiEUwZt75qzR2MpJYbnF3wmdCn+V1ukvENgfjWG5gJ
	 ctEqcvMWp89F0h1kr4usimWXcRr8mr0/wudsPNWlDJxzWOluuLBZ3EAMrOuVvXwZJ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aADMYOo+KGHRU0GFjR4bkeK6/VG+tDxbLGlQFctDY8Y=;
	b=Oa0+oC4NiMesqOa/Mbe3A0kop8J7pt0xjFNKLqPnFuuT6YeugG8Az8G60CE5gEbYNKqN
	 +h0+LVKyAo5m9nDNbcR6tBn12RuZ8DDAmDkbpPNL6bHuSBeODC6M0aAP4IZQHR2tpJWPJ
	 +n3PyeKpZITcuS/rfD+qqCdULrTGUEmEhQJsWY7pz2z1tqDzCP/fIQnZ8YTNV4BT3G4hp
	 zzK5eQDNWRPGBwpfGbeaH0xuw2BhykxeDcvQTkbtpRKkV5hiHnbt3cQha0TB6R4RFcJo/
	 3cJsfAn+J0Lpjfh8/4lZ1zwMe7XCU2SrQzNYBPvsixBg7tf18FjsMeIC5nII7vs68kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBZzDINe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09ED606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09ED606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBZzDINe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d1859e1cso2285189eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545919; x=1797150719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aADMYOo+KGHRU0GFjR4bkeK6/VG+tDxbLGlQFctDY8Y=;
        b=UBZzDINeJ2KDyhAohYYlDMtDhAzsL6AhewHhmO4ORWDX9EbVm6qZJ6WLh2umkRkwuK
         ichz1hPCSj13iGpBjLTAtCoX8JONqG5rCAtiOceOREQf4hn2DnI+cp7j8tE+F2pdvTGI
         8bICJg53+QMFYbF0FEmQG5b8mbLvF9YWFu7CjgLothtzhH/LTFj5C0LMnI3qJgnERNL6
         OI9+8vgxRkysIqL/Na/CB5LCWVZXW6kf7T85IeVjUEflnLooqoCbsUD/Vrx6ziH+WYFv
         oNbw8uyYaXvpbxH8pquYBZ6mqw89/xds10EGi4maP5/tZ5n44AZfw1FtOMZyI5C1oO0j
         9sxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545919; x=1797150719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aADMYOo+KGHRU0GFjR4bkeK6/VG+tDxbLGlQFctDY8Y=;
        b=beYBa5oitAuuDcP4FcfP6XyHjYEqhEBvcHiembKCArn0vBy4hjqMZoIWuqpvaUdKZS
         ktaCdE6mk2xTajiib9LwBZqaAJR5aSlTEJaoqCJsF35Zq6xSUI7sFfIAEzEhx6LFnYRd
         BwJ6Eltc0uaDTjNACnfWloKI6wIICw1JcWa2sDKpNOfweKqCM4Csa7oupWDbvdLnCF5+
         /wBsJSeeoMoTvugy8DorcxX3pCdXTm/lrHfoT5qMApGYAU+dbxAxQkTKECAro2ZeSKDy
         g1IHmiufYA8at2Qdw6bPONqmejQwvjv5knZP9wKLZvXI0bH0uN2ewPPgx6CGDAq1fXb5
         pq2w==
X-Forwarded-Encrypted: i=1; AL+hErGx7nT8CU3JtJfyTk3vr7I0FNeluBKf+X0Wu0qddhiV/tbg08UEU8DVU5lcuZkcqTUmEowi4HJ6sjLU4vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH41JiakpKvwcnkRYODX/p8j1moXy+tp0fom0NGpT9Vl68T1Jc8
	Goxzrc+mmZIsV2dEFe36YmUhRNwq0zWTYoBD5k9vwpKPkv8sGzAyD2R+HPhnRU4iGZU=
X-Gm-Gg: AZFdTZdfXKJmfWTETMccQi5XV4C9Egp8VbL+qcZ/rLhNn8oyNpV/9JQVMYMek6f5JCb
	w4JvUyaa/8vjrwfKp9tjZisPlK4vb1RfHzLR+xid21LaERc8J5D3+/Y5KuBcdlPfIylB3af0iiS
	gK1hVCs296IhjN24szlQGXN093Uv20yBVtE1wHt4ey0CfFtg7gi2twieAaPaWHGBNW7NUBAmPrJ
	ei0PA87ntQjvRoe4ATsKWI41C4yzMPPbRNfrLaf9NdkZqLv7X0Vc9/XBEj8dA+AGg+SVTpO90FJ
	c8+Un3sXynZUVg4IehaaEgR59X36u2Om9sNxyFFh/WmgI0zT63fiZuREgD+QBcgUYKL/IAamL/O
	ydGeKxgcbOdnaVTZChp/xDlvyzLMlkolOCnhYvILMV1Q7A6mJs6HbO9O22eNoqN0fV/2EmIk/Bh
	R9V2BGNp8mOJCBR2M5+0uABfUigd2CHU5foF7djGGfUUBDIKj80q9x7BP2Ern2EIqoDrCtJAWi/
	Ogqym/WWAuTFw4KrEPzPJ4fLykGQLozqJGsoG+m0Ds2hbVof2GOxf52W947DVa8EEhGc9MJv9nl
	IO81gevA/wrLRipUgc1gdPHDq0RK9IP9sitG+A==
X-Received: by 2002:a05:7300:d516:b0:385:2ea8:aac7 with SMTP id 5a478bee46e88-38742dd6f90mr14928980eec.23.1796545918659;
        Sun, 06 Dec 2026 00:31:58 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm26304932eec.29.2026.12.06.00.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:58 -0800 (PST)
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
Subject: [PATCH v2 2/2] drm/nouveau/dispnv50: read back hardware mode timings on probe
Date: Sun,  6 Dec 2026 05:31:34 -0300
Message-ID: <20261206083134.6503-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
 <20261206083134.6503-1-muniquefeitoz4@gmail.com>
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
initialize timestamping constants, and enable vblank state.

This prevents non-modeset atomic commits (such as
drm_mode_gamma_set_ioctl() from plymouthd) before the first modeset
from seeing adjusted_mode.crtc_clock == 0 and triggering dotclock = 0
errors, drm_vblank.c warnings, and vblank refcount mismatches.

Tested on NVIDIA GF108 (Fermi, dispnv50).

Fixes: 1b477f42285e ("drm/nouveau/kms: Add INHERIT ioctl to nvkm/nvif for reading IOR state")
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..671a77166abdd5 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -2685,6 +2685,50 @@ nv50_display_fini(struct drm_device *dev, bool runtime, bool suspend)
 		cancel_work_sync(&drm->hpd_work);
 }
 
+static void
+nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *armh)
+{
+	struct drm_display_mode *mode = &armh->state.mode;
+	struct nvif_head_state hw;
+	u16 hsync_start, hsync_end, vsync_start, vsync_end;
+	int ret;
+
+	ret = nvif_head_state(&nv50_head(crtc)->base.head, &hw);
+	if (ret)
+		return;
+
+	if (!hw.htotal || !hw.vtotal || !hw.hz ||
+	    hw.hblanks <= hw.hblanke || hw.vblanks <= hw.vblanke ||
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
+	mode->hdisplay = hw.hblanks - hw.hblanke;
+	mode->hsync_start = hsync_start;
+	mode->hsync_end = hsync_end;
+	mode->htotal = hw.htotal;
+
+	mode->vdisplay = hw.vblanks - hw.vblanke;
+	mode->vsync_start = vsync_start;
+	mode->vsync_end = vsync_end;
+	mode->vtotal = hw.vtotal;
+
+	mode->clock = DIV_ROUND_CLOSEST(hw.hz, 1000);
+	mode->type = DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(mode);
+	drm_mode_set_crtcinfo(mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBLE);
+	drm_mode_copy(&armh->state.adjusted_mode, mode);
+	drm_calc_timestamping_constants(crtc, &armh->state.adjusted_mode);
+	drm_crtc_vblank_on(crtc);
+}
+
 static inline void
 nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 			      struct nouveau_encoder *outp)
@@ -2751,6 +2795,7 @@ nv50_display_read_hw_or_state(struct drm_device *dev, struct nv50_disp *disp,
 	armh->state.connector_mask = drm_connector_mask(conn);
 	armh->state.active = true;
 	armh->state.enable = true;
+	nv50_head_read_hw_mode(crtc, armh);
 	pm_runtime_get_noresume(dev->dev);
 
 	outp->crtc = crtc;
-- 
2.56.1

