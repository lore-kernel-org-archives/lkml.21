Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756840;
	b=YrC6AThdwzfioqMhZLo246GrwmdDWsjZh0q4HFMPTUqenrv2Q3jU4Re7G6AtJ3zTOLK3
	 A5RaovaLR68JmNC4ez6wALWSgtrTjopfU4qYsbT4p/Dn+zSkHnx1zUNwOfm1guOwYj8Wi
	 p92QPJEhOm4T+IjtOcqnuPCccbptgdVKD9WZLAM4xG7zSF5CvqOeiQpRU65k+r4WUaoOy
	 ZS1XJnllWAnqOOgpxcZGZVUuqciCcPB3sSQ6Ak1O6NpF8vACeUkt/oOlvjdsGiDfvZmjS
	 mRtbrwu9TlGemY1RltfyXFDgpPVC45k5KhTuMoOE6H9tCa1CLQBFXCqu2CS+HzMlA5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
	b=Tq4ZutVBvnzwZLAk3ZncV0ofHnz9ssEgK896wJPeWd8/MfRXQKDbOAWv04qCecjUEPxM
	 SPt4wjnvuRiGtK9rAvSaeqIbyPJBZuSKxRS+HrB0SiLTBgumtiBXdLlxvm1ArI4OUzbp0
	 pXDDDLdPlZcS8W3QQJryD2RWahvFTB6Ns40Ky2e2HcYcS75GffJJE1QvegOyqrLRcgsX/
	 yDdkJL2aaKfarU91d9kyCzDXBpza+whXjDk7ZCAP82zeESIDHG6eWN4WxVToHOOkLBO3l
	 p0p+pMKpDZ/P7nq2yFtxp4DmNZ7S5Xs0Fu75qCVgxy7Wk2litZExtUtkDbiGolzkO3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLRfewrA;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A8560A2601
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A8560A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLRfewrA
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so163762a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756838; x=1797361638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
        b=LLRfewrAy5ha9m7Ql3O9/Lc92+/SWHvCWTJVNxY0BN0wUI9nmbMTMTnbnDKbsAkSbH
         rNYK2ygMnjoUofjpMRRlu2qFLTkvmy8uak5ISRVbug16CE/fjTumeXsTEJjw+QR0r4on
         tCfgmuzBK4VwOOHVj9QncgL7vApaxzxxYl1ozaRvSZBXCVxaD5jOE1ycd5HOX4eFr0tk
         rMMHiZWJRvnCQWvngZj2Qn9BZ++DWZVCLpbiJUj0QO0h+dFQCuEXdADsaHos4Q+QlXZH
         TZqRNik5BLf1RHfVK7fZGl7nzb7nh6zvjILO1kKNOKK0Z6rmDGNz8HYxeMgiHmFAjCpZ
         h/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756838; x=1797361638;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
        b=lo0COsw9l48LJWH8xbG4hM28wfcZyTRImI1UmbrRmymRrV32kp+zjuaO3Ou9vrQVql
         Pq5oCFi+75n9EBVWQ4lm7Z4Lgtw9GI8GjWD6KA0E7znUE4o0ffjMWygRLmLQ/JhgAXjA
         H0k5Qh1Mr1Yv0F3MBcYbTSh1o87A6XxYO7W9/9ayZ8VM9Rxuhtap/oWuWTxhjQWBZwCJ
         ABV0z8rnlRsAxHzhewmHSvDyKq11tUGvWOTjwP33JYvPP712NtWYCRACw4HvqUemLzy5
         JCZDpD9a/Zj95MUCSHxkrWrZFOwhtouRi9p2oj7LJt2IiWIbbF/mW9ltuRbnJPvTNeKJ
         tSxg==
X-Gm-Message-State: AB4q+uGgFtUdamUF4WucJqIXXG+5GucMQdud/Nb2pZy4c9N1445gvQ36
	hsuu5rOqzSdcbGVqtPUJBbwzdYJFgtzXFpVJrr69F1ShPPU3NPOyYgxd
