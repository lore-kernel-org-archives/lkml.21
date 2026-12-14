Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287075;
	b=emHtcfmsBvxEfkNu4KL3cNgD7pR7r88JxUrD2OoaOkIy1n0f+cnM/ZO/ZSKMd4DNFC3c
	 2iwZ7Esf6GA+ZXDTSyvRPGfF+KzfG/6Rzfa/NJ5uOALNq51Uq8OFkp40Pcc8Rp161Q4xe
	 WdUC+xBFs9lwLe5fQL42yjyFhLyB3W1fGwNOXNXppkAhPV3f3hfKVW0fVMRmCiaFl+CST
	 kMoWVbc7jjAs1BepB4HrSrZc1waf6YTOuww+VIsW6O4UD7ixgyMs0EmuMITYY3M/n8syJ
	 gxu2Q3tf2Nb2uH9SW9cYad+H3jJzFl5uiDKDgNHblntHjWn9JogyWsrbcIWPmrBLWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C5WXNu3bQ6l4ttRXoiO5hLSM1KIFzLSpH/qLBdEv698=;
	b=PwHXTfzNqnFCSWVZ6SOPSGyy6TFsDBhXWazv6oVeEDIYM014iStIIbkYzc4xOtjzmU60
	 ivLyUHBNyP7Hv2l4UgjOvfpwLWF6JYI+DHHq5t3YvLbktjoagxS6PfJygW0RUok0A9gIS
	 m1VIB2B9TwTpdAkZF5AHUDZlx0VGzn14maR5p/Mx37sr3SgEGn3OTOX2yYOb8b8CmgFmT
	 e+yQ7RWYL1BA7N0qpPgZNh4tZTUEeW9trvbY543udg5cUW4EjPJIrhGVc9mci+QaYxUs+
	 a0avpXEh4Z9i1uGkSQrs4pLN9qhmBGLuvOur4dXhRZWXbsN0zOv92Cgv6zUk9UGpvzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dp0Gs9GE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB8D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dp0Gs9GE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so1264535e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287073; x=1797891873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C5WXNu3bQ6l4ttRXoiO5hLSM1KIFzLSpH/qLBdEv698=;
        b=Dp0Gs9GEvd677mZW4Wxh3RKTyxBjfyzcpDz2yNOX8DMqqpyQWBJadKrE1uusCEMRoZ
         ylYRXIyxat+aOE/digsr9Q4Dn/xnTiM5Z3NHOWlpeGb/6jFTRax2yYrTvIjrqBuFese4
         RrTxAB9MaijEO+Vc/4FmEZa9yMvvQIkN/Jb7gVPL/p6dhrmk9xWCLO0D8V+Sz+iLbTc9
         2lr/3fXxP7Xq+VusjD48fh5cidOWFY0mNPpCSBd1LmqazCZSxxLDj1PzR/cyvDuW96YZ
         mAfqNiG66V530l/UImPl6hDJ8kfnLV1LUxb9TYP9LG7nC5gyYAN99WiyHQmALTk9gAr8
         EMEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287073; x=1797891873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C5WXNu3bQ6l4ttRXoiO5hLSM1KIFzLSpH/qLBdEv698=;
        b=pNiPcMuu3/et8kYfMm1W7Rw3AYvN4PYuGy84yN+10iP/xXKvZzRPktYGTw9yI7BBmh
         dR1C8qUJqSw1xffZ8W0UnbfuFwv8U0pt5aXEe+zk8ZP3BKInI40DAo5uw6PdC+S+wXy3
         50TizvqV2UbwKPpIwxdVlz8Z734l4TsE2Beec0kjTbxNXXx4E/7evegIbpaawwE6JlwA
         PasIeX2zJKCz4B7XRqwM9IxA6tSewOgo80ZMaE/3jANgXLtmVwivgNiCOiCqyMlNAcGs
         3F5Kp88hiGSYuZQfF6EwMQUkm7i5AMx0R2rInUcRapEtHEJDISazHpuDgBgYqwzT96a/
         68/g==
X-Gm-Message-State: APuU4Z8b19YYRf8xwANbeCGZnS/xiyHA/g/+ykB4ecO0JYaUfZUXhubW
	R99A4zBlUlU3UQ5yIwUxhmrMipKOxNNGGJg2eG3Jzs+8VRdrz0MzjDwKZiNtBRMjmWQ=
