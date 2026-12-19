Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702602;
	b=OP5nI7Xq6m7h8iabblrx1uKXj44VMc87bxSKqf2C1tdXrh/dVtXvmMeYPJG8Rdxg8PqZ
	 y6dTybIQyIsuIULWVwNDEIIB/UChhylIgqL7NY5L8W2zxiR538JnKvW+rtlNTfMMOQ9/B
	 J7BtWF+MVlhvNUcOoFwDBl+OxFexQWX/wMppFIwCYZh12gfdi3o7DgBwux5fN72cahNiT
	 MoN6/eyYP3gF/8P3Yx1DsTZmVp3ovWse1TWm8fcrCnjLvSdNHLA+XBiLkZ/pcxGm5qljA
	 1MR5wuLlFKPN+HdLlzDbMKOr8GrvGgGqv1UwG5bEyWG/2Yzn/oN04EeW+aWMyK9xt6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=LLQwHvSCX1xdlrqZw8foPH8A/luJRAL28PZuhSoaLMw=;
	b=OvlW96Yak6UVsIb9McfvNRqbFIdfQnd3rlYqZdRTz+7f9UQOa4k15M03mWXB0zCk2LkQ
	 s3PaBziwqwNukvKpoJcZHAMne5LjkOL3Hmoe6pK7q9eCvVrRzACnSo2ozJaJJzHaRRLyY
	 IQ4OfobLusHH77PQIMHNy3axb62ntSoLx1CnlA8RAy0GDa9quKZZ78IwY23cEtWpy2+xu
	 jootahKZYmSlwd7nM6n09w2dOXsYcrCMvIMj7AqFd1kd/eWpKHV0yQGaq7Hy7FobW81uE
	 lD6LvK4pQboxKKTbF98zaxhzx84kpApQajTpafizhUumOHaOLfQ4X8NPU9JflT1miGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXaGSrPJ;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4441C606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4441C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXaGSrPJ
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-580417d2c44so1828172b6e.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702601; x=1798307401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LLQwHvSCX1xdlrqZw8foPH8A/luJRAL28PZuhSoaLMw=;
        b=VXaGSrPJk+6glZYTmHTtmp1J8n5LEDgRYAfYsQxEAsWhb8bbMhd+idb3BfHJzaHL+I
         HOVXvZZnSRP9xMjg7xFdiqLUsekHcgEXX9JztaeUZW3rwxexvCIAXuOa+lEj0Uyqf4zr
         Sehrd0tlvGUPmYTG5oqRlToA7TuOxfetHx81SvOqzK3V8l9LrqACLpzEKuT9tdM1Jwn3
         IhXOMHG6ipI4hH0L38E2m5CyEf7uUxkAG0iC18+pWj8iEBryEKWS9BPCyUlqbnSbghkN
         SEhEz3Q3Yyhi0GO68X9FxHOGp9NWIliUX7SG7AOrfdmem1yMztfSCP+hYc3IsvVrC/jB
         rrug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702601; x=1798307401;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LLQwHvSCX1xdlrqZw8foPH8A/luJRAL28PZuhSoaLMw=;
        b=rNii0N0YuPzQD7SYgNSU8mqPoTgGCZApqHFPiawCAIU6694ROO/Th/Lq7zBQWjDKj/
         yKePxP5Z5C11bsCt8O1LTYLfiyLqQqymree+05YvicNUAcHQjLqEvLSEhN76FuFC9FeP
         EJ91/dgrkQhsAxaW2CqSRdb4wXOoybXRDoHBwZyfgqagiseOGOY9XA8HaSZZz2awkszW
         k53se3VtIM1j1EPbCYQV2ViCfrfD2oKBHx17BSsoZCIAswk6NVjhXXWoR4k/msCnsvTx
         3hX83/NuYZQlY8hGuVtQ0Inl4FPy09pBUvMz+JHYi22d/kcD+ai3wDsVRylWvzxCH/mF
         LmQw==
