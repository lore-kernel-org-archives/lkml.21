Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491540;
	b=cN+vE5NeUsxOcB0dHxBF+I1LbL8AVOwQdZk2esVWi3UfsWbX1PZI1WXkyXQSo5pbtCK+
	 VPVFqHDrVcKhD9G2160bclD8TpOyWqo/dIdYviryqJFWIHDOu+fg55ijOMtsC2vU9bWXi
	 xXNoYg9oqKhvPx/46gQ8EahCewdxC54/l55f7QuZy6okKVpzgx1wxRLWnQh91xaw+UOiX
	 2K3ZW9vlgy6ZLNoSK4CTuJf0ofIM3ekBB5uQefP62VcoF6p7otV1kYsSvp/0SUpvgKakA
	 pxoMzTvNT9NXY9YFGQFk+pJlTs1wXRVi9NxpGr5VytO+wTuFytXIBWJKDVm9hzwKiJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tG/rNVqNUIDbJXpj7K5Kj3HT4RZq7GGQ4IYw9D+6f3k=;
	b=D1SsJ3AG+Qj6WdfVDJs3yrspUDHOPNxRR9AxSPMT9llBWu5TPxLfBxX2u+i3kMPUCETP
	 aqxdDQQNNT9NHdAXYAeDWcFl9yVOzlXRiyn9X7NmddX8Qm3uE0KBsSivAp79Z7RNR5Wcl
	 EjcDmx41KrbXYKWY//HqanpuQUrTlTHhl4DmlEYf3/jPAEOvrWSqCvlmCLpe7Ahgqcvyc
	 z+HL4q/oe+zGO2L4GSjKtJM4kUsE1hBvDZyQwWGVhsojMg/X6tLT5YarqWP/2Ta8psHyS
	 hD/f2koQcZhEGVKL9JkMDVrRtK+aEuKUHzqA9+FUr93AL8MFOB5YLOCJIZWOLkZ7ymQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUrBnqCb;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE29606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUrBnqCb
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387504e1934so2118552eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491539; x=1797096339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tG/rNVqNUIDbJXpj7K5Kj3HT4RZq7GGQ4IYw9D+6f3k=;
        b=bUrBnqCb/1NVeY10knKQozTUw16hOn2s1dq+rOnY/fqrBBoR5SuCfVmVHJaKMsbF2L
         B1hc+QNAoXNmzbbhIaBQZqklKiX3GknwiD32ZBDZ4IBh8bplr4Eyb8V3yU7pusnn9UKG
         x2ry46zmGWjBUTI/RtkrqYdNQ9rY3RFimhcgtzYPjwg4rv8+xiSuX54Vbr6fZ6v5Df0E
         6IMdaojx1S2I/RvUOYWBYX05xgCqC2sSpcWRB8ucdIWhoPBvR7M+y6u4eIorQiEjI8Xf
         p44X10p2FyXXFgtAHdquoANVh2WVmGi1CjaZC/VLfVJ6b2S5VXfqLgttvSdUj720NiLK
         IoYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491539; x=1797096339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG/rNVqNUIDbJXpj7K5Kj3HT4RZq7GGQ4IYw9D+6f3k=;
        b=klIlrCIuSRYBo50EOSxP3Bvz/XW+yFMVqWHeQE4CdaYYMEy7Pb89CfWsdtRBbVw9FX
         4Elj3W5n9akKv75v5yRdh+isJ7DaMCryNajWaFZx8XWWY+005tcK37sYDGvGi+iTMJlz
         4+aOG+SFZUdTPIk0fdsVFRI47TJz0L+g93uDrzk2yz0cgkLHUH1o+0nlhhATyFbOTeGx
         MCS75+jmqomcYsmJjIHXFXG4Vezlle90jeV9G702emQ9Zi3JDa95Q95vfy7T18p0Ip8L
         P/M3CyLT4LZjGvhhbz3WKdXzOaNeNitUvZDNMdvZdat0pWU2E+Nru2hZymiXFVZ1GwbL
         wkPQ==
X-Forwarded-Encrypted: i=1; AL+hErGV5on7/CTKAwwPwh5xNHAvQxkalQJgOUD6hIQ8c8N98weREhUk/0hnJmvLyhYbtWxOydFNofXIuvE4/gE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj7+JOQ1pQ32115BFoEemOUIk6WVUWSiVxyWMNVQBodz9wcxRj
	L45OIW/2qi501KJJmgiuH6zfmhrvF2fEJUYvx3Y8SjwEwtX4xbc48hUSufS9uJm01N0=
