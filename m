Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572976;
	b=3bgJitfj63jkihOVUlmtelTdI8CDDpBozTQkoTdmTfUJLgIWK/5m02wvXDcCD18rGNgb
	 hPTis+a6Vd4KVMGpPAdqTbrfRu8DxgGCAK3y+Jl0Pc5tcfwlEtnRypu0tCwLHrKaxfzBY
	 35J5sLLhVmeU70y0FQDduzwK2JKcODrBoWEqDx/WiOPmXkMsgY4XuP7W34EXj6adxLVX3
	 Z+tDfV1E02qLo3VGocIrQu0jJ5726gmuF4Qgql09HgV/h8LnEh1HIfyDxuhATNUasqi/u
	 /FCqIF6uDsIlHhwAsxT3Hek5Zw1GBUmF9AVDRMxOmYxuFCkOTHLEehps+t/RoXHpCEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/qVBuLMVjpxuxPwbriYPnsIvDFt8Rr2Ms+pgnahFH90=;
	b=X1zN8CYeS9Xv9RGw7Ra9ugL/2+6woXFIENAlkcED0hxqC6/7paqccCi99+kAvs4tW98W
	 tcNZUXxhnMdu8n32Zq7IUn9wyfpgicSK+zaY8+3BHI7PS9z5U/FY5kbfPYOTfCfhcSmcg
	 i9CRKMAUun0ozjw0gDzAfzWbKPyXhrscXOpE6KEY2IuhXAo8t4r991FRJapEwSMjJLjNG
	 HAmAyvpJGo2PFK1k1mf9SHNj/bXyNKOjcIXIqqQsmAGaUNeB29HQiHDHdMgaxawXcMv1L
	 JUnrR9PftXYz4vEkOvzOHi0PQzJOF9W/xU194fENXl27XEqlIttkpVX6XqOJ6o+q82w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fr/5N1Ki";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147B6606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 147B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fr/5N1Ki
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so3112247eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572975; x=1797177775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qVBuLMVjpxuxPwbriYPnsIvDFt8Rr2Ms+pgnahFH90=;
        b=fr/5N1KiNPHdKQb7iXfomf6VJ73FJkk1HVLb2SsQZKSdmZmFxPKNQmMkUOyK2S0uoV
         H4wj9zWZdc+boL2qfTAgcOVE+huZPfDca1vnQPBZU5MTExc5Gm0BxqFy1AiQL9RWt2+S
         19mE5qxL6SAq7/IINUsHE0pBvMb5LhjJw66MtnDJltZcIPLP88IuCjfCXNXA5qhM93LR
         mRSpDEQsf+gPt/RoQjZ2ZiVRlHR4z8KlhHICLKmc8EM0dNAUVuzIN5dx56XJ/4lCV9T/
         H5G2pP82DHUrxNVUCh/XxZ3rZPUmnUq0YHuaH2PuA0cS4sLOqEWwHq3smwmaVA8TRfCs
         Igsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572975; x=1797177775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qVBuLMVjpxuxPwbriYPnsIvDFt8Rr2Ms+pgnahFH90=;
        b=uRtRpZNioZYNKiNHFZXvonyQvRkmjZX9NEzswVLe0avMAz7Z47wNADPQINSGQ48Onn
         W3ln/d143SzaoV87giFmTGIOS0cH3jjVOkgTjuoHaiMJRjgxTX2q0sf9N0RCKd3esEom
         V5tEqBxc7Xq0oXethHi9W/HzSeN9WNFv1kjgKEOmGeaywiT1R+If8YcpADWeL37UGoVN
         dLyDybvYkx2sGyxkmXUgp2Rl9GoY3p/na2DQ8HsEtcPT+HDMAHmYl0lYX2UfiHLmsQcL
         yu+YFvmvnz1XIjBPhpDhvFylR6YKxZQ1A7/FaqbGyPGMas4xjU6fWrYgvm+b3/4JUOrg
         61Ow==
X-Forwarded-Encrypted: i=1; AL+hErEp/K5wmEDHVM8pKdQenhhmCEfB2uy/k67MgRqHEZYFZJBo3fU+DG+YXgkw6Tz60r0MrbBC8eT87x6t/jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhaTSe1Cs4wwOsU02nAfzar547kjnflmAqYAGpkjzTSHxt9Bul
	fA+aprU10wMPBdnaI3xPs8F9ECGQmmY16iDZn2aRvuWdkJuRDuQKiW8Y
