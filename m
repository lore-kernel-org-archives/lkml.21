Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601680;
	b=M5W5pZEct8jrtNwwIKus2APgwOxA0F55n6EXEsIrdxiz655m8SoQwwY9a0Lw8aqQ3wEN
	 PI6PzC1Bv9Mx3AnF1C/2FbEo/5hLNWMUq2Tn2K2Em1SVGSFPAA9OpqxFPomdgLQNclFHn
	 bNONNw9SLtu/JkX63Ak/49ddpxHzWBsIWLI2aFLomhWjrQVMPZFzr8YW6eyGbmxxw0rjo
	 9SaJbKEUOw5h6IqSJZAs7UwaMsNt9PILGklH64RjOMWL+ehZI4kTdbdEkmzHxA0K2L9bO
	 WPt7Kvdyal/PpWzMKeZ7hp9MhCBYnkvubK/E+6mdsfsNyTN4rw5ziV/y08WS33ag22g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601680;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cqwZ7hul6cpsY2Nnv3RlOTtPCHV5gX8Ri9hcj79tTro=;
	b=MXvpfDwEYAEe0/3duWIVqNSyNDwSHOwu9R4kXdOfLit8Zz6MsabXXzjKULQqhvjGyspC
	 YTjdXjJSPLtPfsxrFUqGdW3vs3F8hYxOl9bw0erawKXwR5tWZ2+m3fCB/T3+sAiX8P3Fd
	 uKzzOmm2xPk5nNs6OYafitkIX0kwf8ereuPIQ/5pPpyec/B7fa2QDKBkPGxso1a3IApD8
	 8oG0Jp0uqw6J+XxyzStOF8S+4kWVYa7jrQx1C0qoeoRTEgXfbgIm2YyXvR3p3MNSFFbb+
	 Zzco7mbwe/yTZFuf3cAYb8KT3spFAtaHV8f2Y8B7Ze4Ah7YVIFBdKwUcqqqQ8og3+lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRTvw2e0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A504A606A6A4;
	Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRTvw2e0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797601680;
	b=b/MRwx9+U31m2D1ZthViLVl3Dlir+wXMSfiXrSTWZ49QwFp19QEe/K34+9Sut7dJPSpm
	 bdsCLrfY/LR1Zi/KUxQfUMQsymmwh8+42uzLf5wUvff19b4UHJvP+h3bVzL2zQ1f7Ul9F
	 LzGUAC8cBqyDxKgUVtylPS4TsluVMwgeaMbS0aZ3o8VQZgXL4TRd5GM9JRlCGbez+mmY+
	 XNkMSmR5AG/O3zPinT0rC77M/UOdcGs9kz7YIsmZfZJePIJeRjfno5HgB6Fnmpt6CXfXf
	 nQGFeh5wkKMaI4qDjVxhtkoD9Dqz/1jn/QCexgS7JqYaDwUZfhsDHBRsQPEIQgqV4wg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601680;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cqwZ7hul6cpsY2Nnv3RlOTtPCHV5gX8Ri9hcj79tTro=;
	b=2R6fsCvXD3rxdjgAsPBP2fK/sB/xMLs3u4kLTzyS/P167bThsxitne5xNxypq2eYRV7l
	 55KEhQPYT551B44DA5s3ZQJdsTHmmNhUVgpW0DHeAoZvd85JB5PEPHniN5/avGTGEAAaT
	 RgyrQXQDVvt7jAT9MpriZocEc0IW5ehFbqkZUGhJCBTh/2KFDnViWufDBUneMr5giSAF9
	 tIB901IgxMaw9HJhULxtTjVW3Kn1WN67Q3jR8vOYeMiJQM53zUTmh83tZ9L2oWmhIuEfB
	 bTJlQqNmTUaz06ZTHf9UAWTkVx6BExA5e4NtZBoae8T7mKXKqV8dhhc7ALVkKPT91XA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9982B1F00AEC;
	Fri, 18 Dec 2026 13:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601680;
	bh=cqwZ7hul6cpsY2Nnv3RlOTtPCHV5gX8Ri9hcj79tTro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VRTvw2e0VkEroDXIn+JEHfP6khNAZlbS7Lu6UHNs7Q8yYjo8PtCeBIwsJYtNXHplv
	 fr/c3aAR5OB/mJPXfxcm8KeRyRpLB7d6jBrWQzeiWVQdXXc0QL8YHlUv2UIKh4NAfd
	 kV5KuIgR92pPCNtwW9RjzldcQl9I1iU2nQh/samCyHeDOTbYzK5iyZj/FKmAFJdEY5
	 S81Ccch/4WSjo9CjW22eop/5YvKNWEstZpWUWLWlz98l21G0ngsb3s/k0oxgeK2D1v
	 t8bHYi/e/2vJS9eofG3hN2x8qyO0DShQqPZDwd0J42EbAWcKmLGg2yL77ytwOiHyc5
	 TGOjLJTwPsPXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF98F5531E;
	Fri, 18 Dec 2026 13:47:58 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:47:58 +0000
