Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154151;
	b=i1gRYiN3HKagYuiMO2iKdIl7Tjyfq/BitfI0GrQr23AZ3HQZpzcmapMXZ7NbgqmSU/q7
	 rIkFwr/j9qACki+n/ClUs79ZY37wGQglxxF4jWDq9OD1T5TD0Z21C+VL45Y6Ctb8xOjBm
	 wxafbINY0cqwXrqYwQZLFfSF6Mtld3avDPfH+FVEcc6/MVaYJI5iTwjIFWf95PFIZbCGQ
	 EQ7dolaCbKWWBsrrTLy5DYoLKyOTgGrQv3Qn9+wMXhCpB2fYJg4lRkI2oNJuwfgAX4zw4
	 6xYVhg49faXKpPE9dJH9aUJYmIY0yEPusvZ+SgJc3ajkdD0oJlQ9XTgidIkjyxtMxUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qf6i0cZqfwrP13Rm/xTkMwnOAiCqhXtxKnE9Ph3h52M=;
	b=v4Lkx4K0mfQnVHA5SnQoCe3EI0ehLCP0wI4jRSc8uLRiAtYN4imTqkpwbNQSDl4pzDwa
	 W9oiIxq8onk6+rkvvSsPQJ7mjZGcPh7L0bX4y+kR6oYPl0tv3DVKVROD6uLfJBjFmGoz9
	 H9/3qbh9VW4ZzhMKaxaDNUh+yRUwCQGt0te/5qIyfRBiZx8hzZmetv3pnBtPyK/CoZ7q4
	 jaHV5Gt0MIeq/+xMALZb5aY2+XKHnrr8XmgVeOhqtlkYrVUcUaOR2P3XEcv4IgX3yeN8H
	 bbXLso1VlWH7loiMgOq/QZQiZoiuimzQImAVQDIg7p147NKlWSo67St87NpnLoUd4Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkQY2Krs;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346E8606A338
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346E8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkQY2Krs
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e0b348a05so3353709241.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154150; x=1796758950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qf6i0cZqfwrP13Rm/xTkMwnOAiCqhXtxKnE9Ph3h52M=;
        b=nkQY2KrsRIFuEWesjBkhm6fmfKu1Zvg36Nt0AksSi8AWGDcIESbJhYZl1o5FVZVY4j
         yEO2g5eiEznyX9x8nfDw63+sw9iBTNKrqegEfi0Y9FXiGdvD9NWw7/lbhaB9JbrFFJgr
         R7pn6+ojehDnAD+5yQleRRd16AF1omzIVXFG0ucngWC7sFYVQD79NsD+X5KuvRb9Bg6U
         tHn5aW3l0REIzuV7Qs32E1ZA5kd4rA+Ui7DsMU7UhZ4s/p39ZLE7WOVI8zYPIpHLY+FX
         PmXVU6fLsufqm2oOaDdoG1NSXYIxo9AJpxtrZpzf+0FLqIJnILorKxf2C05TzA5zPH/J
         e8nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154150; x=1796758950;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qf6i0cZqfwrP13Rm/xTkMwnOAiCqhXtxKnE9Ph3h52M=;
        b=O4eD1eV6VkKck4sq5o6fvmznY25Ajld2z2/EnKKql68BGfXoSHBkPVUkBeiPwv6AOz
         33Q8ebO6v6/GhaQe+cX7zhUrtrMQJ8ZYMYky5nWhxVP2QQ050DiFKSWAoS7l//aQF2J1
         oKEDpC1zOLahuM56jPWY/qwii4eRXPUn4ZvBD33OOR2j4+zprnoqtr5+BmmlXzSIioPI
         nU6h0C7TWtGc2E6bF460A1s9Oeen1OHg+2UaGcZwcHTHg4yuvFL8eNIpAy/fgqqDnhU7
         E4YuIm5IBqFt2Pyh789e2Q+EpLg1i04EkTLascYrLJmVyHl2FQmGZ7Rs7kXChsH9La9/
         Zaew==
X-Forwarded-Encrypted: i=1; AL+hErFlA1uq28XNYvrGZFhmdjauwznyR30+1m4LD091OhSqZM04/N38qbqAt/rsviCpiktFZZUEsWQ3CyxgF7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/k8fAFpXpJ66L8CinViljLrG3dUoDb+n/hqtX9Nh9p8CYsQks6
	8Ks12cy+dje3wWPipSPjxe9p6tXOIEnNYN5VbQgepKqqi3m0BTr2kTz+
