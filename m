Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502745;
	b=t1T8w3fC8rdaYoYC+ZSK6FoxOq6ib9ClhrUdExbB7c7m4ZRH2+Z89WzAlBSp6rnARPif
	 v1tg1im98l3K6jQvciCLh0WF/7Jw49gUckS77PrJD9Ha0cC3S2/rvCh+Kcij0gsMkIJEn
	 IV6ylDJXxaquAxaU0vi9+7BWOxYnClyZnr4Vq5hy7ao5MjgyQk7HyhrsbACunwvlu/37P
	 qmJTlCkFUtD97nY1nAjTo7kq5Ih+u9kTcI/qhGUNYxCsdgzhIbouFCw86mR9c8tAktSFx
	 KGQBJlUwqVOTowiLyFiLOHFkiiqewks/GaE7f/Hlb0dfkzg0LU07YHMHKXqkBdNYC3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XNXzpXppX7J/aLIxZsYvBsasRqKORDnidtSXARhlLXI=;
	b=WE74NlMHISEqQJedEVioJohkQVUeSjX8VSsdzr9bnoW9WZ4EQpHNtWwQ0tpPO8IMq87g
	 4tvaznFNVXSNC0sOcq8I3P9jeAR/yWia+8MXNEkUuANg39CX6Ol7UcIL3cCG29akb+LLQ
	 9BIQEhXLJgew1p2omVcbHTm2Vs/q+wr9mYAW3B4JeTalyGc7NwRliEaKWywy4cqVUTIMN
	 aoGmzDi2lYkts5L92iJKn/MwExH8gcBqvIHesBZI3e8oaK78H+pGWpbsyEXlGyMKzA5kv
	 F1BpvgpvMSkUZho3vg9fR1Y5KqyCnqyxL9jeqGQLYYFDOLZ2evHv3bA90BdV5vUJbAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=nD6L1Qsw;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F56606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F56606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=nD6L1Qsw
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so552516a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797502744; x=1798107544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XNXzpXppX7J/aLIxZsYvBsasRqKORDnidtSXARhlLXI=;
        b=nD6L1Qsw/p6wVkMs8bt9RzZbllYpRoM5RgQPjqv9Qu5Qv9Uk7oFocAVWjH1JjmAzbj
         2yDc6v31dCcm1tgY/YfyhWbmVV6uioBYRn2VHy4citSFwAovJjWvi48IN1VmgavGHK7l
         iLUk1AQO+lt/4/zoKusMeCsYLrDTLzEenggtpOb6EQEIX4UDtA9oX0bGZlJCUw4bHu0l
         e3/Og0l/gO3wxIe5XxL7ne2Xi7D8bInY5FNe0bPmgUkROG5BSkOQjo+/RtqOCyDuUZvd
         x88Jsm9GFgrAPfqHti/p1n0tJCZijykUM/lgLaZMNhMZ+gTKn6QrNqpbo0JyNmnAR3fK
         YiXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502744; x=1798107544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNXzpXppX7J/aLIxZsYvBsasRqKORDnidtSXARhlLXI=;
        b=DsPxIsfaCIjCsM0wJ37QCQ1jUcZIl5PL7g+oI0o527UbgR8dh2cuGNMugELq75BqUu
         oKMxuvj8nrGUqt8ofjZvH+xFHhmIxQKfu+F9UhbPzTbY/KaIDWYMgInm4nOo8cZT9m0Y
         gxhrjnhAOlLU4o3sBGHBOrcVYg8A+aFGGe03a4WocOcF+RbZogMGzgjXZYmtKgmmno/e
         3Af2a5f2amvjpnTJZrWIip2H9QqGNuDRZlf6g/7tQ2eZ4ecYyjlPSQzkZ7k7/PoQmR1t
         2lbaX3QCuX31MdB9VWR0bAToIqutik/YvjYcRvk2uXgwcAO0as0ucbfMWynMn8pmZECS
         IGZQ==
X-Forwarded-Encrypted: i=1; AL+hErHzizLCrJq4pabPxg8s5k0nLLCFrS/89a1sat9FFmmNiLYmX54ueyYyh7GjcSOl0hdgkWSgEXAMZQTOKHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGxCuzckkXAsI2JkBq971UVf42wuCNia7SE1DmD8Ea/swoI6KP
	aHRZ4V5/osYU6NDM/Z9QRAVcYBZoUxYqYU7C+X/VCGHs4EIvKIEW2YKYAVA/e/RRckU=
X-Gm-Gg: AZFdTZeXv+NVi3u4ash/fDp8ONWAfQGgeWrLpISfgcNTenQ0Y/uww+yZwVCkRf4NCGv
	MWUmRpY6sDipSfvEpfQJ18XyccqpnRIpfOqDeuOHSA13jSwmKLKP4ZandCaKMzBBWVvMgRP78mS
	zrh7n+rfCRTY25C2ZKe0UWlFy5xc/NSO5IFtHdKzOoJLOsYfiA8YV//P67C5hX/jarOH+dtzwML
	AXAqaqcJDTC+6GD9tAI/V7S6evCaWgTTRORIKXoOCh8iRPlPkNeF7g4fQmi3E4qh4w5xROuUn/D
	sU1kBKsujSckY/AMCq2yCwm6GhP2OZzsF3zr+GpVOXYBULEdUGwb7CeyaowG5/PQGUHmmReQwd0
	4YgKpiyIomIkAMgPCGsVbhiS+V22O7ARlFeTSyljdcHPUp06nm7aQ+WYh1sUFDfbigKEM2YhxKh
	NVP8nyra7t/6cQkj9lD2oHZtmBVD4qo2UaRq+mRfgCft+UECdg2phefiLzti+w6KrRvgieFJODl
	uHSFUk29rIFn/jNkJXaoWKsU1Wtyy2KMnbzr0YT4eeFMxl+UoiO9ruPEyXOt5XG5BOjwEXCixO7
	U51MNDfBHJQIqbZGY6t8pabW9tpDCyRYd/nykObAYSuTjrQKOJf/8iTrfSj8SBk7vqEo/p6nP9o
	hQu8p
