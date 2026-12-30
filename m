Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630635;
	b=wGfd8NwXT86mwETcFANI7ZkeGfgTidfAtGdgoYllb2JILL2+jlfsJEmEtT54vvT5vZaV
	 7m2BYXwP//Y/aJQSSsxsBdz5s/ZkjhuoHPXTgw/YdR16K6wsFwBBBYTWCpnpWC1cmxPYI
	 7z6VgNnTA/8349+stheKd5wOpD99fgJPZrT/sONxZkrNZsPAURTVjjMMG/TI/u4KWhzlS
	 mIqowjhbvGd1sSHyGl5UyAr8fQ6lfJB/GuKhSWcs+pijI4PDDANaEufcm/hUq1gTnGIhT
	 z6OOOOHXKIs5jtmhu7rfZKRmubuA406Pc3ECUatxZA8FOmF8k5gXc+D2Aj6Q4HOX1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vMyVwx5e7XmAY4Qk5+xyox6EJwXghSI2uU1Ck05wMG8=;
	b=R3Stg34Dk+J5zt6DmIdf6DKkbxct6DQKmRyB5iiWJ226ksJOkp6i7vaDW1mvcQjAY/cu
	 jBhEgItuMSSvaRDPTRfdr9yqBSUtae53nKEFwSOfcK8tQYlBaA3UTFa2R7Vdtq5eQcRg4
	 JRwFqyFrE4wydpONffIGfvDkkzqKYKnSLRnmwkpmhC4Ui3YDodwCPB4BXMFL5KDU93qiT
	 avXn6VDZnfRV02NoWibOVIfQLboXEjaKzIwCy2i1oMYI/YMtGvGvpNvoJgVY8B1cIYnjI
	 xIzzI64wXRvkr2XbTpskIQaA8kNWigvv5+k9yuxUWv/y+ZNic1W/1u3y+cttmj8r6Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6evS3ys;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA9B606A692
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA9B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6evS3ys
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so64466075e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630634; x=1799235434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMyVwx5e7XmAY4Qk5+xyox6EJwXghSI2uU1Ck05wMG8=;
        b=o6evS3ys0GetZUjSUxIXKFnV2B2BrBra+oOnMrJFqV6mujXXB22B4j0IzV+tNV+wJL
         JPdVfeA87oxs87b4Efq7lEzB3wjnCR5uXwnJsP4ao8YsMr0RmHBbkJGqUsdGphDe7P52
         HYseSrlzQ69ji+w9yS/t/ggHnLQqY0wjpW/FvwsV0y9tcDVNlHgxRd42moLDN3uxaJga
         kQ3+u5/LvX+4Url6XUOAQYgP4hRneFupWCGB4gN23u8nz96VSz/Qmykn0WxkACwxHy/L
         WSYb/p6cq1Ok0+2oVYKDBc3iXnvvFw0xpM/JEyUABhqxQEvWZ5HqZxJpZ1y7ljKc1iIe
         2GCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630634; x=1799235434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMyVwx5e7XmAY4Qk5+xyox6EJwXghSI2uU1Ck05wMG8=;
        b=U9DUM8/Xhj/LF1qqYidGphwIubfSxMI9CpPlLORjVtrGZkn2WziuSbYDsP/K+N09Tl
         bTZhTJJegpW4jvbAZXag68YkoGT7p03jp/1wU2q4t21Edorz9iIKkFEb4BE+EFzf+A29
         miPMdCMi6RVe56OHO2dE7HPKlxy7z/89NFSGUz5ofA8A6+k5tqrCOv5PXqkqiduN9Zvb
         v6hAXGTa1+0XQp6/HEBZbV4RGHFAm6KiDyI15WFZlZi+xSCulYS/GIO5tYbTCaMaHxYj
         HmlZEEU/CGJiTZBaxDcLGbp3gGJSpq6ckYZ7risNQTKDZIpeZoFI3XxlYWdThBUjvoj8
         rU+A==
X-Forwarded-Encrypted: i=1; AL+hErH/t2qxFo3mU4dkqleKKhABP6Wa6ohxG4hsrQRdkx04Zr2hl42WpQ0IkmoUswfJGzvZXMz0pmjGf/QaYnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiHrxUfPxir9WpuECkHYE1NPsb0tElYUMOGukw3wK/5H+cymaG
	o3sGjnhV6ECmXM0jdmrlPYOI54bba9ZZ1uRL0CselOUZTCBxif8hDdrX
