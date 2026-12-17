Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545767;
	b=2Sb44c6qcNUqHK+rVI2RegxseZOOeI2oJB8Sua+Pn3l8P9QPd/3SIbJD+AbugltG//oA
	 hPjSxr4F95QxgVfdDQxKA/m843QgVzAhLRwb0kvYBXHOp7lAfaRbmHu0HmlbUrLz9TTF1
	 QFdxz/AvYlQ95RDfrN4JnvBUbwdgkC+YaSRVngM7lVMxG9Ujw5WkNwatJjmUCcJXl8DRM
	 vMZhRr+J5vUhp9bGoSV4OvZkpGgZCkMNTvR36mNElmQ9irP2e0IvqlnvQp2M715N7xQv0
	 XnN6wgnw883rk9Mbz9AnBBGRUzLZWLBKSIV66xifc4fGXlnpAI//Hv+Ww5T6HYNvfsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=80JNTQ9y4YK65o8VOvRojyhkRZn9w2MUpfFXBKS5TF0=;
	b=if8vVYUjE2atzBlmURW2sA126cpTfgvtI5lrtQJHEpkxcHD3Q/nboN4bb/uqcui9DbdC
	 EGAXoWUSCPs87lyo3OcJy37VJij6WC4BcM/vP9qB34dxg57sjpEuA3W4NKU7yFuhDlooH
	 TkXhAtzQz838d9nx1s8YE1y+0d8p79Ia6ssEjLu1mkBSt9PWclq+PHrMoL21laLdmOeAV
	 YGXYn22rKjBvQD9FkTfdqx4EDFHWJX/FRlV1SLfysGTyZMZ90ox0czpajbmhcfWzPX9qI
	 X4WYaqVZ8QbpGMQ9qJHGZL9pQd3qSWHjyhHDCNXpyTuArtU25jFDl1kib/VyfkDmOIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cs6b4Q5h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5A1606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5A1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cs6b4Q5h
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so774697a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:16:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545766; cv=none;
        d=google.com; s=arc-20260327;
        b=FDmlnCJScDYY921JSmng83IDDdAl+Dsbx+kaGiXU4QR4HWO8TcfUfJJaJ51YR+aVMj
         34+2L8ljhd8yrnYK5zcD2c5i8GdJA8T4pqR3kAorKfFN02binajLFIph573BgnWS5zrF
         /3QUyaFD3QeH9AaMvXGHg4lfe4AaZthuduJuulT/mqUh1q/3isVc0KaGCPsVrZ5+QYy3
         f3JaOUYeqHiZAjZaVBoMSMcZmYipP6Tk7eMOVtjuRLTYNUGM92QmMuPZpUf9cRtm/6e3
         Ojqi80urjd7lIm9nxEtYUX2p0n1aoSVG6hk0tOZJIuIUsn3bHJ6v01SjpzOrnbCpNNeJ
         38ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=80JNTQ9y4YK65o8VOvRojyhkRZn9w2MUpfFXBKS5TF0=;
        fh=EDm3hC2B3yveHNf+c9Ukwxwl5iK1oEjAWT7A833sou0=;
        b=h71Z/+8OuJXClrFaKcld5UhFoLJqIZ6gerZAsZ0PMlysiz5ebtwLDUbjN+Sd8d+SGz
         qqb4MAyd/gfdZuWwk29t/PUpEnvoFuHzRp/E6+uj/OJnIQIxcdzT/h/CMNq7oGF02IAm
         2NPJFpQK4pj3VqJKeAe09w9aGYS+VWkXNvSmWWOB1Dl7a1GM1mjCEI/0SXhJC39oTfzq
         /2MOOCr1yogSHDxs1E/S7qGcqXFjaOgp/w+WoPXuk6I1xavqn6wnEkTRt89+3/dr+WUG
         2MlugvPbM36kc7SpP1iBK39JEaLnp7vlcpWfjT9WRYAluP0Nx7/Fk4keqE4qUdJTG2ad
         WElg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545766; x=1798150566; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80JNTQ9y4YK65o8VOvRojyhkRZn9w2MUpfFXBKS5TF0=;
        b=Cs6b4Q5heE3qdqURwDHafreu8U9TFBzAR3I1Z0xJcB11yn1VeLpRATN1vqNzrS+f5e
         aP9AII8e4Hwt37WSjJO2niMW6Y6JCu8dWs5wyDuJYS4ixv8Yz6ca1xTwHrlcQloe9Qo5
         7MeZkDkyC9DqwgOvW8m9VNN9/l/dS9IpxNsd3aKXN7L12V2IfiRhrgVokOCAbubjkZyH
         OpyVqR4xju9Pf4JeUDR8S7Q8mYWxnyCYn2Q99SxkQAF9RH1bA+kwlwp5NEQut/Kr/7AM
         GZiBDQWXdWmhGzdkQxk4yu0Z8tnMScbv3mjMSvoVKVJkRYd970qtGTQ8i6e4HwtekHku
         MaaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545766; x=1798150566;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80JNTQ9y4YK65o8VOvRojyhkRZn9w2MUpfFXBKS5TF0=;
        b=t0Z3UxyVCH1SiaYGDuCxIr7Xz/J9uEHACGvyxjmuicO7aGtE2XmSrcpVboAVmvSG4u
         qqkb7idFPGsAp2CrihRG2J+UQIfokcDIGUnWhvPyT6+ehDIqtL95qvWzh14cZtXRpTQ1
         uF1p3vBv61rYdSj/cYGnFnkWb+VgUWe3kMtyuU7jvm0mNcX488bTdKA1r7Xf2Cdj697P
         osspSS4Dj0XC6YS0AdSbcAScnKIRcxM9kwmEJvo/RdnDYmPZ8sR7nlchzknLdkR4+uvd
         QwriNtbRmuhzXvUKUUOtLDtuBIRLrST5R2dllYvjeOo26Y7GTtQ/ahhqt3/XDUl6TTrR
         rMuA==