X-Gm-Gg: AZFdTZegQrGObpSpfliqusOZs/h4U2iz28lirFnf6/iWAjHicdRv7Rf793ky7RD1iKO
	I3ORzG+aUqkFS/eNp4ZDfBuEotiMkT1c3XBrt4b2+yBccv+NYns5REIXcjClkPD2lCOTGgSypPs
	vZxWEOThM+aY83kDfhaH8P2ZwxGu+yxV1lZKH6pnsHGqyvEFE70mdctPvP3GIi++QhI4VSnd/+d
	cK3RQdOQXrz5tnBVcafBz107aE2MdXw9UCociDL3N8/cPpFvQVYY34+qRpSiQUhnKhkKq0y/b3v
	EXcK2bnNPmfCkBQhwtDVs8ck6numf5ZDLsv4qFZ3kfbHw5m3fdxYWmgfUVRh048cCAwzb7XdbEn
	dnIgxIk/5t0Lk3457e9Z2vwtegAYP2IcTuhK2bAqniZXJSVALbktWPuaNhY9E89qN7oGwuYSS19
	ePlbkCinUADVfV6D4XbRmVgV0AjbPY/oAaUXHeHGh6CUGthvHQcgXHcSLMXWlwAx5NdW7/cdFC7
	uqwX477lXSR6ErdH1IbRB7V5CHQTL1MwzV1iIkZ34yjZeqE50U7T6mIl8+6CBAwGm/rhHA8c7xh
	Fsi7JeTlETp4vkXjGQdSySPkPIbULDIxrQqXqrOzsCUTvOquJvpZdeymS3zh
X-Received: by 2002:a05:600c:8012:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bc36817ef5mr142787245e9.2.1797287073153;
        Mon, 14 Dec 2026 14:24:33 -0800 (PST)