X-Gm-Gg: AZFdTZfdGN0lFU7dfia91D2rwHRDa292TX4bYsrxSEgopl6kps6vPRjzPIHzLhpc84w
	5Ye1JC53HZ1KIagXjXqaJ4tmDjHcVOvkpLHyMIfEgww0Tk+Sj+HHXGBi0xdduRmavilGOsalGtV
	bAYcR3mBOFsRB6O8hOkCfVUj3Y6sTIrKf33SuJ11dejMkcsqGJG7lr/sl4fRJMowtd/UjdoiwAu
	EDxa9i0sa1gtPvoekxSk3A2Rwtl0IKPM4Fsrfxgj2f82ORHh4Gyct0f7V0MAmtoTfSkNEgdv96A
	P66hdSqRI/k6XTjL68oA3KtCOXWYI5HhvMDtMJvCrc2c4ITHEFFkVzH0x4fevftxfrR0uCYwN6c
	WCI5r+8tOoX5EiBV+9krNJE3CyWaiw7RAwIN1AQDPHrUqVFI/4pzji0xGShh9zuKcOqgkd7v7SE
	85vnAQFgkAk3ZDiBJw/8YYzYAKdvfr5V7VYHhBAkxcXIGPs6d8Go7aZQzWwL/9o3pCMR+JhCIk9
	BK2FmHorb1/EgLbygqTo11MPJZruJ71zS+QekJ8lfixYcSsrY4/XVaQXZEh7uA3piHSbRRYGh+X
	sjIMRpzgopz4kz+eG8A0l/ukIAduhAeSwMfKv897jjpzcP/MHrGXSJdA4/Q=
X-Received: by 2002:a05:7300:4628:b0:385:e4d9:e0e7 with SMTP id 5a478bee46e88-38751fbefd9mr6230075eec.5.1796491538751;
        Sat, 05 Dec 2026 09:25:38 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm21700283eec.13.2026.12.05.09.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:25:38 -0800 (PST)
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
Subject: [PATCH] drm/nouveau/dispnv50: skip vblank and timestamp constants when dotclock is 0
Date: Sat,  5 Dec 2026 14:25:32 -0300
Message-ID: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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

During probe, nv50_display_read_hw_or_state() marks firmware-inherited
active heads as active and enabled without populating mode timings,
leaving adjusted_mode.crtc_clock at 0 until the first modeset.

If a non-modeset atomic commit such as drm_mode_gamma_set_ioctl() from
plymouthd runs before the first modeset, nv50_disp_atomic_commit_tail()
calls drm_atomic_helper_calc_timestamping_constants() and vblank helpers
with crtc_clock == 0, triggering:

  [drm] *ERROR* crtc 62: Can't calculate constants, dotclock = 0!
  WARNING: drivers/gpu/drm/drm_vblank.c:756

Guard drm_calc_timestamping_constants() and the symmetric vblank
on/get/accurate_count/put calls in nv50_disp_atomic_commit_tail() on
adjusted_mode.crtc_clock != 0.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..9d73a31ba21a44 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -2187,7 +2187,11 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_commit *state)
 	drm_atomic_helper_wait_for_dependencies(state);
 	drm_dp_mst_atomic_wait_for_dependencies(state);
 	drm_atomic_helper_update_legacy_modeset_state(dev, state);
-	drm_atomic_helper_calc_timestamping_constants(state);
+	for_each_new_crtc_in_state(state, crtc, new_crtc_state, i) {
+		if (new_crtc_state->enable && new_crtc_state->adjusted_mode.crtc_clock)
+			drm_calc_timestamping_constants(crtc,
+							&new_crtc_state->adjusted_mode);
+	}
 
 	if (atom->lock_core)
 		mutex_lock(&disp->mutex);
@@ -2290,10 +2294,11 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_commit *state)
 
 		if (new_crtc_state->active) {
 			if (!old_crtc_state->active) {
-				drm_crtc_vblank_on(crtc);
+				if (new_crtc_state->adjusted_mode.crtc_clock)
+					drm_crtc_vblank_on(crtc);
 				pm_runtime_get_noresume(dev->dev);
 			}
-			if (new_crtc_state->event)
+			if (new_crtc_state->event && new_crtc_state->adjusted_mode.crtc_clock)
 				drm_crtc_vblank_get(crtc);
 		}
 	}
@@ -2388,14 +2393,14 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_commit *state)
 		if (new_crtc_state->event) {
 			unsigned long flags;
 			/* Get correct count/ts if racing with vblank irq */
-			if (new_crtc_state->active)
+			if (new_crtc_state->active && new_crtc_state->adjusted_mode.crtc_clock)
 				drm_crtc_accurate_vblank_count(crtc);
 			spin_lock_irqsave(&crtc->dev->event_lock, flags);
 			drm_crtc_send_vblank_event(crtc, new_crtc_state->event);
 			spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
 
 			new_crtc_state->event = NULL;
-			if (new_crtc_state->active)
+			if (new_crtc_state->active && new_crtc_state->adjusted_mode.crtc_clock)
 				drm_crtc_vblank_put(crtc);
 		}
 	}
-- 
2.56.1