X-Gm-Gg: AZFdTZfNxrSKNOvbnh6xtAx3c2gdYzFRovKTR9vI+aUz/7PGdf2cDqMTc6S26A7U2Kr
	7uUHrj4N834ELPYrOJDKxumvQLGc5xiqd6wLplT8zRrwFhd7vuuMkbWk/6/0J+Fy8QJUp4m2D6g
	t4kCJ9P7uKY/k/IDqgWjndjEZS7NmNmhVEI5Qzn8Ngq01dTPdJF02YanQlQlORGKy2L6vD+gGgh
	udbOGeyQSCoNcOZ1D9EpUO/jYTNtLbgaj6xHfJiKBovF6fG7kFo1tDcLQnzZmfCb0l/e4ouBaUD
	VZFYjIJmcvJrM0tedyhfyH0zjGN1EXlHo6wcU1JTAkmLo6Kz/BiSIGKsDw6f2OIvWfg/KiuZYPp
	0RwMaBib+E9mnJ3tVcrsrogtBgjx4fAecYG1B3mYNXg+cuHrbQ9D1PlNvo9snTGTPhZe2vPsSrG
	Q9C8XnvHC0WtYYcCC4FvPhdBhUh8NkMeexlzuIbpm6UMn077t2JXlUxxs0lDXoOHDLQPTE1RGFX
	S70yTAuqf99zQmG2h0Pgbu67JV5VB1kRZTcAflcXxo2pThP9NTGOGiMWZfbRkyts/LN8Dn4bx0l
	9hp70dZHtQIhDk9QOTOhSFQ1VDb1ebUe7Q94mZpVLD0RuJg0JKHXFnMVihc=
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr8896927eec.14.1796572974907;
        Sun, 06 Dec 2026 08:02:54 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35775940eec.3.2026.12.06.08.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:02:54 -0800 (PST)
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
Subject: [PATCH v3 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback
Date: Sun,  6 Dec 2026 13:02:44 -0300
Message-ID: <20261206160245.108965-2-muniquefeitoz4@gmail.com>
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

Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware head
timings and pixel clock already read by nvkm_head_func.state() to the
DRM client layer.

Widen nvkm_head_state.hz to 64 bits for Blackwell+ clocks, mask and
apply the ADJ1000DIV1001 bit in gf119_head_state()/gv100_head_state(),
and drop the spurious WARN_ON(1) on valid non-18/24/30-bit PIXEL_DEPTH
encodings during firmware readout.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++++++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++++++++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 ++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  1 -
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  6 +++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  6 +++--
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  2 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++++++++++++++
 8 files changed, 88 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h b/drivers/gpu/drm/nouveau/include/nvif/head.h
index 3ec36999e9560d..387db1fe907cd2 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/head.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
@@ -18,6 +18,19 @@ nvif_head_id(struct nvif_head *head)
 	return head->object.handle;
 }
 
+struct nvif_head_state {
+	u64 hz;
+	u16 htotal;
+	u16 hsynce;
+	u16 hblanke;
+	u16 hblanks;
+	u16 vtotal;
+	u16 vsynce;
+	u16 vblanke;
+	u16 vblanks;
+};
+
+int nvif_head_state(struct nvif_head *head, struct nvif_head_state *state);
 int nvif_head_vblank_event_ctor(struct nvif_head *, const char *name, nvif_event_func, bool wait,
 				struct nvif_event *);
 #endif
diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0013.h b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
index 6756c7467ae4ef..39feafd1fed479 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
@@ -16,6 +16,7 @@ union nvif_head_event_args {
 };
 
 #define NVIF_HEAD_V0_SCANOUTPOS 0x00
