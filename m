Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975677;
	b=LPdCvn4reaPE6jOyQxOQkiACAjBcLMfgFuXk2Oswt2ZBlyBYOnPeJFlR6YLCldcjs3z0
	 4ZhjZc7Etg8Y5n4O4/Jr1ksZy81Mgo0qugL7UBwxAEhHvigoPlRu/lj3Zhghp1EV8/0Ui
	 qjrka20HRRgQVUln1tuJwPCN/DIKt4TtTLJuvWb/Ujf1bOe3bLYEB1FsPJ4QXtq5UdguF
	 tEGBszkIHM7ztZfEjnQ9i0uZfUYF7J4MqpLxTx4aIRsld6c8Ckxxf6+ETSdXu+w6Zuhck
	 XqGRNK/rXoADDxfhsajFXgyAXbDy/usA+4bbmZFUunF8LExY+nd1JMugP/NZCZ3EFLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
	b=30eVS+0t1Hm07d21Z+qXV+QA6uLTJlr0MKF9ubWdNj0YAJyoEDAHSkkPvSeDCupfj8H2
	 WeDtpIyIHH577oGEcDJYHd462CYzXqZjDNKRpHr9V9RDDX9YW9S/d+hb5nox/ggpgyPuh
	 8J0A+FEKNh0p9AgpjVthmTKdfn3g50U8aImX/Nx0axzuznWoRbxd6+rQJlIArwUUAFZ7n
	 yr2iDS3QFpt5NW95gYTRjd7v3yXdbdegbGqiJcd3ij7ZreDYU854SCImVp0mcF0ppT8u4
	 +1XKsUQD+EhcHbV74Pkx42Rd/+R3lH2I4CkSg1g8SqICZMMoyx42QFiEnAHRTtQr/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TneUYTjO;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8D7606A68C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8D7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TneUYTjO
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1203772566b.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975675; x=1796580475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
        b=TneUYTjOTzcbYKC4lDQCXijP5dUlxf3qOj+XuF+jVIlt6GQdh6nDOSujxrgMk7nE/c
         P/bUPRzrhb4O76RHNdQSUVHRLCLokySO2KsIsnhYA3QK30REjqwiuS2ICZ19gLZWYz0G
         2SsV+PQ4eb2eNGhw+9l/YhY9nDokeUIAPRfbkHEctj8o3rRno7GZFU+vAujNCYWUHq5A
         TKrA16KR/cstqcvFefm1IM5QrvNXTGIH6XBbsDw/XNmMQFWXAfXMpy1NptiQm1NZOmHC
         etbw0o/ud4d7vCPVO1MLy3Oy7GJx/nBUvebb34qGq7lshX+57snstISheF+vvFtjM+kV
         h6Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975675; x=1796580475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
        b=CImhKVh4M0tRaw3T+b0GWRhlJ0jnSX0QFg4STgOjpjSByHDwmGiPzI68FDd40cym5G
         wE2AornLcHb+2dr1QTUwdNz3Twhy/YundPDV9Cg8aX5gx2vwSocs8z6EbGIuSSIm/M3a
         FadjRvrVrZ8uc+Pf9lq7bIE+xbaNCeaDMXq0sNeIyCkswpbfXgcZfqEbIjQtfMsHH2hQ
         fz0gla596F7WJv3viFH8m45k+N8dcG2srszWHh6EneC7RtW6/sz/kOA5/f/TdZMXpvnP
         cDqzf/KEUnNqE+34oVBvG7o9dPC2Hpi8MGYytleM7zYR9yCW6yt+XBEXmBVUqV6P4sKl
         tFVQ==
X-Gm-Message-State: APuU4Z80D9QPtiw0HSAq+t1i/sbrcfEPdvrFkUoOh6aWv3UIZgnggoYz
	HsGlbA+oioCpTYbOkkAcXuKqJr/5GsQaA7oUAWohEpdKO9SUBCyMlVOo
X-Gm-Gg: AZFdTZezkv+hVE1wMtwdM0WsinUvYYgaRE366bzPLIXobUB0o1Q4NJpurfaVFTarbAQ
	fCUcENOYUuuTSuLGZgblZ2R6N8/43V3UiMTxg0GW9fs5NHGaDVR6Bl5GpEiX57UP8O+rv8qfQcp
	HGSYNQ3pTlcgWmSYxEgJA7hHZlN1oCcMtama/i/bFUpbyezJTjNgvcopwR3Y4qxrzLuUF3fN8i9
	LGz+mSATg3Tlwc0p57DO7NhGqC3PtZzrmSqV5jCFyIl+TSsuaz6gzmEHRK+UtYN0yn3n8rfEFzJ
	XySIxhnZq/L4TvEbAzm5jgw+pYv6YW6SPq1xMCls0RkhHpp5Ivb01qBFKk8kOAWNUHc9eBf55HI
	X9PD1AF3MyQZkTPuNrlTIWm+KDrAYDdfIxf5ZNsUNPPuAOlGjvTiYCQScmxmKqQpD6njVfDMw1s
	Tdqv4EBIcZM44xij0eKJNkKYLjchbB8Oy36HFPkfdOWyR9S8/woQcQVDVEYyj44e5Ni0KXcBT5z
	bBGM/f8UsydgTUPDShvFHcvozEwMkYWZcQ/ADv+ufJmoH56JIdqxcEJafO2NvOOds6s5PWUrOyC
	qC2oST/J1B/hWaYRHy1AJzmHI7z2bVp0zlsxPs4pno5gVAWmhWTK9l/Wo8r1AdPelDMzWU43KjB
	7+VTxk6HGUw==