X-Forwarded-Encrypted: i=1; AL+hErEIfDJLCFjCP32D96kg2H2wbWWa62iNb9EdlcVI3c5ypiRL0l5mB6gPdaGc6BQ+6nEiH2gV7pw59pm1Y2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLt95RSnFkNTqTR9YMwVxnMydFmw0O2Sj+OeHwsX6IKr+9ChpU
	hG/FE8EyXkIJ1Vgy4TY103TEa32uZwdPz8x8hOdpbmwSxWHv56fqhOn5AdZsmNK+bb3n6KOvr2k
	LIAb2djZRHSkod6oJ0Tl+9FVkE5QWUCg=
X-Gm-Gg: AZFdTZd+z4P7Pwk1k4drlUGeLR5bQvfBPWwXXeZCrfpUwOQwuNvhN2EiCJQPInBvJ7y
	1TrWiSDeJWAXwDZrKHUAQlOVJ/x9aVjqMwDs7os06nzM4DP4t+Z/uV16Pq/34+k1h42JLh6yBHT
	V8G5fQMGZLwm9HT2eLJBnzl5oxeXmMo6oWe+pP/o3PwEHbsBfCDw0kxUa66t50i9MrPFATb7nnm
	baU/ufnG7fyDrxaMIO0CwD2RfpCClh9dXblZ6VaEaC33glE688+kT4b7RkRg/skbszGXCg2Y0Mo
	DJ8/Mp20OxVF4QVmJRU7S+l88iFWtYpwwEue5LSeOF89x7eqJ7C+6cyqIpu2HGMhNCAtzzr0TBv
	h1R4okPUpZ0Cvaf+hVAvsEBnlhDcUxThADrBIhdUTLphKeqsAT4Y0cr0CSls=
X-Received: by 2002:a05:6a20:244e:b0:424:6c15:5418 with SMTP id
 adf61e73a8af0-429e97aa38fmr3100700637.24.1797545765813; Thu, 17 Dec 2026
 14:16:05 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:16:04 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com>
References: <CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:16:04 -0800
X-Gm-Features: Aa3M54q8xIa0i2GSSzDUvf9eyjjAC2njpp0TlkY-CUwHhqu4xKbgm4T8rF6yEIA
Message-ID: <CAJ5MVFJr776oHC_-qqDEhuNnEZr+f3fytMG8_xTHQ2aj+Sf+Ag@mail.gmail.com>
Subject: [PATCH 1/2] media: i2c: ov13b10: implement get_selection pad op
To: Sakari Ailus <sakari.ailus@linux.intel.com>, Arec Kao <arec.kao@intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Implement the V4L2 subdev get_selection pad operation for the OV13B10
sensor, reporting V4L2_SEL_TGT_NATIVE_SIZE, V4L2_SEL_TGT_CROP_BOUNDS,
V4L2_SEL_TGT_CROP_DEFAULT and per-mode V4L2_SEL_TGT_CROP for both active
and try states.