+#define NVIF_HEAD_V0_STATE      0x01
 
 union nvif_head_scanoutpos_args {
 	struct nvif_head_scanoutpos_v0 {
@@ -32,4 +33,20 @@ union nvif_head_scanoutpos_args {
 		__u16 hline;
 	} v0;
 };
+
+union nvif_head_state_args {
+	struct nvif_head_state_v0 {
+		__u8  version;
+		__u8  pad01[7];
+		__u64 hz;
+		__u16 htotal;
+		__u16 hsynce;
+		__u16 hblanke;
+		__u16 hblanks;
+		__u16 vtotal;
+		__u16 vsynce;
+		__u16 vblanke;
+		__u16 vblanks;
+	} v0;
+};
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvif/head.c b/drivers/gpu/drm/nouveau/nvif/head.c
index f00e01d232db43..e751f73e56f2df 100644
--- a/drivers/gpu/drm/nouveau/nvif/head.c
+++ b/drivers/gpu/drm/nouveau/nvif/head.c
@@ -26,6 +26,30 @@
 #include <nvif/class.h>
 #include <nvif/if0013.h>
 
+int
+nvif_head_state(struct nvif_head *head, struct nvif_head_state *state)
+{
+	struct nvif_head_state_v0 args;
+	int ret;
+
+	args.version = 0;
+
+	ret = nvif_object_mthd(&head->object, NVIF_HEAD_V0_STATE, &args, sizeof(args));
+	if (ret)
+		return ret;
+
+	state->hz      = args.hz;
+	state->htotal  = args.htotal;
+	state->hsynce  = args.hsynce;
+	state->hblanke = args.hblanke;
+	state->hblanks = args.hblanks;
+	state->vtotal  = args.vtotal;
+	state->vsynce  = args.vsynce;
+	state->vblanke = args.vblanke;
+	state->vblanks = args.vblanks;
+	return 0;
+}
+
 int
 nvif_head_vblank_event_ctor(struct nvif_head *head, const char *name, nvif_event_func func,
 			    bool wait, struct nvif_event *event)
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
index d0360610f9fad3..96c62063dd154e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
@@ -119,7 +119,6 @@ gb202_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	case 1: state->or.depth = 18; break;
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
index 83a1323600ae78..c8123382b53c44 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
@@ -438,7 +438,10 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x640420 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	state->hz = nvkm_rd32(device, 0x640450 + hoff);
+	data = nvkm_rd32(device, 0x640450 + hoff);
+	state->hz = data & 0x7fffffff;
+	if (data & BIT(31))
+		state->hz = DIV_ROUND_CLOSEST_ULL(state->hz * 1000, 1001);
 
 	data = nvkm_rd32(device, 0x640404 + hoff);
 	switch ((data & 0x000003c0) >> 6) {
@@ -448,7 +451,6 @@ gf119_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	case 0: state->or.depth = 18; break; /*XXX: "default" */
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
index 0608266188d3ea..f6250220c9d1bb 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
@@ -282,7 +282,10 @@ gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	data = nvkm_rd32(device, 0x682070 + hoff);
 	state->vblanks = (data & 0xffff0000) >> 16;
 	state->hblanks = (data & 0x0000ffff);
-	state->hz = nvkm_rd32(device, 0x68200c + hoff);
+	data = nvkm_rd32(device, 0x68200c + hoff);
+	state->hz = data & 0x7fffffff;
+	if (data & BIT(31))
+		state->hz = DIV_ROUND_CLOSEST_ULL(state->hz * 1000, 1001);
 
 	data = nvkm_rd32(device, 0x682004 + hoff);
 	switch ((data & 0x000000f0) >> 4) {
@@ -291,7 +294,6 @@ gv100_head_state(struct nvkm_head *head, struct nvkm_head_state *state)
 	case 1: state->or.depth = 18; break;
 	default:
 		state->or.depth = 18;
-		WARN_ON(1);
 		break;
 	}
 }
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
index 5976498da90947..bc244b56bf9d68 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
@@ -20,7 +20,7 @@ struct nvkm_head {
 		u16 vsynce;
 		u16 vblanke;
 		u16 vblanks;
-		u32 hz;
+		u64 hz;
 
 		/* Prior to GF119, these are set by the OR. */
 		struct {
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
index f072cec1604028..4181713fabb6f7 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
@@ -71,6 +71,30 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, void *argv, u32 argc)
 	return 0;
 }
 
+static int
+nvkm_uhead_mthd_state(struct nvkm_head *head, void *argv, u32 argc)
+{
+	union nvif_head_state_args *args = argv;
+
+	if (argc != sizeof(args->v0) || args->v0.version != 0)
+		return -ENOSYS;
+
+	if (!head->func->state)
+		return -EOPNOTSUPP;
+
+	head->func->state(head, &head->arm);
+	args->v0.hz      = head->arm.hz;
+	args->v0.htotal  = head->arm.htotal;
+	args->v0.hsynce  = head->arm.hsynce;
+	args->v0.hblanke = head->arm.hblanke;
+	args->v0.hblanks = head->arm.hblanks;
+	args->v0.vtotal  = head->arm.vtotal;
+	args->v0.vsynce  = head->arm.vsynce;
+	args->v0.vblanke = head->arm.vblanke;
+	args->v0.vblanks = head->arm.vblanks;
+	return 0;
+}
+
 static int
 nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 {
@@ -78,6 +102,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv, u32 argc)
 
 	switch (mthd) {
 	case NVIF_HEAD_V0_SCANOUTPOS: return nvkm_uhead_mthd_scanoutpos(head, argv, argc);
+	case NVIF_HEAD_V0_STATE:      return nvkm_uhead_mthd_state(head, argv, argc);
 	default:
 		return -EINVAL;
 	}
-- 
2.56.1