X-Forwarded-Encrypted: i=1; AL+hErFNa6RV/dp1O3riQYF06cbJbwznCFdT2+eD9ibD8tKpoPSPuoyYprTgl8zzjrguhHUeFQC6W9AhBj9fgzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN0LMl7nqN0Q5MxUY/Yd61g3hg9QSk8RildrM1g3xz+innlSqm
	P4OD12EhvPvcZp0G2JItOlOmuEiG8oh2KGxGunkK78hb8yAxucqvGypD
X-Gm-Gg: AZFdTZdsv09DdcnKv/60hKcWmBAJAVfpPetgcEeeKeWto316dPgeMWfcVBlViTtXRxv
	a67Br744RhnUApQ/ONYD5NFqEmQMtiii1b7/tcL86WVcMEnEtB9ftDn3SFxuy4SANT8CeVYJfoB
	gxgYGAmZ1XgHuet918T2USyVu9tI2F+VE1ayXOLBhLAs0hHwZquINMYFKmtaZyVSpfElwvkNuqM
	Y4n7mZjs9qYYH49/3Dm1wbvvxbyWxAk5isPZaOdZXr+EkTss3Wi9xWKZm0Oau0f8NWXCk2pLssz
	r+DVv8Vj9wzMyinyUaBDjB43WfjKUU8Q31zAP/kPBvDYN/8RXuJWqXzQiKWgeXgd6F++FGuT+tR
	9RbGix0oaOzjg5FVYUFXxJg2SmUT60TxCz8N9pnY+PwOXCTSN5C+syN89ADnZjRwC/FP7p3ictk
	q1qqf37aNYlZnhS95rr98MEC6nRc3htjeifK53OvN/H06yaaCIEBF97NtuFr16rscAHMK20V8xv
	kIFxAld2D8EpG3R26ZwFAYilzQgI7D80GbWBHAcLqjB/8xN22QGbP31j95lnE26pcpEsfKEvhxr
	jN/fPux9XeSVbhqcEKGkkSq3U8BQcm/lHVpCR8eMyb01+6KSwqJA6HydN0RcR7/zRbG261gU4W9
	9Hve3PC5EP7OC6zBFa7EdYKQU
X-Received: by 2002:a05:6808:16a7:b0:567:e971:200c with SMTP id 5614622812f47-585425e8c38mr2012816b6e.41.1797702601147;
        Sat, 19 Dec 2026 09:50:01 -0800 (PST)
Received: from [192.168.1.149] (174-20-121-108.mpls.qwest.net. [174.20.121.108])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566f058ebsm1519621b6e.16.2026.12.19.09.49.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 09:50:00 -0800 (PST)
Message-ID: <35b67847-1c44-4769-bbcc-cb2692992cbc@gmail.com>
Date: Sat, 19 Dec 2026 11:49:58 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Tim Helgeson <timrs2998@gmail.com>
Subject: [PATCH] media: i2c: imx208: Update the exposure range with the frame
 length
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bingbu Cao <bingbu.cao@amd.com>,
 Qingwu Zhang <qingwu.zhang@intel.com>
Content-Language: es-ES
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

From: Tim Helgeson <timrs2998@gmail.com>

The maximum of V4L2_CID_EXPOSURE is set once at probe time, to the
default frame length of the 1936x1096 mode minus 8 lines (1130), and
never changes afterwards:

- Raising V4L2_CID_VBLANK lowers the frame rate but does not allow a
  longer exposure, so in the 1936x1096 mode the exposure time cannot
  exceed about 16.5 ms.
- In the 968x548 mode the maximum is still 1130 lines although the
  default frame length of that mode is 569 lines.

An idle sensor is enough to see it:

  v4l2-ctl -d $SUBDEV -c vertical_blanking=1042
  v4l2-ctl -d $SUBDEV -c exposure=2000
  v4l2-ctl -d $SUBDEV -C exposure	# 1130; 2000 with this patch

