Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756844;
	b=geiC+SZJ8PNPmtQQMvmvCFW0SJ9VzRz2rlbZJ/Ve/AWUO3h0Y/S/HHb/0q20nWOy+IEi
	 1GqwUb6wVX2HQY3/w3U3sILfjjHG7NswyLxXYrRVCdQEC8rbM7KDiM+eKXvSEIlPXQoYP
	 ECsE5A+Cov+7+fvEaR5bSoC1C3vW6I6+vi0lxsG8OUQ5kmpits5FMGKvIhaDznGN31Y24
	 LHZxVFIukyW99RVyjsd6RS70NLdNNnbhttbALrVXp55QFxLDPAhgfiyWiKhSi/XzHXRVg
	 2xef3eNtDfR9X96BJ7q0iCSPp8Xz3lnoBEVYjlGqOsSBMABv6OZFV/LraLs4+iySVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
	b=aUTExsFSQfpQpCvo2tSS4Zj78mxqVo4RY2j4E4Cbs9WPn0BljWdfS9F85i9EoM0X/S2h
	 hBIQy/pWMsPgqWfV7DWwRdY70K+p9ki7zAf2wUwG19Tu84gESQEiX4XrPsrRNcTG+79Nq
	 vFHu8mats2lLtphenMmf2IXY7AuZTn9rYKsHp4X68rtB9mC8fvjQ3YOIQayzOJDGNYjgh
	 4kdxjzEFgEYHRw2o2s7g30mVlXqpdcr0rDBEzD2mFW+Fv5N/GIUta4Rvv0qNEPmjTeKE5
	 gt0nWsRq94l+fXzfEhfEV2/lNMr+UPJ2hLLuFzBb78wPIN4E8gaptd2GjetIqNp/eRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHHX1BT9;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223F760A262D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 223F760A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHHX1BT9
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c554de631e7so7357166b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756842; x=1797361642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
        b=ZHHX1BT93jOCfdMstTrTuQo4KZEt0uhTDQ3jhaWjlY8oerCTVuBCkU2po/H+S4ZspP
         OvP7bgvQmWHBIwCLrMNqmRv2hO5WP5JFLfHyNFf9xOVuE6zrQ3VEW0kIsGTV8R5IwWie
         CyM3/nUzo61HIM7iyfK1MptWSlKwDes5QwaX9/B6+OA3RulQJk9oFEBaqd5jf4y7yF/U
         fmj4qBYr95lQV0o8ZV2vkbbo9zgJVDRir7hPoeazmC9yCsDsNOd0yCYeggrNakpMxRtl
         3sK8aSI9HwFnzmFnfWz9DFrRnQnAVrlHTXyqD2+WoyIUba82eqfnGIu7cEMLC4ClZ7k/
         JD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756842; x=1797361642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
        b=T2idCHUHV6G3WIWvLmo8EAT9DCpQhnY25gxOIW7wuEfLGBP/6BS9GHhp873XZjhxXC
         y60fw/EXfyEsTRmy1XZY3MWSp6BapORDDzWl4I8ES5TVEHC00gNhIJvuLgJk03XTdMDy
         A0fOU0u4YEyiFmr9MEL7IPnroN00YI8UkM0fOK9V8tTfbQ5x751bbAidinOXcHLfvZ7E
         tQ7kafIdX8NbtbsbGNZk1dKFDcGdSfSyVcW5hNvEsMyH33qdBBfA7CIpuCVBoYw3xGr8
         6XS/Rw47u0fEurw4+mEMB9MobnbZQTb9bqKLjdBci48u5YhLUdbTM1GXgK4AfO276KUn
         MeYA==
X-Gm-Message-State: APuU4Z9Tqi9SC+RoT61CNt1zrwUdPZDjdNgjrZwruWKF0VqXiXEr7kUb
	qUU4SxOt6rDN143heKZCzt/zfpdSWJJb7Dovd1mPbEfEyRXriW5kho9O
X-Gm-Gg: AZFdTZfvS+xIfqLFav6YIX7frkPGQAS6ytVx9RCkVa7wjxtPK3uunre4oYUB9V4LTZS
	r2D1I5TsPpWifNpjYf9ktZjXiCc9mJpu7ofMq2g5GHrQIx3Cp9U8Ad4ft6YxdO7CoQDLdNBSUqb
	+k24WD0/W0x+jucT95Dftp2TC8JBrLcg1fAE9wdOBha9xaYVJZLypj7v8r8a7bDo9wOEZyz+6kv
	0AdpYcT8KDmTAr+wFpLSxbZv6oxIY8usZYa5j5o4E1tdYkxN0uMJi81vPvzJ2WKf0yYHJgNPs52
	NnfvGPsahAA6gk2KEg62JqY0Rp3F3HBwsKMrWLBJHNNPXf/LWX083exi5xQ5ttibrQBncTrpzod
	xM5jOnyo/v+9AGE21oF2cHCY/B7Bfj2esVhU0Q38EcNI7VUpaR3M0b9B8xQ680I7UzDYTCsio9P
	ffnAMhCB6AJrhazHiyN0ZtnVvKK13m2x/KwEL4jE0uxF1hjisycEuicdBPRk6x7Mgh4+qRcuLwi
	vdDKDSnd+rhzkXI7CAxNfFhkXa/ftN0gT5LXIqH0sNbArsLN+gjExOoqvjVezV2IQzTSrA0Ssg0
	JYfyIRYpbnJ1znzLwxe4sve8ZGoXdQcvIdk30ZRxicKd5GsBTgbIJsaDfoKcDj/mOXTh1u0Aw18
	qQaWjlvQwnw==
X-Received: by 2002:a17:906:9d0e:b0:c51:2064:1958 with SMTP id a640c23a62f3a-c5595cf1597mr38903066b.2.1796756842279;
        Tue, 08 Dec 2026 11:07:22 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:21 -0800 (PST)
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
Subject: [PATCH v3 10/16] media: tegra-video: vi: Configure capture format locally without subdev calls
Date: Tue,  8 Dec 2026 21:06:39 +0200
Message-ID: <20261208190645.69219-11-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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
index cc5904a577caa..f9bc328ff79ac 100644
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
 	 * supported, keep the current format. If current format is not
@@ -423,42 +397,18 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		}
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
@@ -466,7 +416,7 @@ static int tegra_channel_try_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 
-	return __tegra_channel_try_format(chan, &format->fmt.pix);
+	return __tegra_channel_try_format(chan, &format->fmt.pix, NULL);
 }
 
 static void tegra_channel_update_gangports(struct tegra_vi_channel *chan)
@@ -482,10 +432,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-	struct v4l2_subdev *subdev;
 	struct v4l2_pix_format *pix = &format->fmt.pix;
 	int ret;
 
@@ -493,22 +439,10 @@ static int tegra_channel_set_format(struct file *file, void *fh,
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

