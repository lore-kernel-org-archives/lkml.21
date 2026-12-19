Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693368;
	b=bS1hjoqQsyTp4qS7GcC/hOi+siUvdbXwHDIflQfQ0+7/DQBlZ69Avt0UdChARd/ypWyD
	 iAsgBX9T/Nb4wPkD0PWyEAz9xkhZT8w6p0bMc1WfctRDjxzVeYG3j9jm8zQA2J4OkCQKs
	 Z2kLLnRkB9/Y8qNoMVDOLkrrQ+Hl/WswWsll9DfqbEIr7aTwCGhYFPrTskfWRgrxSEK4n
	 4ucaAx5CobV2l19upoONKXIFmB6L8aQMPKpNrr4WmMsC3/wE5Xn7YIcrkJt1CbSxQiG36
	 tVnK5nrvOm7WfBV3l34DdMLIhdWr63hb50q2/Np3mc/ewNFJ9lgbp4QzbrM1f+ptzHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nmW8LOhC9ueowWFV55lP3+sLBq39DMerzzUaJEihlQY=;
	b=Dq/DE+bP3ljwllSCTYe9kyifJTIyp4OIhgzvmQsMjIsHNsgHg9MsV7yxNsgEAP0ewt1o
	 iwu0ICl8oLRl3GefS353XwDEP5EGdI/rLPpLUPZGgmJB4yrHO5v051aYOZYo0WUoomayT
	 L1sVlO4C0UlbTXRyKges14YfTPYMO5PfNM3fMVPisAySbNz+pAyfqZ6SsZCStTAHMZi2Y
	 5qrDyeDW02G7tQoUFwSso7ALCa9QSTev261nFhYVG1Pl8gNt/hxzLPdv85BLesTCg9cmE
	 9ij9ex1yCaMFWvOKCwnt7NXr6llodXroVjMbu8XzDOOICL+8TwfpVUzNtqFA/2bqd7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuv0LcwI;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C064A606A68C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C064A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuv0LcwI
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so1858686f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693366; x=1798298166; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nmW8LOhC9ueowWFV55lP3+sLBq39DMerzzUaJEihlQY=;
        b=nuv0LcwIzcgMJSMZTP5wiJiPaN6o1+u8FSGivSrCvJIMqW8pLfJXlZHa3o6Yr32xp8
         gL8rd7n22AmyqrCFLnVGkQonbjUBIvQIjh2m7gVJL64/wgZTYrxhP4IstHsqHCKBla+b
         YSHCdU6uLmmDCSl/VI0XLhCNvLN8YaD47b6BEToenPL1OakIHbiNQNfk5f1qhaUtEX7i
         1DpCJ3BKekV26+3MOm5EmBIz870t91TjaOTx6z9uN75voxkdsU5xKPpBpVhYCmMI/6Lb
         9w44rEDHdSNDLFheI2dQo0190HytSBma9hbrpNja/juxQM40Ughov1iK78YTNnmBYB7z
         UN9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693366; x=1798298166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nmW8LOhC9ueowWFV55lP3+sLBq39DMerzzUaJEihlQY=;
        b=nlTVT4WQWFqCOvcZfJnuF1wZ3Lv2GZoEGDQW3SXYMA6dCv81LW3cXwAWElyJRkwRnp
         Zr/fRFTHN0RHRfdus5mmIl3leG514imAji8HdspykHQu3cWBBWCIveceBdK2XpTNG/cB
         E4EnkNMEysuSR8IKFhIIcDUuezYcoJ8hYdxFSaE4s6iqnaivWNpMKjl+QkHzNmB879DS
         sonqGS/7PL7/gIEGFYz0soIDpfuXdohY3D2+SNo+SFZalEWoBI+x0An0ZRRC+L7Ym5qa
         UiC24EmtIy3SUPrNRTZCzLyCn0Wkv9vH1IHEVxsnu3fRggNAqqCOIvBoPVt0/8aZPgfx
         jmPA==
X-Forwarded-Encrypted: i=1; AL+hErHBcQpVUdzbd9hQsTyeG0UszuagWJD5+y7fmrc/PvuX3OCO8EBSidwlVq+x+WsEIlm7GwkjxA3bwFLrao0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ5jJUNk/plsEYUIQF6pr2LiAh8WKkOzjhYvOhGDSstclSfVIh
	9ej30NPg6bhHrnB3LvjhmtaW7V3klqNhuVQU4FraqfAIWFDRd1JNkAC0
