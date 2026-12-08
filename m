Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756838;
	b=f15jrJbKvwfVFiAoFYLJ9UJImLS3fCOvaMDR/clxEZ9hVnKqZXXEaPanLP1Ru7yCF2Au
	 vXGL9Pt5QEaxPKjkFILIbT23EKhDCAImxL4JSDT+5stBNsM9j8jSu5qUv1ep3/pN5b/Fz
	 2g9aoNcOjPtSisS0i5wMLXbEPepQP+Fjny6CvuBnS2Q8q3rmwZ035zPg7LWtkpFfCYznC
	 pomViFcanaD0VB32WwpuW5enIHisLLhfRPGXGHET8OpZCXRzHM9bEtEw5r/AvXHEBmBk9
	 fLqhiKKZd2DhfYDxRuToELhB2rPgDm48jgHJAWY518dKvo1Yw+zJiD4B3/aXx++uIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
	b=fblAcWF0FYW8Ys/WG5IC+gG/W+/QYMy4Py28L3LO28agKHySQvJaEryxxpqruGNq7Abo
	 CRpxluITju0+DwrOg4g6rchgoSph4VRtjYKUWC1j/0Qb++gxjon7GsUlTNWc6VjwGFrTe
	 Zh/5pG+9lBSzFCXhqaVx2NFLe8BCKXmL/zsAsQB3HUDJ2yL31rUoKzLg32AaLVPkf3dfk
	 BIDA1fzoX9s30liR9TKuWDonrPUJkRQGUWG1Z1XCeCUOiFiqDprce/UH0RoapKCFVI3V+
	 ucmMepO22dQ/ZA5WlT5FUqZ8jUfSmTV6tMWtx7K80edEH3lliX2VpnSOJUG/jIoinFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsxP95FE;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F14F606B4DE
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F14F606B4DE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsxP95FE
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c554de631e7so7336166b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756836; x=1797361636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
        b=OsxP95FEZ+AtbPBEqIubdu0OSmNIe5ley09pnNONfLeXWM/IQ/xkrGlJsx6qc1VJhZ
         Ake0/ALOQLSB1zA6stI3Sx0lTlcJt6p2vf56cp138Z+UC+BP/bXCeNnMqc147CUWZGet
         RwJ32LT+bTYIEvwjZVEycexpP5rCcaBsS8cxrPauPjWf6DSBDy8jZwTaeZ7cz/WlEfo8
         Emr9ber0QhShMYWYwImukh/EQaaBJOTQitdPWlvqbrjeJ1m11+PR3RJU061yu/tSKUGj
         5Cbtu2aZlcS0a+FyIqsa49XmcBL6eMZD/PGhmOdEwZZnbC7RldoJn+atMRCOzEqBFBmO
         H8Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756836; x=1797361636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
        b=rVOkB6IVgePh1DCdPR2r505NUFtit0nBHlTgJFPYweCehinT0mUlR/ddNctsSBjOY+
         6bC9QoCH/o4Er8qE3y/WN6hVKZEWr9OQ6CRtBcQPY2i3qy6Km8DGPs0x7ae/q9deK+8V
         N2OXzRdZrwD+bjgFVvuDL7rklF9AcOaebNJvCxEdtGrBkYPdwUHJiwEYKL8k6aUT8v2j
         1zbUowhX1A0J6odRp8JNaMh19yYYcMm2cpBWk7GMv8PCTlLPSRpOanrymT8MPCIIBupv
         EjiKlB5HYHRPMSlDMKbz0nNUPBgQDuxvbTdaLU8BEZNeCMoLjGvYaslWUPVTgeJZ/RjB
         aWJg==
X-Gm-Message-State: APuU4Z++DpVGUs+EFuWigA3Q9WFOjSIQX3gXQmzmfYBZo0CW4W9J+lh6
	+UvKr2a+J0ztb8lQnle/KWZWGENNFbuLKN/npu2nZNu0jUdrsUhwuD6b