The native size is the full 4240x3152 pixel array and the default crop
bounds are the 4208x3120 active area starting at (16, 16).  Each mode's
crop rectangle is derived from that mode's sensor window registers
(0x3800..0x3814) in native array coordinates.  Initialize the try crop
in ov13b10_open() and update it on V4L2_SUBDEV_FORMAT_TRY in
ov13b10_set_pad_format().

Without get_selection, libcamera logs ENOTTY for targets 2/1/0
(CROP_BOUNDS, CROP_DEFAULT, CROP) and falls back to guessed pixel array
dimensions.

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/media/i2c/ov13b10.c | 91 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 90 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov13b10.c b/drivers/media/i2c/ov13b10.c
index f639a70..0bb7642 100644
--- a/drivers/media/i2c/ov13b10.c
+++ b/drivers/media/i2c/ov13b10.c
@@ -81,6 +81,14 @@
 /* Vertical Window Offset */
 #define OV13B10_REG_V_WIN_OFFSET	0x3813

+/* Pixel array geometry (full 4240x3152 array, 4208x3120 active area) */
+#define OV13B10_NATIVE_WIDTH		4240
+#define OV13B10_NATIVE_HEIGHT		3152
+#define OV13B10_PIXEL_ARRAY_LEFT	16
+#define OV13B10_PIXEL_ARRAY_TOP		16
+#define OV13B10_PIXEL_ARRAY_WIDTH	4208
+#define OV13B10_PIXEL_ARRAY_HEIGHT	3120
+
 struct ov13b10_reg {
 	u16 address;
 	u8 val;
@@ -116,6 +124,9 @@ struct ov13b10_mode {
 	/* Pixels per line in current mode */
 	u32 ppl;

+	/* Analog crop rectangle in native array coordinates */
+	struct v4l2_rect crop;
+
 	/* Default register values */
 	struct ov13b10_reg_list reg_list;
 };
@@ -615,6 +626,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_def = OV13B10_VTS_30FPS,
 		.vts_min = OV13B10_VTS_30FPS,
 		.ppl = 4704,
+		.crop = {
+			.left = 16,
+			.top = 16,
+			.width = 4208,
+			.height = 3120,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_4208x3120_regs),
 			.regs = mode_4208x3120_regs,
@@ -627,6 +644,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_def = OV13B10_VTS_30FPS,
 		.vts_min = OV13B10_VTS_30FPS,
 		.ppl = 4704,
+		.crop = {
+			.left = 40,
+			.top = 16,
+			.width = 4160,
+			.height = 3120,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_4160x3120_regs),
 			.regs = mode_4160x3120_regs,
@@ -639,6 +662,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_def = OV13B10_VTS_30FPS,
 		.vts_min = OV13B10_VTS_30FPS,
 		.ppl = 4704,
+		.crop = {
+			.left = 40,
+			.top = 406,
+			.width = 4160,
+			.height = 2340,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_4160x2340_regs),
 			.regs = mode_4160x2340_regs,
@@ -651,6 +680,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_def = OV13B10_VTS_60FPS,
 		.vts_min = OV13B10_VTS_60FPS,
 		.ppl = 4704,
+		.crop = {
+			.left = 16,
+			.top = 16,
+			.width = 4208,
+			.height = 3120,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_2104x1560_regs),
 			.regs = mode_2104x1560_regs,
@@ -663,6 +698,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_def = OV13B10_VTS_60FPS,
 		.vts_min = OV13B10_VTS_60FPS,
 		.ppl = 4704,
+		.crop = {
+			.left = 40,
+			.top = 406,
+			.width = 4160,
+			.height = 2340,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_2080x1170_regs),
 			.regs = mode_2080x1170_regs,
@@ -676,6 +717,12 @@ static const struct ov13b10_mode
supported_4_lanes_modes[] = {
 		.vts_min = OV13B10_VTS_120FPS,
 		.link_freq_index = OV13B10_LINK_FREQ_INDEX_0,
 		.ppl = 4664,
+		.crop = {
+			.left = 754,
+			.top = 854,
+			.width = 2728,
+			.height = 1536,
+		},
 		.reg_list = {
 			.num_of_regs = ARRAY_SIZE(mode_1364x768_120fps_regs),
 			.regs = mode_1364x768_120fps_regs,
@@ -692,6 +739,12 @@ static const struct ov13b10_mode
supported_2_lanes_modes[] = {
 		.vts_min = OV13B10_VTS_60FPS,
 		.link_freq_index = OV13B10_LINK_FREQ_INDEX_0,
 		.ppl = 2352,
+		.crop = {
+			.left = 16,
+			.top = 16,
+			.width = 4208,
+			.height = 3120,
+		},
 		.reg_list = {
 			.num_of_regs =
 				ARRAY_SIZE(mode_2lanes_2104x1560_60fps_regs),
@@ -854,7 +907,7 @@ static int ov13b10_open(struct v4l2_subdev *sd,
struct v4l2_subdev_fh *fh)
 	try_fmt->code = MEDIA_BUS_FMT_SGRBG10_1X10;
 	try_fmt->field = V4L2_FIELD_NONE;

-	/* No crop or compose */
+	*v4l2_subdev_state_get_crop(fh->state, 0) = default_mode->crop;
 	mutex_unlock(&ov13b->mutex);

 	return 0;
@@ -1146,6 +1199,7 @@ ov13b10_set_pad_format(struct v4l2_subdev *sd,
 	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY) {
 		framefmt = v4l2_subdev_state_get_format(sd_state, fmt->pad);
 		*framefmt = fmt->format;
+		*v4l2_subdev_state_get_crop(sd_state, fmt->pad) = mode->crop;
 	} else {
 		ov13b->cur_mode = mode;
 		__v4l2_ctrl_s_ctrl(ov13b->link_freq, mode->link_freq_index);
@@ -1171,6 +1225,40 @@ ov13b10_set_pad_format(struct v4l2_subdev *sd,
 	return 0;
 }

+static int ov13b10_get_selection(struct v4l2_subdev *sd,
+				 struct v4l2_subdev_state *sd_state,
+				 struct v4l2_subdev_selection *sel)
+{
+	struct ov13b10 *ov13b = to_ov13b10(sd);
+
+	switch (sel->target) {
+	case V4L2_SEL_TGT_CROP:
+		mutex_lock(&ov13b->mutex);
+		if (sel->which == V4L2_SUBDEV_FORMAT_TRY)
+			sel->r = *v4l2_subdev_state_get_crop(sd_state,
+							     sel->pad);
+		else
+			sel->r = ov13b->cur_mode->crop;
+		mutex_unlock(&ov13b->mutex);
+		return 0;
+	case V4L2_SEL_TGT_NATIVE_SIZE:
+		sel->r.left = 0;
+		sel->r.top = 0;
+		sel->r.width = OV13B10_NATIVE_WIDTH;
+		sel->r.height = OV13B10_NATIVE_HEIGHT;
+		return 0;
+	case V4L2_SEL_TGT_CROP_DEFAULT:
+	case V4L2_SEL_TGT_CROP_BOUNDS:
+		sel->r.left = OV13B10_PIXEL_ARRAY_LEFT;
+		sel->r.top = OV13B10_PIXEL_ARRAY_TOP;
+		sel->r.width = OV13B10_PIXEL_ARRAY_WIDTH;
+		sel->r.height = OV13B10_PIXEL_ARRAY_HEIGHT;
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
 /* Verify chip ID */
 static int ov13b10_identify_module(struct ov13b10 *ov13b)
 {
@@ -1343,6 +1431,7 @@ static const struct v4l2_subdev_pad_ops
ov13b10_pad_ops = {
 	.enum_mbus_code = ov13b10_enum_mbus_code,
 	.get_fmt = ov13b10_get_pad_format,
 	.set_fmt = ov13b10_set_pad_format,
+	.get_selection = ov13b10_get_selection,
 	.enum_frame_size = ov13b10_enum_frame_size,
 };

-- 
2.56.1