Received: from alienfox ([2a00:f29:260:a91:a2ac:c1db:ffac:4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm38855475e9.15.2026.12.14.14.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:24:32 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mary Guillemard <mary@mary.zone>,
	nouveau@lists.freedesktop.org,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell
Date: Tue, 15 Dec 2026 02:23:18 +0400
Message-ID: <20261214222318.17420-3-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
References: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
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

When BAR2 is disabled during FBSR resume (while restoring BAR2 page
tables through the BAR0 PRAMIN window), r535_bar_flush() falls back to
g84_bar_flush(), which polls 0x070000 (NV_PFLUSH). That register does not
exist on Hopper+. OpenRM instead flushes FB writes via the
NV_XAL_EP_UFLUSH_FB_FLUSH (0x10f800 / 0x10f804) registers.

Store the hardware flush callback on struct nvkm_bar_func for r535 BAR
instances, add gh100_bar_flush() and gh100_bar_new() using the XAL_EP
UFLUSH registers, and wire GH100, GB10x, and GB20x to gh100_bar_new().

Fixes: 53dac0623853 ("drm/nouveau/gsp: add support for 570.144")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 .../include/nvhw/ref/gh100/pri_nv_xal_ep.h    |  9 ++++
 .../gpu/drm/nouveau/include/nvkm/subdev/bar.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/device/base.c | 16 +++----
 .../gpu/drm/nouveau/nvkm/subdev/bar/Kbuild    |  1 +
 .../gpu/drm/nouveau/nvkm/subdev/bar/gh100.c   | 45 +++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/subdev/bar/priv.h    |  1 +
 .../drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c |  8 ++--
 7 files changed, 71 insertions(+), 11 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c

diff --git a/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h b/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
index 1a891bd33fa3..f534429d4e4b 100644
--- a/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
+++ b/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
@@ -5,6 +5,15 @@
 #ifndef __gh100_pri_nv_xal_ep_h__
 #define __gh100_pri_nv_xal_ep_h__
 
+#define NV_XAL_EP_UFLUSH_FB_FLUSH                                              0x0010f800
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_TOKEN                                              30:0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED                                    0x0010f804
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_TOKEN                                    30:0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS                                  31:31
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS_IDLE                               0x0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS_BUSY                               0x1
+#define NV_XAL_EP_MEMOP_MAX_OUTSTANDING                                               140
+
 #define NV_XAL_EP_BAR0_WINDOW_BASE_SHIFT                                         0x000010
 #define NV_XAL_EP_BAR0_WINDOW_BASE                                                   21:0
 #define NV_XAL_EP_BAR0_WINDOW                                                  0x0010fd40
diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
index 089cbd506f20..15c61a9ac860 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
@@ -35,4 +35,6 @@ int gm107_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct
 int gm20b_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int gv11b_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int tu102_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
+int gh100_bar_new(struct nvkm_device *device, enum nvkm_subdev_type type,
+		  int inst, struct nvkm_bar **pbar);
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
index 472fb3bc6f40..913703d69d6c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
@@ -2710,7 +2710,7 @@ nv177_chipset = {
 static const struct nvkm_device_chip
 nv180_chipset = {
 	.name = "GH100",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fault    = { 0x00000001, tu102_fault_new },
 	.fb       = { 0x00000001, gh100_fb_new },
 	.fsp      = { 0x00000001, gh100_fsp_new },
@@ -2831,7 +2831,7 @@ nv197_chipset = {
 static const struct nvkm_device_chip
 nv1a0_chipset = {
 	.name = "GB100",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb100_fb_new },
 	.fsp      = { 0x00000001, gb100_fsp_new },
 	.gsp      = { 0x00000001, gb100_gsp_new },
@@ -2846,7 +2846,7 @@ nv1a0_chipset = {
 static const struct nvkm_device_chip
 nv1a2_chipset = {
 	.name = "GB102",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb100_fb_new },
 	.fsp      = { 0x00000001, gb100_fsp_new },
 	.gsp      = { 0x00000001, gb100_gsp_new },
@@ -2861,7 +2861,7 @@ nv1a2_chipset = {
 static const struct nvkm_device_chip
 nv1b2_chipset = {
 	.name = "GB202",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2877,7 +2877,7 @@ nv1b2_chipset = {
 static const struct nvkm_device_chip
 nv1b3_chipset = {
 	.name = "GB203",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2893,7 +2893,7 @@ nv1b3_chipset = {
 static const struct nvkm_device_chip
 nv1b5_chipset = {
 	.name = "GB205",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2909,7 +2909,7 @@ nv1b5_chipset = {
 static const struct nvkm_device_chip
 nv1b6_chipset = {
 	.name = "GB206",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2925,7 +2925,7 @@ nv1b6_chipset = {
 static const struct nvkm_device_chip
 nv1b7_chipset = {
 	.name = "GB207",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
index 8faee3317a74..01b3f29ebad2 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
@@ -7,3 +7,4 @@ nvkm-y += nvkm/subdev/bar/gk20a.o
 nvkm-y += nvkm/subdev/bar/gm107.o
 nvkm-y += nvkm/subdev/bar/gm20b.o
 nvkm-y += nvkm/subdev/bar/tu102.o
+nvkm-y += nvkm/subdev/bar/gh100.o
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
new file mode 100644
index 000000000000..a1539d2cdec9
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
@@ -0,0 +1,45 @@
+// SPDX-License-Identifier: MIT
+#include "gf100.h"
+
+#include <nvhw/ref/gh100/pri_nv_xal_ep.h>
+#include <subdev/gsp.h>
+#include <subdev/timer.h>
+
+static void
+gh100_bar_flush(struct nvkm_bar *bar)
+{
+	struct nvkm_device *device = bar->subdev.device;
+	unsigned long flags;
+	u32 token;
+
+	spin_lock_irqsave(&bar->lock, flags);
+	token = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH) & 0x7fffffff;
+	nvkm_msec(device, 2000,
+		u32 done = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED);
+
+		if (!(done & BIT(31)) ||
+		    ((token - (done & 0x7fffffff)) & 0x7fffffff) >
+		    NV_XAL_EP_MEMOP_MAX_OUTSTANDING)
+			break;
+	);
+	spin_unlock_irqrestore(&bar->lock, flags);
+}
+
+static const struct nvkm_bar_func
+gh100_bar = {
+	.dtor = gf100_bar_dtor,
+	.oneinit = gf100_bar_oneinit,
+	.bar1.vmm = gf100_bar_bar1_vmm,
+	.bar2.vmm = gf100_bar_bar2_vmm,
+	.flush = gh100_bar_flush,
+};
+
+int
+gh100_bar_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
+	      struct nvkm_bar **pbar)
+{
+	if (!nvkm_gsp_rm(device->gsp))
+		return -ENODEV;
+
+	return r535_bar_new_(&gh100_bar, device, type, inst, pbar);
+}
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
index 3d9b0c6170b2..a1bde03f6253 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
@@ -23,6 +23,7 @@ struct nvkm_bar_func {
 	} bar1, bar2;
 
 	void (*flush)(struct nvkm_bar *);
+	void (*hw_flush)(struct nvkm_bar *bar);
 };
 
 void nv50_bar_bar1_fini(struct nvkm_bar *);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
index fae08ac3b18c..5a789a58a2c2 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -33,11 +33,12 @@
 static void
 r535_bar_flush(struct nvkm_bar *bar)
 {
-	/* Use NV_PFLUSH in resume path - needed on R570 to flush writes before
-	 * BAR2 page tables have been restored.
+	/* Use the hardware PRI flush in resume path - needed on R570 to flush
+	 * writes before BAR2 page tables have been restored.
 	 */
 	if (unlikely(!bar->bar2)) {
-		g84_bar_flush(bar);
+		if (bar->func->hw_flush)
+			bar->func->hw_flush(bar);
 		return;
 	}
 
@@ -183,6 +184,7 @@ r535_bar_new_(const struct nvkm_bar_func *hw, struct nvkm_device *device,
 	rm->bar2.wait = r535_bar_bar2_wait;
 	rm->bar2.vmm = hw->bar2.vmm;
 	rm->flush = r535_bar_flush;
+	rm->hw_flush = hw->flush;
 
 	ret = gf100_bar_new_(rm, device, type, inst, &bar);
 	if (ret) {
-- 
2.56.1