Subject: [PATCH 07/20] drm/meson: introduce VPU pipeline definitions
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
Message-Id: <20261218-meson-vpu-pipeline-v1-7-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
In-Reply-To: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=3687;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=Gqo7UXnLxFPxRDKG1iO3XaPfLPWQ2Tzvzhi9rK2o5ww=;
 b=CkOKVDKhyJurHFwa0ZalTXfPcqfUaVOwlo7Efin8OeU8tO8PLysncyi+nK7xbyI2ezsM63Eey
 UDIR1w4POpmA9iG5tFkPJ5dRkRPxbU/mJwP60nrJzoYR4uB7HHxV07d
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
Reply-To: ao.xu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Ao Xu <ao.xu@amlogic.com>

Introduce the VPU pipeline and pipeline state structures.

Define the pipeline topology, block management and pipeline state
interfaces used to represent the display processing path.

The pipeline state provides a central place to track the state of hardware
blocks involved in an atomic display update.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/meson_pipeline.h | 113 +++++++++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_pipeline.h b/drivers/gpu/drm/meson/meson_pipeline.h
new file mode 100644
index 000000000000..4b7cba18f541
--- /dev/null
+++ b/drivers/gpu/drm/meson/meson_pipeline.h
@@ -0,0 +1,113 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Copyright (c) 2026 Amlogic, Inc. All rights reserved.
+ * Author: Ao Xu <ao.xu@amlogic.com>
+ *
+ * Written by:
+ *     Ao Xu <ao.xu@amlogic.com>
+ */
+
+#ifndef __MESON_PIPELINE_H
+#define __MESON_PIPELINE_H
+
+#include <drm/drm_atomic.h>
+
+struct meson_canvas;
+struct drm_crtc;
+struct meson_vpu_block;
+struct meson_vpu_block_state;
+struct meson_vpu_data;
+struct meson_rdma_channel;
+
+#define MESON_MAX_CRTC  3
+#define MESON_MAX_PLANES  4
+
+#define OSD_CANVAS_NUM  2
+#define VD_CANVAS_NUM  6
+
+/*
+ * One pipeline per CRTC
+ */
+struct meson_vpu_pipeline {
+	u32 pipe_index;
+	const struct meson_vpu_pipeline_desc *desc;
+	struct drm_crtc *crtc;
+	struct meson_vpu_block *blocks;
+	u32 num_blocks;
+	struct meson_rdma_channel *rdma_handle;
+
+	struct meson_canvas *canvas;
+	u8 canvas_osd[OSD_CANVAS_NUM];
+	u8 canvas_vd[VD_CANVAS_NUM];
+	u8 osd_front_idx;
+	u8 front_idx;
+};
+
+/*
+ * One pipeline_state per atomic commit
+ */
+/*
+ * meson vpu plane info
+ */
+struct meson_vpu_plane_info {
+	struct drm_framebuffer *fb;
+	u32 format;
+	u64 phy_addr;
+	u32 src_x;
+	u32 src_y;
+	u32 src_w;
+	u32 src_h;
+
+	u32 dst_x;
+	u32 dst_y;
+	u32 dst_w;
+	u32 dst_h;
+
+	u32 fb_w;
+	u32 fb_h;
+	u32 mode_width;
+	u32 mode_height;
+	u8 global_alpha;
+	u8 pixel_blend;
+
+	u8 zorder;
+
+	bool enable;
+	bool interlace;
+};
+
+struct meson_vpu_pipeline_state {
+	struct meson_vpu_plane_info plane_info[MESON_MAX_PLANES];
+	u32 plane_mask;
+	u64 block_mask;
+	u32 updated_planes;
+	u32 disabled_planes;
+	bool committed;
+	struct meson_vpu_pipeline *pipeline;
+};
+
+/* lifecycle */
+int meson_vpu_pipeline_init(struct device *dev, struct meson_vpu_pipeline *pipeline,
+			    const struct meson_vpu_pipeline_desc *desc,
+			    const struct meson_vpu_data *data);
+void meson_vpu_pipeline_destroy(struct meson_vpu_pipeline *pipe);
+
+/* core ops */
+void meson_vpu_pipeline_plane_update(struct meson_vpu_pipeline_state *pipe_state,
+				     unsigned int plane_index);
+void meson_vpu_pipeline_plane_disable(struct meson_vpu_pipeline_state *pipe_state,
+				      unsigned int plane_index);
+int meson_vpu_pipeline_init_block(struct meson_vpu_pipeline *pipe);
+int meson_vpu_pipeline_atomic_check(struct meson_vpu_pipeline *pipe,
+				    struct meson_vpu_pipeline_state *pipe_state,
+				    struct drm_atomic_commit *state);
+bool meson_vpu_pipeline_format_mod_supported(struct meson_vpu_pipeline *pipe,
+					     u32 format, u64 modifier);
+void meson_vpu_pipeline_atomic_commit(struct meson_vpu_pipeline *pipe,
+				      struct meson_vpu_pipeline_state *old_state,
+				      struct meson_vpu_pipeline_state *new_state);
+
+int meson_alloc_canvases(struct meson_canvas *canvas, u8 *ids, int count);
+void meson_free_canvases(struct meson_canvas *canvas, u8 *ids, int count);
+
+#endif

-- 
2.53.0