X-Gm-Gg: AZFdTZfbw65+pz6Gci+mkYR1mOLo5CxnsbtUHwSTkdPaL4sbbxJKKJOCGM6cb8HWClR
	b40n6qJxk9GqpBwewZGU2ea81Rk9ugS08m5RDEOC8MYg+AqpHXi5OKGKDErp+9NxDa1BKgHMZ9u
	pQnLtqJwTyUiYi9Azlf4fYNj6SrrmgMxpfNLuIKJTLFjsCTHksMEmHdwmh5pQXpxo956jhkTEwX
	zeClK95S8EpFFTE5AGb9dpi3wgGO+JvAa7KY/6/Bv0uZe/g79eKa/NSCuBb02Ic3cX4Aa7ZWOwB
	Y0vefiSROqBt2y7zQisxhTfzq+tMvYtYSvNnchz47ke1cb3eLGM7h4XQa0y0XqAAMYXXrKWbica
	u0VTRRT/9l9qH3Js294psfIKUG+8oFh5Y9bxnGyFQw5ETWgZ9KzTLe83VhHAaVZ4gjZ45Jm4g8m
	eMlglnQ7h7r0U80JbhB/A7XS/8qHm+2BTprGlfWE0WYCmRpscYiKW90JvMzx6yaQdf/PwavqLSh
	35NDVR2Jy4T3la0MEftj+GHfP58iraZO8OhxtxI15RQ6945BP5astKaAlFQECxUdWW/NrbgQJAR
	ibCdQts1xHEZcH2PhVB/abFEVRM8GxVoHG0F3ROxe1DbmskZ1fTFeaCJEThJBHk2E8XTt3DKMA/
	glMgf9GidzA==
X-Received: by 2002:a17:907:7b87:b0:c52:7640:3e69 with SMTP id a640c23a62f3a-c55961fde97mr43002566b.33.1796756835566;
        Tue, 08 Dec 2026 11:07:15 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:15 -0800 (PST)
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
Subject: [PATCH v3 05/16] media: tegra-video: vi: Build bitmap of formats compatible with CSI/VIP instead of source
Date: Tue,  8 Dec 2026 21:06:34 +0200
Message-ID: <20261208190645.69219-6-clamor95@gmail.com>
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

Tegra VI supports media bus formats that map to the same pixel format
entry (mostly YUV formats). This is required for supporting both CSI and
VIP. Since vidioc_enum_fmt_vid_cap() exposes pixel formats, it cannot
expose the same format for multiple media bus codes. Enumerate pixel
formats matching those supported by the attached CSI or VIP bridge.

Remove tegra_channel_set_subdev_active_fmt() so channel format
enumeration no longer depends on subdevice media bus enumeration during
graph completion.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 40 ++-----------------
 1 file changed, 3 insertions(+), 37 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index af66002541f0c..1abb05518c536 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -504,39 +504,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 	return 0;
 }
 
-static int tegra_channel_set_subdev_active_fmt(struct tegra_vi_channel *chan)
-{
-	int ret, index;
-	struct v4l2_subdev *subdev;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-
-	/*
-	 * Initialize channel format to the sub-device active format if there
-	 * is corresponding match in the Tegra supported video formats.
-	 */
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, get_fmt, NULL, &fmt);
-	if (ret)
-		return ret;
-
-	index = tegra_get_format_idx_by_code(chan->vi, fmt.format.code, 0);
-	if (index < 0)
-		return -EINVAL;
-
-	chan->fmtinfo = &chan->vi->soc->video_formats[index];
-	v4l2_fill_pix_format(&chan->format, &fmt.format);
-	chan->format.pixelformat = chan->fmtinfo->fourcc;
-	chan->format.bytesperline = chan->format.width * chan->fmtinfo->bpp;
-	chan->format.sizeimage = chan->format.bytesperline *
-				 chan->format.height;
-	chan->vi->ops->vi_fmt_align(&chan->format, chan->fmtinfo->bpp);
-	tegra_channel_update_gangports(chan);
-
-	return 0;
-}
-
 static int
 tegra_channel_subscribe_event(struct v4l2_fh *fh,
 			      const struct v4l2_event_subscription *sub)
@@ -752,7 +719,7 @@ static int vi_fmts_bitmap_init(struct tegra_vi_channel *chan)
 	 * available media bus formats of sub-device and the pre-defined Tegra
 	 * supported video formats.
 	 */
-	subdev = tegra_channel_get_remote_source_subdev(chan);
+	subdev = tegra_channel_get_remote_bridge_subdev(chan);
 	while (1) {
 		ret = v4l2_subdev_call(subdev, pad, enum_mbus_code,
 				       NULL, &code);
@@ -786,9 +753,6 @@ static int vi_fmts_bitmap_init(struct tegra_vi_channel *chan)
 		bitmap_set(chan->fmts_bitmap, index, 1);
 	}
 
-	/* initialize channel format to the sub-device active format */
-	tegra_channel_set_subdev_active_fmt(chan);
-
 	return 0;
 }
 
@@ -843,6 +807,8 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 	if (ret)
 		return ret;
 
+	tegra_channel_update_gangports(chan);
+
 	/* initialize the media entity */
 	chan->pad.flags = MEDIA_PAD_FL_SINK;
 	ret = media_entity_pads_init(&chan->video.entity, 1, &chan->pad);
-- 
2.53.0