Update the range of the exposure control whenever the vertical
blanking is set, as for example imx219 does, and when the mode
changes. The latter is needed because setting the blanking to the
value it already has does not call the driver: both modes can have a
blanking of 21 lines, and a switch between them would leave the old
maximum in place. The default exposure does not change; it is below
the smallest possible maximum (552 lines).

Based on a patch by Qingwu Zhang and Bingbu Cao from 2021 that got no
reply [1]. Unlike that one, this keeps the default exposure and also
handles the mode change.

Found, fixed and described with the help of an AI coding assistant
(Claude Code).

Link: https://lore.kernel.org/linux-media/1631529599-2276-1-git-send-email-bingbu.cao@intel.com/ [1]
Signed-off-by: Tim Helgeson <timrs2998@gmail.com>
---
Tested on a Google Pixelbook Go (Kaby Lake, IPU3, sensor at ACPI
INT3478) with Fedora's kernel 7.3.8 and this change built as a module
there (W=1 and sparse clean; the hunks apply to 7.3.8 with a one-line
offset). Raw frames were captured from ipu3-cio2 with v4l2-ctl, gains
fixed at their minimum, about 100 lux. "level" is the mean of one
frame, out of 1023.

Control ranges, sensor idle:

                                     before       after
  default (frame length 1138)        max 1130     max 1130
  vertical_blanking=1042             max 1130     max 2130
  exposure=2000                      1130         2000
  vertical_blanking=42 again         1130         1130 (clamped)
  968x548 (frame length 569)         max 1130     max 561
  blanking 21 in 1936x1096, then
  968x548 (blanking stays 21)        max 1130     max 561

Controls set before streaming, 1936x1096:

  frame length  exposure asked   before            after
  1138          1130             1130, level 93    1130, level 95
  2138          2000             1130, level 95    2000, level 119
  4138          4000             1130, level 93    4000, level 174

After the change the level is linear in the exposure with an offset
of 64.

968x548, frame length 1569, exposure 1500 asked: 1130 and level 311
before, 1500 and level 391 after (frame length 569, exposure 561:
level 190 and 189).

Controls changed while streaming, 90 frames: blanking raised to 3042
and exposure to 4000, then blanking lowered to 42 again, which clamps
the exposure to 1130. All 90 frames arrive; level 94, then 170, then
95. Before the change the level stays at 95.

v4l2-compliance 1.32.0 -u on the sub-device: 45 of 46 tests pass
before and after. The failing one is VIDIOC_(UN)SUBSCRIBE_EVENT in
both; the driver has no event support on the sub-device.

Rerun on Fedora's 7.3.9 on 2026-12-19 (imx208.c is the same file
there; W=1 and sparse clean): the same control ranges and the same
v4l2-compliance result. The light was dimmer (13 lux), so the levels
are lower: 67, 69 and 74 for 1130, 2000 and 4000 lines with the
change, 67 for all three without; 67, 74, 67 while streaming.

Not tested: a build of the base itself, other machines.

Qingwu Zhang and Bingbu Cao are on Cc. If you or they prefer
with their authorship, can resend that way.

On the AI assistance: the assistant (Claude Code, model Claude Fable
5.2) found the cause, wrote the change, this description and the test
scripts, and ran the tests on my machine, the last time on 7.3.9 at 
my request. I read the change before sending.

 drivers/media/i2c/imx208.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/imx208.c b/drivers/media/i2c/imx208.c
index ea7d102c7..e5ff5497f 100644
--- a/drivers/media/i2c/imx208.c
+++ b/drivers/media/i2c/imx208.c
@@ -38,6 +38,7 @@
 #define IMX208_EXPOSURE_STEP		1
 #define IMX208_EXPOSURE_DEFAULT		0x190
 #define IMX208_EXPOSURE_MAX		65535
+#define IMX208_EXPOSURE_MAX_MARGIN	8
 
 /* Analog gain control */
 #define IMX208_REG_ANALOG_GAIN		0x0204
