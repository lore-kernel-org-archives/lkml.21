Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756842;
	b=pjAVZloqo5aexr/OvzqvQnwW/no2sNlKoaIVRfFt76pAS9H0oH+ucV9nHxJaMzACHDOy
	 YhUGFw1v4F6YrD8MJPY4/hZVc1ME818sM6j0OWzhBUBygw5xNBJ4zZpNLJ2CfosP3sbBN
	 WpkYLJ2K3oBOVcKp+DY+bEYiyP+sZSyFariWd7//HnhxezzsFA0pVKThmAV9XPP4UBAqN
	 alysK67uYwIvE+iuO57F7m5mlnEapq0hvrk43JJ0PCeR8SdJoddJ6/pt18hFngIHIaWFR
	 1srULtHwEb3QNKuWaXFTN9SxTaiKBMAcXde8YXVZVMzv1Y8pQ2xBeg7x+DCafCJpICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
	b=D8yXiOCCwQqh5US2Ykm9asM5ytC1eIucJiEQoG+HyEnNk6bTmRbZGwoWI10TsQTTGBlf
	 IxpikSCf4OyDH7mmNH/AvfFJm/Xfa+0f/wccPHwHDCD+jBrpxjW9mqQZEbI9e6EyiEcXt
	 uj1WOENRygkItohCi1l7dg3ioO7AyoC9+qRzXQdCaOnzgajDTsaaGjUoy797k0WywGauc
	 lbveVWAPHHlnDVgyddcaZhHsDNhdycFWm6s8KZCoW0omYBdtSBh9sGfke9Y5/mtht4Cvt
	 m3aDVABuTLxxORSeICiIc950TzQQFS0eJm2A5WTS2azFXZKXyEePlVaBEpIOuYqL+bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzWa9Jlr;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C4C60A2619
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C4C60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzWa9Jlr
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552e47aa3so7050866b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756841; x=1797361641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
        b=AzWa9Jlr9z1vAZhyzseZVJGa2vF0vZ7/xLpgoifqxUIyKXlHZ5q13/fwn7FjbkDsVO
         dAcZwTAB8NTxZ47jVQZfUpjSzmXXcFsrCMswA1ivg2tKYmwBkueJC2981mVfopX0qyaT
         vjfU7PoL1ycnrR5yxLPkdzEKEsQoBvKTjlnpMZJpxDuBd96eaySjrJNY2S37TnaV+anc
         2zFx+OstgssnCaZ/4ZzLv9zPcJgesuUgqvWJUjGmuREQEA28qLkdp0fvYbOaauWPt535
         W7Oy+gpaWnjvd/T2/D8weVXx1mJt+31G6d3/iZks5ruwHX/FG7vN5MMSyTB6MLPZlnjc
         ZNqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756841; x=1797361641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
        b=2vMiwHafxg12SVjPumFfqzcga9iFbC7H1jnjSpY1dRqCx/V48N+mVkFFaOU7iMjcTL
         2q15xtccMn9eMmx+K1twUGKA4S3DXGWY+P/wJwJrnvne15nrnbgHAlZyrp+hsINlclur
         qnVMxUNXWgf4Mc6N/sb55qCSBxiOS3SgjWo61pkp/Ajv5wavZWdENYJ/VCI5n0veiCkB
         aP10xMri+B5hFOTqkO6eNz+9SESN33X3y7p1kg7d51nJ8xpJAoHPHxWmo5Mn8Ix27P6j
         gw26vSNnAGgGuNZtpc8fiTUJoOj8clK8JkjXCMYVeX9QX4StEo08MrenW/mh/JkTFPaO
         OhPw==
X-Gm-Message-State: APuU4Z9hC2G9zbyptt67wkRc2fLLO+cv6NLU+uUsBC8RlL7scIH6C07h
	Ch0apYvW8Y3NFHtIy/2yuTrEVwg1fdBA8wCsE9pqoSwK4/c2g+2sJSE5
X-Gm-Gg: AZFdTZcGHzZ2A6KCsz7v4zCkLNRA7aRvQaod9qsTyPdDBViYdm7F5R0gxYh8l5n3UXS
	HTJ1HjFABHXOEZwahemsr4pNs9k5kJNLOjfuuN9maYbHyvjMjzAMTF0PdhejSjzsgYS/NiaOAXk
	bMhLhuvtl3QBfOr5HbQOyHGqC2WieFtdVCsIohoc2XmI0n2IL10seL/ctNe0wbEPCwVaQIQeiGS
	0WcwM02IURD9uOA4Ikeiup3LoVQSnRokr+C0Ft8RblIpCHVa1lQZneuoUncRYy7n96sX20Ra8wc
	ZXtVHkMQGXAyrHPnjda+okwZXxX5e3jxIxGzcYNIrSUVSiAe0feWtbv4iEK/r9gjlxoaBoAxQpp
	xsObV2o3SxJ9Wc0E4Rm6wc9RXhdsD56cpZXTbjGqD4FVxX0gX8bvwLiUluS2L9Iw18aRkVP8diU
	jsIGtp4XD7MqU01t5treFodvxIggR20UCb0AiQ/htlrMvDYed31Kn2rH+lasG2iE4yydjyQAy1a
	IvhZS1nExin27NgRZl/hJvt6W33jGwV41O2WQUBW/exo4PYF18dBby6HLwyXOx9+GFVu0f5Q76k
	5qme8OWYSGZ23bAX+Q/rmYDb8pBI0/Si7zZIB8TcF6qcsw9VeTDLpx3SqGjFGD93QAg3k23jahA
	mVab7oEvr3g==
X-Received: by 2002:a17:907:6092:b0:c52:5bab:7470 with SMTP id a640c23a62f3a-c5596438669mr35098966b.30.1796756840938;
        Tue, 08 Dec 2026 11:07:20 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:20 -0800 (PST)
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
Subject: [PATCH v3 09/16] media: tegra-video: vi: Report stepwise frame sizes instead of querying subdev
Date: Tue,  8 Dec 2026 21:06:38 +0200
Message-ID: <20261208190645.69219-10-clamor95@gmail.com>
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

Update tegra_channel_enum_framesizes() to return frame sizes supported by
VI instead of forwarding enum_frame_size to the remote source subdevice.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b8fd5e3633c41..cc5904a577caa 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -319,29 +319,19 @@ static int tegra_channel_querycap(struct file *file, void *fh,
 static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 					 struct v4l2_frmsizeenum *sizes)
 {
-	int ret;
 	struct tegra_vi_channel *chan = video_drvdata(file);
-	struct v4l2_subdev *subdev;
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.index = sizes->index,
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
+	struct tegra_vi *vi = chan->vi;
+
+	if (sizes->index != 0)
+		return -EINVAL;
 
 	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
-	fse.code = fmtinfo->code;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, NULL, &fse);
-	if (ret)
-		return ret;
-
-	sizes->type = V4L2_FRMSIZE_TYPE_DISCRETE;
-	sizes->discrete.width = fse.max_width;
-	sizes->discrete.height = fse.max_height;
+	sizes->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	memcpy(&sizes->stepwise, vi->soc->framesize, sizeof(sizes->stepwise));
 
 	return 0;
 }
-- 
2.53.0

