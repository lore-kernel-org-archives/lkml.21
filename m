Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796589283;
	b=W8Ds5GkA9wSqSypqlMo8+Nr8h55GFwbhDDg5Yo8U5KlRvLVzIuJhH9CXYoQlEldoyp9U
	 OV4+QQD1e4j77C/a/lNrDFlOyecyYtfOK53j3tL6LxN02jNJ7rdGeZC2IsRV9wMhCYiAG
	 Wox1RzXacSQaIyV1M26jlsXFYZX1GnFXTwdW/VCJILyWXcG1k9UA5SSrd/ctqzhJBs6wJ
	 O/DPdwhSXOWVAOVycxx4ayZUaJi6EwkM5aS7QZTgjEkgD3+MtnHI56J97izYovEq7XYFj
	 sqV8TdskVMGQjjxprCCb+741yE8GwaTkhLXs7n3qqfZICXVSeKQ+EQSBFFrwLipRvtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90hDCSWEbdK/LRFDkM/0ya0MycujUn0nRPVTabgKr2g=;
	b=PCn3m4ijWoS/4FfNJN3S5q1mr4jscDgAeAe6lKk3OEspuDJIiHSL8qu9bH4LE4sbRMEJ
	 D4brRf45OSvE3roEiADR9lTVYnUTrQ0ZtgMzbTPUQ6+EK7++1rbU+ssWrZ+2YoqTNnRTW
	 NL/sGP4emLj9/xrqtSuk4f4HIW0H9YXMjkGoIlgoxdphyHSwCbqQBEa7q+9Dy7lGRBabv
	 3AawMy9fTfcZI5kqfszs/5AyWKmGzQTxhjTyXJO6xBbxdof7V4W1dcTcpE6GSRK0Kzn4y
	 vJXqbBDxLj8Cmf3JlURObJiGtchAiouPU2z2GufkvGV0tF1cspfO/piS7uhTICnukzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMJ0VaNw;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987FD606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMJ0VaNw
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385c497bf94so802813eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796589282; x=1797194082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=90hDCSWEbdK/LRFDkM/0ya0MycujUn0nRPVTabgKr2g=;
        b=FMJ0VaNw83QAWI4VMWjI+q9nKCsmZon1lQP74ka0EuwzMgf/m8SGMsvQox1MVi5Ou5
         6Wji5Kt7RVcBYZxBuBD/UfwfjWXm8fztVDU5jIe33lI4u5c9JdGmj9kscFN3A4Z26faj
         HtNW+68h50MSEowGCKsqxKzp+kcLoKw8/2JZOdxZhB2ZaY2Ggry+ZJW2oNP33UmSkXjw
         pAtPe7xsIjftQjxu6WJ2iTwhDcVQ9m25uk7q/l65qURgMgGlr06vxFZ8fza+veXZ6i3v
         N845Ennfeb1mkcV2uorwWmZ/G0P0HGPBPFwzt9/xkkc1Q5toXY3+qV4JuG7tEqtJPquo
         SNIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796589282; x=1797194082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90hDCSWEbdK/LRFDkM/0ya0MycujUn0nRPVTabgKr2g=;
        b=RgILs38bx7Tsxcw8XH3ZvQ48GVZcAo9Bp0DiqBNj5rNuhEbeF0Zahnu7iXSLjH3vnF
         GDUrFPi2A7T/dU3S+wAlmTcynRL9qm1g8QcMGxCr2aB3NzKSv8nnj1iXj+OdnYXKSzTW
         AUJ7m3ipEiWI351qI6JQ/ePhZE7U5QL90VCd7bViff/HXM4NZUiQlVETSFXX97NNip3J
         1rLJ8Lb0itnIM/CJCsSiXBr/XsnZN0T8x2g7bg0WP8o3DuFh9j5UnXwJ4UdxwMrn16vS
         x6mByFBC6zRh9DEje7PprVwHa7G0LlqG1PATqIhnduomLyI2EQp1HGCq5/Ix23ubzTGR
         OOTg==
X-Forwarded-Encrypted: i=1; AL+hErGzcghQDshfcFgkyebPauFXHIIDM7P453l68P/xC1VchakPFVqutwYpU/yn/zKf0/BHxmN/E06l47aMN3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzZ0h/rmHgTKbL0Z65XGNGJBsOEFAWve9FOm5h7+7xgqAk6/Ks
	qQIslVE7Jy5DxLEfzpwoJnTVhEdrzsMZ7JW5V/RJh7zyZb1M5l+buczu