X-Gm-Gg: AZFdTZfu4+4JOp3ZDydwzkWU321fbttWaitOfdf+VaPVAjt4Y7D8rovt1quEYkGu4D/
	P9Wd8BD7OFNhIkryVZxS1g2T343Ietb2vq5ev90r73GHD7HvbJvWT6V+9boLyRGyJrZun+V5p07
	QsVJDQgDcIWzgL1+eSR6hJ0VZUn6Gw0MhDZBRVYASG0ji9BwADXu8Z5bMk75bFdW8VL4Z6acxrx
	I+jkqZgcgU8lVIWC/+0TDKmBYIsVZer5/FitbZbVnVGXymxFgVLBwANTYTZ/nJdHdmdCuutkPDm
	fD/LroCjfZDedOo4aUQhdxbPO3zN9LFi7TyE+QDlyVO64UHFl8wQzgcyjY1RGqbNohZneK4oYaQ
	VFYI8Gj3gacXIuyP2t9hy7jtfqJrb4TI3+oyws1duwSi3DtztnDmYDC232a7dMWIQgHqDG6fu2g
	baX72n9whYh8yCvxrWIbRs7zmp1Gnf60tpPgGTN44nHwmhVJ3UYiwWyd5Dsmh0bVpfy0QEu1Ufd
	dAQiBu5s3RnmhMw7hdSGJdumQjB8Ggtlc7kF4n9CoEjdoU9wG4ZKW6b0pYK1TlgT2nLY09IkQeQ
	lajToqt+qP76nQbJlckAnT6lLf8J2qPkf6W7OmZn5Gn8nLGhIS4sms65ZnladsKrWBc/G0pGlj5
	RyF35DVN60g==
X-Received: by 2002:a05:6402:4598:b0:6bd:817d:a840 with SMTP id 4fb4d7f45d1cf-6be65df1669mr60040a12.22.1796756838258;
        Tue, 08 Dec 2026 11:07:18 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:17 -0800 (PST)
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
Subject: [PATCH v3 07/16] media: tegra-video: vi: Match fourcc against channel format bitmap
Date: Tue,  8 Dec 2026 21:06:36 +0200
Message-ID: <20261208190645.69219-8-clamor95@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jonas Schwöbel <jonasschwoebel@yahoo.de>

Update tegra_get_format_by_fourcc() to accept a struct tegra_vi_channel
pointer and match fourcc values against the channel's TPG or subdevice
format bitmap, updating callers in vi.c accordingly.

This is required because VI supports different media bus formats with the
same pixel format, so only the first matching instance would be returned
without checking whether the index is among the supported formats.

Co-developed-by: Svyatoslav Ryhel <clamor95@gmail.com>
Signed-off-by: Jonas Schwöbel <jonasschwoebel@yahoo.de>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 1abb05518c536..ec4729ff3159a 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -88,16 +88,24 @@ static u32 tegra_get_format_fourcc_by_idx(struct tegra_vi *vi,
 }
 
 static const struct tegra_video_format *
-tegra_get_format_by_fourcc(struct tegra_vi *vi, u32 fourcc)
+tegra_get_format_by_fourcc(struct tegra_vi_channel *chan, u32 fourcc)
 {
+	unsigned long *fmts_bitmap = chan->tpg_fmts_bitmap;
+	struct tegra_vi *vi = chan->vi;
 	unsigned int i;
 
-	for (i = 0; i < vi->soc->nformats; ++i) {
+	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
+		fmts_bitmap = chan->fmts_bitmap;
+
+	for (i = 0; i < vi->soc->nformats; ++i)
 		if (vi->soc->video_formats[i].fourcc == fourcc)
-			return &vi->soc->video_formats[i];
-	}
+			if (test_bit(i, fmts_bitmap))
+				break;
 
-	return NULL;
+	if (i >= vi->soc->nformats)
+		return NULL;
+
+	return &vi->soc->video_formats[i];
 }
 
 /*
@@ -320,7 +328,7 @@ static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
 	};
 
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, sizes->pixel_format);
+	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
@@ -403,12 +411,11 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 	 * Retrieve the format information and if requested format isn't
 	 * supported, keep the current format.
 	 */
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, pix->pixelformat);
+	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	if (!fmtinfo) {
 		pix->pixelformat = chan->format.pixelformat;
 		pix->colorspace = chan->format.colorspace;
-		fmtinfo = tegra_get_format_by_fourcc(chan->vi,
-						     pix->pixelformat);
+		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	}
 
 	pix->field = V4L2_FIELD_NONE;
@@ -485,7 +492,7 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 	if (ret)
 		return ret;
 
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, pix->pixelformat);
+	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 
 	fmt.pad = 0;
 	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
-- 
2.53.0