X-Gm-Gg: AZFdTZfwu0oH13d3XyZXL7d5ZGwstxNYKbEgSn9NSPeuCqEBN+9ne9Dw8hTWzbNAUs9
	rU7zPr7NBryEbCJYtdLZQv09TYXLfLV9BgAdJgPdSOKxqqCB9smEDZWps1HgNMr1OMEB7MH1fUx
	eOJUIOrpg8Yek6nA6jVPyzsjgRl8Az0oFaBpn68eaTdyEKAgxBf27kyen91QfMaCYoPnVPtkJse
	w4nJn6Ttf65axYsUwUkZd39RsEI1vGzGmCsXfatkKO0DWkz3h3DvO3pKlXxfbQ7fNtTKIm+bPDj
	Iria2cMfPXVThPrX0HXsxCz8teDB7Cf9mJcgrIvXV3nWs57lN/nXab9+ZQM3KyZRgkVK2S8h1pX
	NG9KrZX0wTehldiXPRcbew9NZ6OfsdYxOj+1ZPFFm6DkuEyuqRBrJ0J6E7gdsyWGZpPossyeKcP
	RhGYa05DdECzxcmFWuW8KiZK63jCZ+P+b+ap9SAcIEi3twBh1dtMazRtk4Ai1cvbk0as0rrsUZP
	3vRhVXqJRoNu7fcpnFar17pqkNXVzT804wB0kvDMZrO5LXLKthBV+80ym3LZ2jdyY/rNfAlKvet
	bqicLkmaJ6X5p2/KNDmtKsAHjEszMPAbDYUVaIVdCPArPgD6zaF2d/MmSa0sl7qIUwpgprL8x5Z
	nLESekoQcBhNoEudVCuPOLIiLjlYyAJ78w+qc6DN9zS61Fyk+vdESQqDtAEaWmNh/ED2+pFo=
X-Received: by 2002:a05:6000:298d:20b0:490:411a:1eed with SMTP id ffacd0b85a97d-4eee238c5c4mr2479301f8f.39.1797693366056;
        Sat, 19 Dec 2026 07:16:06 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:05 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Sat, 19 Dec 2026 16:15:55 +0100
Subject: [PATCH v4 1/5] media: i2c: ov5693: Initialise the try state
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-ov5693-fixes-v4-1-3cca570bb90b@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
In-Reply-To: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>, 
 Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>, 
 "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org, 
 Marco Ziliani <rylos78@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=1985;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=H9ZtdCTowhcN3erR83GxNKQI5snn3SUDLK0xNx7LciQ=;
 b=qr1BaTHHTlHjoADckOfsHCum1gGj1LfX/P/OhbArz7jGDo6XGj1HbWTp7e0z8xW1ivPRkoOCy
 Lh5lp5xUmNqAY6Zr8POjmekwO7rwwdFACjYeHcPqhhDSuJk2K9MS4Jm
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

The driver has no init_state operation, so the crop rectangle and the
format of a newly allocated try state are all zeroes. set_fmt() on the
try state then clamps the requested size to the 0x0 crop and divides by
it, and the kernel oopses with a divide error:

  v4l2-ctl -d /dev/v4l-subdevN --try-subdev-fmt pad=0,width=1296,height=972

Initialise the try state with the default crop rectangle and format,
the same values the active state starts with.

Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
Reported-by: Tony Garcia <tony@loafecho.com>
Closes: https://lore.kernel.org/linux-media/listreply-76b57ee473a13c274b13@loafecho.com/
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov5693.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index 56599f9ca..27416a0d5 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -1095,6 +1095,19 @@ static const struct v4l2_subdev_pad_ops ov5693_pad_ops = {
 	.get_frame_interval = ov5693_get_frame_interval,
 };
 
+static int ov5693_init_state(struct v4l2_subdev *sd,
+			     struct v4l2_subdev_state *state)
+{
+	*v4l2_subdev_state_get_crop(state, 0) = ov5693_default_crop;
+	*v4l2_subdev_state_get_format(state, 0) = ov5693_default_fmt;
+
+	return 0;
+}
+
+static const struct v4l2_subdev_internal_ops ov5693_internal_ops = {
+	.init_state = ov5693_init_state,
+};
+
 static const struct v4l2_subdev_ops ov5693_ops = {
 	.video = &ov5693_video_ops,
 	.pad = &ov5693_pad_ops,
@@ -1336,6 +1349,7 @@ static int ov5693_probe(struct i2c_client *client)
 		return dev_err_probe(&client->dev, ret,
 				     "Error fetching regulators\n");
 
+	ov5693->sd.internal_ops = &ov5693_internal_ops;
 	ov5693->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 	ov5693->pad.flags = MEDIA_PAD_FL_SOURCE;
 	ov5693->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;

-- 
2.56.1