X-Gm-Gg: AZFdTZdPKNyo6p+oAS2NmC/HWJH7boFJ/COadAy9O4Iq6SkKWkZRSVFj2tDSWXnDtWl
	g0YrAdJ1xPVOS+jVmXFVIEZPhx1KnEMXD7ltsurcaZ20dHUOpTPxA5hx8AIUl0HEzOU1UWut+6T
	VnzkU71TgSc54p5oAXgW+o8dgQhalxPPMAqqqf9oB/AoxypG+4o3pUfEYl4tUq27TcVu9aVyWGS
	/5+wtfLO0b3HuRsu+2N8PAk8kgDMBbDqkd/DTz/wViSTYw3hWW5T132i7WQVX3UI3/zTYxp4j4m
	Vmz5LNONfjgXF7THXRS6V62pNpDYIvRCWkzzWgQ9qN841fqkkRlXgYnU/doAhXZUGOrBniJDBSy
	nV0901BYTSG/BJ5Zst8+GDHVFFipG0cmdldE8++Dz9q2oSiINjXKJLY7uL47TcsBrBV9AkdtEy1
	YZq1Ht2JCtSgRKv0epvk8aDclTPvk2GpTqo/873V/JHyItlE+O+6BA4Iwc+3zLBC3zGHPPkkN3r
	Sn61MqvrYDjvLEiu1bxdv/ykGmcTphheYtdgPT2gkj0g64qZI1yXt1oSusUsW7UGMO4BKVsjpVL
	2dsKPfJSGmvhpPcCTdhYMmwq5TVgiWphpWPPS+JWxjnFDwqi09Qnx3NQ8IA=
X-Received: by 2002:a05:6102:4b06:b0:7d2:8dd0:301 with SMTP id ada2fe7eead31-7d7395cf0e3mr25746857137.29.1796154149975;
        Tue, 01 Dec 2026 11:42:29 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e81cee49sm40432237137.8.2026.12.01.11.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:29 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH] drm/nouveau/dispnv50: use exponential backoff when polling display notifiers
Date: Tue,  1 Dec 2026 16:42:23 -0300
Message-ID: <20261201194223.3802-1-muniquefeitoz4@gmail.com>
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

The dispnv50 notifier wait helpers (base507c_ntfy_wait_begun(),
core507d_ntfy_wait_done(), corec37d_ntfy_wait_done(),
ovly827e_ntfy_wait_begun(), and the core507d/core907d caps_init waits)
poll in a nvif_msec(..., 2000ULL, ...) loop using a fixed
usleep_range(1, 2).

Because display flip/update notifiers can take milliseconds (up to a full
vblank interval), waking every 1-2 us causes excessive hrtimer churn,
context switches, and repeated nvif_device_time() -> nvkm_udevice_mthd()
-> nv04_timer_read() PCIe MMIO reads on pre-Volta GPUs.

Introduce nv50_disp_ntfy_wait() in disp.h using exponential backoff
starting at 10 us and doubling up to 500 us. The fast path (notifier
already signaled on the first check) remains unchanged with zero sleeps.

Measured on an AMD Ryzen 5 5500 + NVIDIA GeForce GT 730 (GF108) running
v7.4.0-rc1 with clocksource=tsc during 10s of 'vblank_mode=0 glmark2'
(perf record -F 999 -a -g; perf stat -e cycles,context-switches,timer:hrtimer_start):

  Metric                         Before          After
  nv50_disp_atomic_commit_tail   35.02%          1.50%
  base507c_ntfy_wait_begun       31.62%          0.66%
  nvkm_udevice_mthd               2.46%          0.04%
  Total CPU cycles (10s)         27,233,642,404  13,252,205,119 (-51.3%)
  context-switches (10s)         895,686         138,650        (-84.5%)
  timer:hrtimer_start (10s)      504,206         129,581        (-74.3%)

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/base507c.c |  7 ++-----
 drivers/gpu/drm/nouveau/dispnv50/core507d.c | 16 +++++-----------
 drivers/gpu/drm/nouveau/dispnv50/core907d.c |  9 +++------
 drivers/gpu/drm/nouveau/dispnv50/corec37d.c |  7 ++-----
 drivers/gpu/drm/nouveau/dispnv50/disp.h     | 19 +++++++++++++++++++
 drivers/gpu/drm/nouveau/dispnv50/ovly827e.c |  7 ++-----
 6 files changed, 33 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/base507c.c b/drivers/gpu/drm/nouveau/dispnv50/base507c.c