X-Gm-Gg: AZFdTZfIuQGDPiOGmx9xZd6eUjxX2UNvF444lhfBnC4+k/zKlvlE4SUFYnMidAHju+r
	eY3a7rIu3C30CtP1rg6ieD9Zjo86fSNNJI9fLpV1LmdGXR7fBhAhFIBN/7kMyXOp7/G/a5mXQoZ
	DT60bvcKSQtbqjDJBBRVk0zte1wm7G5pW+ni52f7korwjKdtV18rpe1XAsqCJ32Gh67vi8Lxmls
	5gcD0AKI9o0IAe+YNjj1NvvC5zZ0OjkP7ToG35CCpAz6/qncaO66erF1o8Eqeu6h9ksVpkDlBDk
	97cnwC5rnO6ybUxtqwTpO8A81wBbfsI25L4qtmVlTUehh0FzH5AyiIERM1Y5ltn22yHsHhnx70M
	SylY6wW06QQWycS6hrsnCAT9P7lVIwf+0wU6TNPh1GHYVGpov5UczJycJ9y/Ax9mBLgjGpkwJoQ
	clb5BjWb6fnBZoWsymFxHc4fzzb5JmuCNBOduMFSjPpCst4nO/qHqiVI9pfkO5l/v+MONd8l35c
	/9aJYFvxrDkCoSTZpfwCMHOx0JosKt3qznI05KWUNuA2heSrPP7Mv4ZT+lzRy+JtU2fCTF6osdF
	KC4p0HeiYPu3eryUL3tPNQC9NQx2AxcrWmkoAQ==
X-Received: by 2002:a05:7300:cc98:b0:358:3426:d601 with SMTP id 5a478bee46e88-3875200e910mr9065382eec.2.1796589281609;
        Sun, 06 Dec 2026 12:34:41 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm35698185eec.23.2026.12.06.12.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:34:41 -0800 (PST)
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
Subject: [PATCH] drm/nouveau/dispnv50: support premultiplied alpha cursor blending
Date: Sun,  6 Dec 2026 17:34:30 -0300
Message-ID: <20261206203430.3754-1-muniquefeitoz4@gmail.com>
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

Hook up DRM_MODE_BLEND_PREMULTI alongside DRM_MODE_BLEND_COVERAGE on
dispnv50 cursor planes across NV50, G82, GF119, GK104, GV100+ and
GB202+ heads.

Also fix GV100+ (headc37d_curs_set) and GB202+ (headca7d_curs_set),
which previously hard-coded K1 (premultiplied) cursor color factor
selection even though only DRM_MODE_BLEND_COVERAGE was advertised.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/atom.h     |  1 +
 drivers/gpu/drm/nouveau/dispnv50/curs507a.c | 15 +++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head507d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/head827d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/head907d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/head917d.c |  5 ++++-
 drivers/gpu/drm/nouveau/dispnv50/headc37d.c |  7 +++++--
 drivers/gpu/drm/nouveau/dispnv50/headca7d.c |  7 +++++--
 8 files changed, 40 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/atom.h b/drivers/gpu/drm/nouveau/dispnv50/atom.h
index c34a42ea9ac470..130f74be5ac24a 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/atom.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/atom.h
@@ -86,6 +86,7 @@ struct nv50_head_atom {
 		u64 offset:40;
 		u8  layout:2;
 		u8  format:8;
+		bool premulti:1;
 	} curs;
 
 	struct {
diff --git a/drivers/gpu/drm/nouveau/dispnv50/curs507a.c b/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
index 5f2ff40388e7f6..bc388b93b45e35 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/curs507a.c
@@ -151,6 +151,17 @@ curs507a_acquire(struct nv50_wndw *wndw, struct nv50_wndw_atom *asyw,
 		return ret;
 	}
 
+	switch (asyw->state.pixel_blend_mode) {
+	case DRM_MODE_BLEND_PREMULTI:
+		asyh->curs.premulti = true;
+		break;
+	case DRM_MODE_BLEND_COVERAGE:
+		asyh->curs.premulti = false;
+		break;
+	default:
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
@@ -165,8 +176,8 @@ curs507a_wndw = {
 	.acquire = curs507a_acquire,
 	.release = curs507a_release,
 	.prepare = curs507a_prepare,
-	// TODO: Cursors also support premulti, but we haven't hooked it up anywhere yet.
-	.blend_modes = BIT(DRM_MODE_BLEND_COVERAGE),
+	.blend_modes = BIT(DRM_MODE_BLEND_PREMULTI) |
+		       BIT(DRM_MODE_BLEND_COVERAGE),
 };
 
 int
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head507d.c b/drivers/gpu/drm/nouveau/dispnv50/head507d.c
index 7fa1e0279d7df3..2e005eb8571d4e 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head507d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head507d.c
@@ -152,7 +152,10 @@ head507d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV507D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND) |
+		  NVVAL(NV507D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV507D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV507D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND) |
 		  NVDEF(NV507D, HEAD_SET_CONTROL_CURSOR, SUB_OWNER, NONE),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head827d.c b/drivers/gpu/drm/nouveau/dispnv50/head827d.c
index 1545d576fe9c69..482f46b2cd7d45 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head827d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head827d.c
@@ -61,7 +61,10 @@ head827d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV827D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND) |
+		  NVVAL(NV827D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV827D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV827D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND) |
 		  NVDEF(NV827D, HEAD_SET_CONTROL_CURSOR, SUB_OWNER, NONE),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head907d.c b/drivers/gpu/drm/nouveau/dispnv50/head907d.c