X-Received: by 2002:a17:90b:1c81:b0:3b5:9a2:c8ab with SMTP id 98e67ed59e1d1-3b97002e4a9mr1119134a91.67.1797502744019;
        Thu, 17 Dec 2026 02:19:04 -0800 (PST)
Received: from fedora.taild9c4b8.ts.net ([2001:df0:e1c0:3414::dde])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm2740347a91.3.2026.12.17.02.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:19:03 -0800 (PST)
From: Advait Dhamorikar <advaitd@mechasystems.com>
To: Xavier Roumegue <xavier.roumegue@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Advait Dhamorikar <advaitd@mechasystems.com>
Subject: [PATCH] media: dw100: require 16-pixel width alignment for semiplanar formats
Date: Thu, 17 Dec 2026 15:48:44 +0530
Message-ID: <20261217101844.113854-1-advaitd@mechasystems.com>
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

The DW100 fails to process semiplanar input frames whose width is not a
multiple of 16 pixels. With a 1640x1232 NV12 or NV16 input, as produced
by the ISP for the 2x2 binned mode of an IMX219 sensor, every job aborts
with an INT_ERR_X error interrupt. The same 1640x1232 input in YUYV
format is processed correctly.

Report a 16-pixel width step for semiplanar formats, both in
VIDIOC_ENUM_FRAMESIZES and when adjusting the format in try_fmt, and
keep the 8-pixel step for packed formats.

Fixes: cb6d000fcaa6 ("media: dw100: Add i.MX8MP dw100 dewarper driver")
Signed-off-by: Advait Dhamorikar <advaitd@mechasystems.com>
---

Tested on i.MX8MP Mecha Comet, rkisp1 -> dw100 path with an IMX219 sensor
in its 1640x1232 binned mode, using libcamera. Without this patch, every
frame triggers "dw100 32e30000.dwe: Interrupt error: 0x4" and the output
is empty. With it, libcamera configures a 1632x1232 input and frames are
processed without errors.

 drivers/media/platform/nxp/dw100/dw100.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nxp/dw100/dw100.c b/drivers/media/platform/nxp/dw100/dw100.c
index 7787fdcdc67c..e5bb6777452b 100644
--- a/drivers/media/platform/nxp/dw100/dw100.c
+++ b/drivers/media/platform/nxp/dw100/dw100.c
@@ -37,6 +37,7 @@
 #define DW100_MAX_H		3072u
 #define DW100_ALIGN_W		3
 #define DW100_ALIGN_H		3
+#define DW100_ALIGN_W_SP	4
 
 #define DW100_BLOCK_SIZE	16
 
@@ -755,6 +756,14 @@ static int dw100_enum_framesizes(struct file *file, void *priv,
 	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
 	fsize->stepwise = dw100_frmsize_stepwise;
 
+	/*
+	 * The DW100 requires each input line to start on a 16-byte boundary.
+	 * Semi-planar formats have a line stride equal to the width, which
+	 * has to be a multiple of 16.
+	 */
+	if (fmt->reg_format != DW100_DEWARP_CTRL_FORMAT_YUV422_PACKED)
+		fsize->stepwise.step_width = 1UL << DW100_ALIGN_W_SP;
+
 	return 0;
 }
 
@@ -773,6 +782,7 @@ static int dw100_g_fmt_vid(struct file *file, void *priv, struct v4l2_format *f)
 static int dw100_try_fmt(struct file *file, struct v4l2_format *f)
 {
 	struct dw100_ctx *ctx = dw100_file2ctx(file);
+	struct v4l2_frmsize_stepwise stepwise = dw100_frmsize_stepwise;
 	struct v4l2_pix_format_mplane *pix = &f->fmt.pix_mp;
 	const struct dw100_fmt *fmt;
 
@@ -782,8 +792,11 @@ static int dw100_try_fmt(struct file *file, struct v4l2_format *f)
 		pix->pixelformat = fmt->fourcc;
 	}
 
-	v4l2_apply_frmsize_constraints(&pix->width, &pix->height,
-				       &dw100_frmsize_stepwise);
+	/* Semi-planar formats require a 16-pixel width alignment. */
+	if (fmt->reg_format != DW100_DEWARP_CTRL_FORMAT_YUV422_PACKED)
+		stepwise.step_width = 1UL << DW100_ALIGN_W_SP;
+
+	v4l2_apply_frmsize_constraints(&pix->width, &pix->height, &stepwise);
 
 	v4l2_fill_pixfmt_mp(pix, fmt->fourcc, pix->width, pix->height);
 
-- 
2.56.1