@@ -282,6 +283,7 @@ struct imx208 {
 	struct v4l2_ctrl *pixel_rate;
 	struct v4l2_ctrl *vblank;
 	struct v4l2_ctrl *hblank;
+	struct v4l2_ctrl *exposure;
 	struct v4l2_ctrl *vflip;
 	struct v4l2_ctrl *hflip;
 
@@ -431,12 +433,29 @@ static int imx208_update_digital_gain(struct imx208 *imx208, u32 len, u32 val)
 	return imx208_write_reg(imx208, IMX208_REG_B_DIGITAL_GAIN, 2, val);
 }
 
+/* The exposure can be at most the frame length minus a margin */
+static int imx208_update_exposure_range(struct imx208 *imx208, s32 vblank)
+{
+	s64 exposure_max = imx208->cur_mode->height + vblank -
+			   IMX208_EXPOSURE_MAX_MARGIN;
+
+	return __v4l2_ctrl_modify_range(imx208->exposure, IMX208_EXPOSURE_MIN,
+					exposure_max, IMX208_EXPOSURE_STEP,
+					IMX208_EXPOSURE_DEFAULT);
+}
+
 static int imx208_set_ctrl(struct v4l2_ctrl *ctrl)
 {
 	struct imx208 *imx208 =
 		container_of(ctrl->handler, struct imx208, ctrl_handler);
 	int ret;
 
+	if (ctrl->id == V4L2_CID_VBLANK) {
+		ret = imx208_update_exposure_range(imx208, ctrl->val);
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * Applying V4L2 control value only happens
 	 * when power is up for streaming
@@ -585,6 +604,7 @@ static int imx208_set_pad_format(struct v4l2_subdev *sd,
 	s64 h_blank;
 	s64 pixel_rate;
 	s64 link_freq;
+	int ret = 0;
 
 	mutex_lock(&imx208->imx208_mx);
 
@@ -610,6 +630,7 @@ static int imx208_set_pad_format(struct v4l2_subdev *sd,
 					 IMX208_VTS_MAX - imx208->cur_mode->height,
 					 1, vblank_def);
 		__v4l2_ctrl_s_ctrl(imx208->vblank, vblank_def);
+		ret = imx208_update_exposure_range(imx208, vblank_def);
 		h_blank =
 			link_freq_configs[mode->link_freq_index].pixels_per_line
 			 - imx208->cur_mode->width;
@@ -619,7 +640,7 @@ static int imx208_set_pad_format(struct v4l2_subdev *sd,
 
 	mutex_unlock(&imx208->imx208_mx);
 
-	return 0;
+	return ret;
 }
 
 static int imx208_identify_module(struct imx208 *imx208)
@@ -886,10 +907,12 @@ static int imx208_init_controls(struct imx208 *imx208)
 	if (imx208->hblank)
 		imx208->hblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
 
-	exposure_max = imx208->cur_mode->vts_def - 8;
-	v4l2_ctrl_new_std(ctrl_hdlr, &imx208_ctrl_ops, V4L2_CID_EXPOSURE,
-			  IMX208_EXPOSURE_MIN, exposure_max,
-			  IMX208_EXPOSURE_STEP, IMX208_EXPOSURE_DEFAULT);
+	exposure_max = imx208->cur_mode->vts_def - IMX208_EXPOSURE_MAX_MARGIN;
+	imx208->exposure = v4l2_ctrl_new_std(ctrl_hdlr, &imx208_ctrl_ops,
+					     V4L2_CID_EXPOSURE,
+					     IMX208_EXPOSURE_MIN, exposure_max,
+					     IMX208_EXPOSURE_STEP,
+					     IMX208_EXPOSURE_DEFAULT);
 
 	imx208->hflip = v4l2_ctrl_new_std(ctrl_hdlr, &imx208_ctrl_ops,
 					  V4L2_CID_HFLIP, 0, 1, 1, 0);

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.55.0.windows.3