index 6c9e0438e55c35..52be00ed6fc67b 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head907d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head907d.c
@@ -184,7 +184,10 @@ head907d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV907D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND),
+		  NVVAL(NV907D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV907D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV907D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head917d.c b/drivers/gpu/drm/nouveau/dispnv50/head917d.c
index 2d9aee0505100d..3fc917dab5241e 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head917d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head917d.c
@@ -91,7 +91,10 @@ head917d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, SIZE, asyh->curs.layout) |
 		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_X, 0) |
 		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, HOT_SPOT_Y, 0) |
-		  NVDEF(NV917D, HEAD_SET_CONTROL_CURSOR, COMPOSITION, ALPHA_BLEND),
+		  NVVAL(NV917D, HEAD_SET_CONTROL_CURSOR, COMPOSITION,
+			asyh->curs.premulti ?
+			NV917D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_PREMULT_ALPHA_BLEND :
+			NV917D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_ALPHA_BLEND),
 
 				HEAD_SET_OFFSET_CURSOR(i), asyh->curs.offset >> 8);
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/headc37d.c b/drivers/gpu/drm/nouveau/dispnv50/headc37d.c
index 2bcb3790fc10b0..0020c2df4e665c 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/headc37d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/headc37d.c
@@ -123,6 +123,9 @@ int
 headc37d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 {
 	struct nvif_push *push = &nv50_disp(head->base.base.dev)->core->chan.push;
+	const u32 factor = asyh->curs.premulti ?
+		NVC37D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1 :
+		NVC37D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1_TIMES_SRC;
 	const int i = head->base.index;
 	int ret;
 
@@ -139,8 +142,8 @@ headc37d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 
 				HEAD_SET_CONTROL_CURSOR_COMPOSITION(i),
 		  NVVAL(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, K1, 0xff) |
-		  NVDEF(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
-								     K1) |
+		  NVVAL(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
+			factor) |
 		  NVDEF(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, VIEWPORT_COLOR_FACTOR_SELECT,
 								     NEG_K1_TIMES_SRC) |
 		  NVDEF(NVC37D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, MODE, BLEND));
diff --git a/drivers/gpu/drm/nouveau/dispnv50/headca7d.c b/drivers/gpu/drm/nouveau/dispnv50/headca7d.c
index 678cbc78ca9f07..c99ec5609699f6 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/headca7d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/headca7d.c
@@ -134,6 +134,9 @@ headca7d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 	struct nvif_push *push = &head->disp->core->chan.push;
 	const u32 curs_hi = upper_32_bits(asyh->curs.offset);
 	const u32 curs_lo = lower_32_bits(asyh->curs.offset);
+	const u32 factor = asyh->curs.premulti ?
+		NVCA7D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1 :
+		NVCA7D_HEAD_SET_CONTROL_CURSOR_COMPOSITION_CURSOR_COLOR_FACTOR_SELECT_K1_TIMES_SRC;
 	const int i = head->base.index;
 	int ret;
 
@@ -157,8 +160,8 @@ headca7d_curs_set(struct nv50_head *head, struct nv50_head_atom *asyh)
 
 				HEAD_SET_CONTROL_CURSOR_COMPOSITION(i),
 		  NVVAL(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, K1, 0xff) |
-		  NVDEF(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
-								     K1) |
+		  NVVAL(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, CURSOR_COLOR_FACTOR_SELECT,
+			factor) |
 		  NVDEF(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, VIEWPORT_COLOR_FACTOR_SELECT,
 								     NEG_K1_TIMES_SRC) |
 		  NVDEF(NVCA7D, HEAD_SET_CONTROL_CURSOR_COMPOSITION, MODE, BLEND));
-- 
2.56.1