X-Gm-Gg: AZFdTZdUFoQC7hYOnpHbFFnVxuLMfjkTIwPeXWqLNuzc2hkTzyBYvdjYY3XZmAY4ryY
	n5TUeNJJP2E6wu8/4/RhimDZKuresa0ZrPy90vnjp6OUzKOq6i+sh3bHLGgMxT98VwLf77u3lBu
	VTqSlyLXjgGjccLYrzXaiVANkacKHkCmkric9Fm7W3bq/Jyx7ioot0Qb4CNqsC7hYbGu1EMXk2y
	EsVg97qwXXoSrxjZ80gPm/0CD0PnlMnxfoCjnz6IKDPa1fNQlgUyPsqD5oFAYs9EmFSBbZxIwQN
	brG111SceADQqFLZvew5qxMan+PxqSBj2wRMrv0O1sskoVZ6a3RaokRIBnPPrtd+gftiaRAvTnW
	4oDf0aWEb1aqMuwIc2oLss8a342p+c84mOvvYY8I5iIGl6w4c7dIa1mcwNE1fZYL5gCaSSN6i/r
	hd4zi/uf1F3+LWnsmQPoLu6TyD7PEDgT7Q96B7SAKg8NpZslif4FW7G/eWdoCEFYnbA++LG7xh/
	x1z8mtdKat5ihBS+vsN3pETN9e2sK7wVbuAq8wiQ9OjNGAsQCgKKNPC+sCS38/gKTVcPP4RdlvG
	UrL5sZPZSDB4CwApAbwrhpu3LxhOS9zMGZyWA9yO2jiGQKIyisIo0GRxPnmBoXSfvJxRjWAvNlp
	60DnYsq7tqhSpy+hYlWCjmmw8GxAya8LkjvApq5a5isYnUO4sfFthCL+j6bGgR1VHgcKMEe0R
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr397728315e9.14.1798630633890;
        Wed, 30 Dec 2026 03:37:13 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm863584605e9.5.2026.12.30.03.37.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:12 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: rockchip: rkcif: Fix RGB888 format mapping on CSI-2
Date: Wed, 30 Dec 2026 12:37:09 +0100
Message-ID: <20261230113709.1817123-3-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113709.1817123-1-b2rancourt@gmail.com>
References: <20261230113709.1817123-1-b2rancourt@gmail.com>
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

The MEDIA_BUS_FMT_RGB888_1X24 code describes CSI-2 RGB888, which
sends the blue component first. The CSI-2 capture path preserves
the byte order, but the output format table associates that bus
code with V4L2_PIX_FMT_RGB24, which describes red first in memory.

Use V4L2_PIX_FMT_BGR24 for MEDIA_BUS_FMT_RGB888_1X24 and swap the
reverse association as well, as done in bcm2835-unicam. Warn once
on the old combinations while continuing to accept them, since
applications may already compensate for the component order.

On an RK3566 with a TC358743 bridge at 1280x720p60, enumerating
formats for MEDIA_BUS_FMT_RGB888_1X24 now returns BGR3. With color
bars, the sampled components are in B, G, R order and match the
reference to within one level per component. Selecting the old
RGB3 combination still streams and produces the warning.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../platform/rockchip/rkcif/rkcif-capture-mipi.c  |  4 ++--
 .../media/platform/rockchip/rkcif/rkcif-stream.c  | 15 +++++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index d3e396a..0e0839b 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -120,7 +120,7 @@ static const struct rkcif_output_fmt mipi_out_fmts[] = {
 	},
 	/* RGB formats */
 	{
-		.fourcc = V4L2_PIX_FMT_RGB24,
+		.fourcc = V4L2_PIX_FMT_BGR24,
 		.mbus_code = MEDIA_BUS_FMT_RGB888_1X24,
 		.depth = 24,
 		.cplanes = 1,
@@ -130,7 +130,7 @@ static const struct rkcif_output_fmt mipi_out_fmts[] = {
 		},
 	},
 	{
-		.fourcc = V4L2_PIX_FMT_BGR24,
+		.fourcc = V4L2_PIX_FMT_RGB24,
 		.mbus_code = MEDIA_BUS_FMT_BGR888_1X24,
 		.depth = 24,
 		.cplanes = 1,
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
index b117ba5..b800cae 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -470,6 +470,7 @@ static int rkcif_stream_link_validate(struct media_link *link)
 {
 	struct video_device *vdev =
 		media_entity_to_video_device(link->sink->entity);
+	const struct rkcif_output_fmt *fmt;
 	struct v4l2_mbus_framefmt *source_fmt;
 	struct v4l2_subdev *sd;
 	struct v4l2_subdev_state *state;
@@ -499,6 +500,20 @@ static int rkcif_stream_link_validate(struct media_link *link)
 		goto out;
 	}
 
+	/*
+	 * Accept the old RGB24/BGR24 mappings for applications that already
+	 * account for the component order themselves.
+	 */
+	fmt = rkcif_stream_find_output_fmt(stream, false, stream->pix.pixelformat);
+	if (stream->interface->type == RKCIF_IF_MIPI && fmt &&
+	    fmt->mipi.type == RKCIF_MIPI_TYPE_RGB888 &&
+	    (source_fmt->code == MEDIA_BUS_FMT_RGB888_1X24 ||
+	     source_fmt->code == MEDIA_BUS_FMT_BGR888_1X24) &&
+	    fmt->mbus_code != source_fmt->code)
+		dev_warn_once(stream->rkcif->dev,
+			      "Incorrect pixel format %p4cc for media bus code 0x%04x\n",
+			      &fmt->fourcc, source_fmt->code);
+
 	ret = 0;
 
 out:
-- 
2.56.1