index 41b648ab3c5e57..2f7ac655db898d 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/base507c.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/base507c.c
@@ -147,11 +147,8 @@ int
 base507c_ntfy_wait_begun(struct nouveau_bo *bo, u32 offset,
 			 struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_BASE_NOTIFIER_1, _0, STATUS, ==, BEGUN))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_BASE_NOTIFIER_1, _0, STATUS, ==, BEGUN));
 	return time < 0 ? time : 0;
 }
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/core507d.c b/drivers/gpu/drm/nouveau/dispnv50/core507d.c
index 46c94548052259..afd6fb87eeb5cb 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/core507d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/core507d.c
@@ -62,11 +62,8 @@ int
 core507d_ntfy_wait_done(struct nouveau_bo *bo, u32 offset,
 			struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_CORE_NOTIFIER_1, COMPLETION_0, DONE, ==, TRUE))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_CORE_NOTIFIER_1, COMPLETION_0, DONE, ==, TRUE));
 	return time < 0 ? time : 0;
 }
 
@@ -115,12 +112,9 @@ core507d_caps_init(struct nouveau_drm *drm, struct nv50_disp *disp)
 	if (ret < 0)
 		return ret;
 
-	time = nvif_msec(core->chan.base.device, 2000ULL,
-			 if (NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
-				       NV_DISP_CORE_NOTIFIER_1, CAPABILITIES_1, DONE, ==, TRUE))
-				 break;
-			 usleep_range(1, 2);
-			 );
+	time = nv50_disp_ntfy_wait(core->chan.base.device,
+		NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
+			  NV_DISP_CORE_NOTIFIER_1, CAPABILITIES_1, DONE, ==, TRUE));
 	if (time < 0)
 		NV_ERROR(drm, "core caps notifier timeout\n");
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/core907d.c b/drivers/gpu/drm/nouveau/dispnv50/core907d.c
index 8564d4dffaff0a..ca5f9692ef9df6 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/core907d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/core907d.c
@@ -44,12 +44,9 @@ core907d_caps_init(struct nouveau_drm *drm, struct nv50_disp *disp)
 	if (ret < 0)
 		return ret;
 
-	time = nvif_msec(core->chan.base.device, 2000ULL,
-			 if (NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
-				       NV907D_CORE_NOTIFIER_3, CAPABILITIES_4, DONE, ==, TRUE))
-				 break;
-			 usleep_range(1, 2);
-			 );
+	time = nv50_disp_ntfy_wait(core->chan.base.device,
+		NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
+			  NV907D_CORE_NOTIFIER_3, CAPABILITIES_4, DONE, ==, TRUE));
 	if (time < 0)
 		NV_ERROR(drm, "core caps notifier timeout\n");
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
index 83eec2f091f02e..ccf3e441ee8dca 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
@@ -82,11 +82,8 @@ int
 corec37d_ntfy_wait_done(struct nouveau_bo *bo, u32 offset,
 			struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_NOTIFIER, _0, STATUS, ==, FINISHED))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_NOTIFIER, _0, STATUS, ==, FINISHED));
 	return time < 0 ? time : 0;
 }
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.h b/drivers/gpu/drm/nouveau/dispnv50/disp.h
index 5d998f0319dcc2..b98e183d4e12a8 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.h
@@ -1,8 +1,11 @@
 #ifndef __NV50_KMS_H__
 #define __NV50_KMS_H__
+#include <linux/delay.h>
+#include <linux/minmax.h>
 #include <linux/workqueue.h>
 #include <nvif/mem.h>
 #include <nvif/push.h>
+#include <nvif/timer.h>
 
 #include "nouveau_display.h"
 
@@ -105,4 +108,20 @@ extern const u64 disp50xx_modifiers[];
 extern const u64 disp90xx_modifiers[];
 extern const u64 wndwc57e_modifiers[];
 extern const u64 wndwca7e_modifiers[];
+
+/*
+ * Display notifiers (flip/update completion) can take up to a full frame
+ * (~16 ms) to signal. Back off the sleep interval exponentially instead of
+ * polling every 1-2 us, avoiding excessive hrtimer churn and PTIMER MMIO
+ * reads on pre-Volta GPUs.
+ */
+#define nv50_disp_ntfy_wait(device, cond) ({					\
+	unsigned long _delay_us = 10;						\
+	nvif_msec((device), 2000ULL,						\
+		if (cond)							\
+			break;							\
+		usleep_range(_delay_us, _delay_us * 2);				\
+		_delay_us = min(_delay_us * 2, 500UL);				\
+	);									\
+})
 #endif
diff --git a/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c b/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c
index a5ae22ed663d7d..06d6a74b0e3cbb 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c
@@ -69,11 +69,8 @@ int
 ovly827e_ntfy_wait_begun(struct nouveau_bo *bo, u32 offset,
 			 struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_NOTIFICATION_1, _3, STATUS, ==, BEGUN))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_NOTIFICATION_1, _3, STATUS, ==, BEGUN));
 	return time < 0 ? time : 0;
 }
 
-- 
2.56.1