X-Received: by 2002:a17:907:ea94:b0:c29:f5d8:9c73 with SMTP id a640c23a62f3a-c513a9aa815mr2549125366b.34.1795975675026;
        Sun, 29 Nov 2026 10:07:55 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:54 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 09/15] media: tegra-video: vi: Configure capture format locally without subdev calls
Date: Sun, 29 Nov 2026 20:07:16 +0200
Message-ID: <20261129180722.142186-10-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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

Simplify __tegra_channel_try_format() and tegra_channel_set_format() to
validate, align, and store the capture pixel format locally on the video
channel instead of querying or setting formats on the remote subdevice
and allocating temporary subdev state.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 90 +++----------------
 1 file changed, 12 insertions(+), 78 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b41158760f007..c292443783b14 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -366,37 +366,11 @@ static int tegra_channel_get_format(struct file *file, void *fh,
 }
 
 static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
-				      struct v4l2_pix_format *pix)
+				      struct v4l2_pix_format *pix,
+				      const struct tegra_video_format **tfmtinfo)
 {
 	const struct tegra_video_format *fmtinfo;
-	static struct lock_class_key key;
-	struct v4l2_subdev *subdev;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_TRY,
-	};
-	struct v4l2_subdev_state *sd_state;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.which = V4L2_SUBDEV_FORMAT_TRY,
-	};
-	struct v4l2_subdev_selection sdsel = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-		.target = V4L2_SEL_TGT_CROP_BOUNDS,
-	};
-	struct v4l2_rect *try_crop;
-	int ret = 0;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	if (!subdev)
-		return -ENODEV;
 
-	/*
-	 * FIXME: Drop this call, drivers are not supposed to use
-	 * __v4l2_subdev_state_alloc().
-	 */
-	sd_state = __v4l2_subdev_state_alloc(subdev, "tegra:state->lock",
-					     &key);
-	if (IS_ERR(sd_state))
-		return PTR_ERR(sd_state);
 	/*
 	 * Retrieve the format information and if requested format isn't
 	 * supported, keep the current format.
@@ -408,42 +382,18 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	}
 
-	pix->field = V4L2_FIELD_NONE;
-	fmt.pad = 0;
-	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
+	if (tfmtinfo)
+		*tfmtinfo = fmtinfo;
 
-	/*
-	 * Attempt to obtain the format size from subdev.
-	 * If not available, try to get crop boundary from subdev.
-	 */
-	try_crop = v4l2_subdev_state_get_crop(sd_state, 0);
-	fse.code = fmtinfo->code;
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, sd_state, &fse);
-	if (ret) {
-		if (!v4l2_subdev_has_op(subdev, pad, get_selection) ||
-		    v4l2_subdev_call(subdev, pad, get_selection, NULL, NULL, &sdsel)) {
-			try_crop->width = 0;
-			try_crop->height = 0;
-		} else {
-			try_crop->width = sdsel.r.width;
-			try_crop->height = sdsel.r.height;
-		}
-	} else {
-		try_crop->width = fse.max_width;
-		try_crop->height = fse.max_height;
-	}
-
-	ret = v4l2_subdev_call(subdev, pad, set_fmt, NULL, sd_state, &fmt);
-	if (ret < 0)
-		goto out_free;
+	pix->field = V4L2_FIELD_NONE;
+	pix->colorspace = chan->format.colorspace;
+	pix->xfer_func = V4L2_XFER_FUNC_DEFAULT;
+	pix->ycbcr_enc = V4L2_YCBCR_ENC_DEFAULT;
+	pix->quantization = V4L2_QUANTIZATION_DEFAULT;
 
-	v4l2_fill_pix_format(pix, &fmt.format);
 	chan->vi->ops->vi_fmt_align(pix, fmtinfo->bpp);
 
-out_free:
-	__v4l2_subdev_state_free(sd_state);
-
-	return ret;
+	return 0;
 }
 
 static int tegra_channel_try_format(struct file *file, void *fh,
@@ -451,7 +401,7 @@ static int tegra_channel_try_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 
-	return __tegra_channel_try_format(chan, &format->fmt.pix);
+	return __tegra_channel_try_format(chan, &format->fmt.pix, NULL);
 }
 
 static void tegra_channel_update_gangports(struct tegra_vi_channel *chan)
@@ -467,10 +417,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-	struct v4l2_subdev *subdev;
 	struct v4l2_pix_format *pix = &format->fmt.pix;
 	int ret;
 
@@ -478,22 +424,10 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 		return -EBUSY;
 
 	/* get supported format by try_fmt */
-	ret = __tegra_channel_try_format(chan, pix);
+	ret = __tegra_channel_try_format(chan, pix, &fmtinfo);
 	if (ret)
 		return ret;
 
-	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
-
-	fmt.pad = 0;
-	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, set_fmt, NULL, NULL, &fmt);
-	if (ret < 0)
-		return ret;
-
-	v4l2_fill_pix_format(pix, &fmt.format);
-	chan->vi->ops->vi_fmt_align(pix, fmtinfo->bpp);
-
 	chan->format = *pix;
 	chan->fmtinfo = fmtinfo;
 	tegra_channel_update_gangports(chan);
-- 
2.53.0

