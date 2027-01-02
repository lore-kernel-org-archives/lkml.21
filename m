Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872347;
	b=X4yuBOabwaZiT3wIV4lg5uKKnquIvWd+Xl6c2fFwzvwMefXqaz76tidqgh1Y46Dr+EwO
	 642zBEe/wLofOYe0t4mLipf+1Rpd9s1nkQrMvtx9K88G/UJ1F0zSOTLoHtcz7MJwWBtZg
	 ZpHpbXZVIlctRV2KVKAPt11kPPziRbstD46fPqi91gnU49zVpolaWWzGaui0LxkRsbxZ7
	 HmYRUFHcrJ+kD8Oco2i2E3/fgeHn+J0LXr6Kzv2kfxeqmnCkleVchA7nzi+KKYCTuWnED
	 4PPk5uNBeMq3S6eDdjLqzHad0+0wrQqg5FuE2zxchP7fmwPpArrVbN2SFGTznp5K16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject;
	bh=I64JMD2+o2mBeEtHoFPSHJidjlJtlwKN26oe/5hESyc=;
	b=qXLiApEXo+7SHRcF1/CL5q6jlGrN7JycsspKZ6lP8p/6tpeJmN8g1filerLF3ElKzVrk
	 wb8QzA5ANWSYuyuYjKy9rba/XU2PJtpKAUFjmOejav1jz4cTE24IqEtrHeHEnH5pS6aEM
	 M6nyf+PeRQcVdtke2MchxfXwS/SKtEkk3RoPxGeMLLTfLikjb6fHmA2bs7dYmOKXfixnI
	 fS5HTKWxH53Z29O7ofZWzIDZUTeMcAivHvvg/dc+nzVCuiI5uD49YJyNXBKrxrz9Guugs
	 vls8HJR1LDbAX5nwdbp9qQ5E4mqwiJ3OFu9KJ3dhpNoFvL09l4CNs4JH3CWLA+6wwLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kWyT3b/W";
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38311606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 06:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38311606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWyT3b/W
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952863b7614so1444974685a.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 22:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798872346; x=1799477146; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I64JMD2+o2mBeEtHoFPSHJidjlJtlwKN26oe/5hESyc=;
        b=kWyT3b/W/cMkXDbyIwmCwhe4p5nQV6ZliWgon7s1wpl5OyHWxa4lI+MPjJlM+NSXwm
         epE5bwFES5izOf3cVT2nPSuuWmmaF6fmvIscfRrfbH5e0VYEIF4vqpz/qgiCfNTO5Oe3
         LIGnCYiUkIuwYNh5a5WdlRxNKeto6GnxgMpA6nIrBGz+tG+OCV2/bQMVePTfEQg5c2ms
         AwDv2CemsUcTLUQRpo56EN3BB8oUXV5T/I8Pus3qEQniCzGVyYfsp9uJR+Aj1MXdV664
         gdtjUpraiC2aSrCNeKhe4G4oNHfNjP6fV6qjtK4TivbJ5qMTigxXwzfuhTJofzHnIyWf
         OS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798872346; x=1799477146;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I64JMD2+o2mBeEtHoFPSHJidjlJtlwKN26oe/5hESyc=;
        b=MCWd6SaMRbybOgOkiZeKBnPAc05x6SU03yjiFy8Xv+69WSXy3vQbrIWQ1F+W7Kg4mE
         7nhyklQr4LjX7foeU/X9foZ5wmllyaQpUKvg/WipggC5ZJ+AQUltz1akJjRrp/FEE7aR
         R2YFOIS0IAaVPqE3Vi6LRRL5c1pFLUGMRFTtvhIqYZ22DSYQLPhForZcpsj50oawjKNF
         cC8S2SPcg6qaPvSCzDeEbofye7y+IekfVwgcKswvv3ychBOdxHku1twbrEB4M+qy/knl
         aV7RdHmy20R2VS/Or6W2nfCLUHEJfGZqRxl7mkijKQY2k9XOuS2O7FdMu1X518s48KNg
         a5+g==
X-Forwarded-Encrypted: i=1; AL+hErFkknYQ+/beKcTG4sJn/m4A0cNXMCyG9MJ/60Ett6VEN9ZtTJQ/hnUxrjcW5REO+dPIebkZ/Q0sUE881eo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7Mh9TJJL7WAjyJORr3/OPyXjpE7PDB19uXBmVIczZ5PCQ7BZg
	ZPrwk0KLg9w9f1XNWbR5igr54Y/yCuFbzq4JYXPAiKSY4z7Edww8Jaaz
X-Gm-Gg: AZFdTZfU4OHalTbiMncCA61rFyfkAuIAFQzoi22+y2o0rszlLruJzZunZv36Ept/Pr+
	5OiEGAHmquy7XjtjwcMXM0zSf67GVtF6B7uoBd2aQmiW6fguoED6dqLb55OeBQKQggu10+nHVQN
	J+9Esm7p9YgtPbOesM13isDNDUBbzeSIgKYtlUehHJk+C9NI1xrcw6zahOg7ZJ+RxR4Kk2S6ESO
	cvbV5FVbNRrioJuwhqMhG4Q+aBhvAKZNJH+RLfVqEXSBWxfAH8mqbnSXm7IQUbHdHJlSTIPGqcS
	iOe6rJlphXy19NPd+oHhNgvXBAtzUF0sa6sX95KOaxX/4M8GlnGRK8PWd7TZUxLY0L87DmfsFw8
	0jtp2KFQIJinFBnWte1KdLO620W4y/UCM1fmxWZQB2c2DKGhh1pKLYbbA7yLn+MwfEPickLaXmo
	Mt1TI4rrudXJb+vs2RH+fzg7EqFn1GtMlk4GkBNeCfiiab9N9OplU6sDYAknfBy4/Tek59PbnEX
	kgYvcsIrKdB2iBk8oOj2XRSViUKO49LFnGDo40Dfi5g066jptiV2++QjxbGt36Sp4bN39LvGru0
	YxZ2vLFL5PA4JVoEli62BFOWvAMBRoF3l55AUqG4sA==
X-Received: by 2002:a05:620a:46a7:b0:949:733e:dde5 with SMTP id af79cd13be357-9562c6cc5e3mr6627757185a.66.1798872346071;
        Fri, 01 Jan 2027 22:45:46 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm3200980785a.26.2027.01.01.22.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:45:45 -0800 (PST)
From: Chase Fiore <chasefiore@gmail.com>
X-Google-Original-From: Chase Fiore <ChaseFiore@gmail.com>
Date: Sat, 02 Jan 2027 01:45:35 -0500
To: Hans Verkuil <hverkuil@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270102-vivid-bufsize-ba01f673e031@mail.gmail.com>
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
Subject: [PATCH] media: vivid: fix capture buffer size calculation

For formats that put several planes in one buffer, tpg_g_line_width()
divides each plane's bytesperline by its vertical subsampling, drops the
remainder, and the caller then multiplies the sum by the height.
vivid_thread_vid_cap() places the planes multiplying first. The buffer
can therefore be too small for the planes written into it.

Replace tpg_g_line_width() with tpg_g_buffer_size(), which multiplies by
the height before dividing.

Fixes: ba01f673e031 ("[media] vivid-tpg: add hor/vert downsampling fields")
Signed-off-by: Chase Fiore <ChaseFiore@gmail.com>
Assisted-by: Claude:claude-sonnet-5-6
---
Tested on 4282ca8931bb with KASAN.

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b..9922d1ce9 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -109,15 +109,13 @@ static int vid_cap_queue_setup(struct vb2_queue *vq,
 		if (*nplanes != buffers)
 			return -EINVAL;
 		for (p = 0; p < buffers; p++) {
-			if (sizes[p] < tpg_g_line_width(&dev->tpg, p) * h /
-					dev->fmt_cap->vdownsampling[p] +
+			if (sizes[p] < tpg_g_buffer_size(&dev->tpg, p, h) +
 					dev->fmt_cap->data_offset[p])
 				return -EINVAL;
 		}
 	} else {
 		for (p = 0; p < buffers; p++)
-			sizes[p] = (tpg_g_line_width(&dev->tpg, p) * h) /
-					dev->fmt_cap->vdownsampling[p] +
+			sizes[p] = tpg_g_buffer_size(&dev->tpg, p, h) +
 					dev->fmt_cap->data_offset[p];
 	}
 
@@ -151,9 +149,8 @@ static int vid_cap_buf_prepare(struct vb2_buffer *vb)
 		return -EINVAL;
 	}
 	for (p = 0; p < buffers; p++) {
-		size = (tpg_g_line_width(&dev->tpg, p) *
-			dev->fmt_cap_rect.height) /
-			dev->fmt_cap->vdownsampling[p] +
+		size = tpg_g_buffer_size(&dev->tpg, p,
+					 dev->fmt_cap_rect.height) +
 			dev->fmt_cap->data_offset[p];
 
 		if (vb2_plane_size(vb, p) < size) {
@@ -554,8 +551,7 @@ int vivid_g_fmt_vid_cap(struct file *file, void *priv,
 	for (p = 0; p < mp->num_planes; p++) {
 		mp->plane_fmt[p].bytesperline = tpg_g_bytesperline(&dev->tpg, p);
 		mp->plane_fmt[p].sizeimage =
-			(tpg_g_line_width(&dev->tpg, p) * mp->height) /
-			dev->fmt_cap->vdownsampling[p] +
+			tpg_g_buffer_size(&dev->tpg, p, mp->height) +
 			dev->fmt_cap->data_offset[p];
 	}
 	return 0;
diff --git a/include/media/tpg/v4l2-tpg.h b/include/media/tpg/v4l2-tpg.h
index a55088921..98e2b5b17 100644
--- a/include/media/tpg/v4l2-tpg.h
+++ b/include/media/tpg/v4l2-tpg.h
@@ -478,19 +478,25 @@ static inline void tpg_s_bytesperline(struct tpg_data *tpg, unsigned plane, unsi
 }
 
 
-static inline unsigned tpg_g_line_width(const struct tpg_data *tpg, unsigned plane)
+/*
+ * Size of one buffer holding @height lines. The planes of a single-buffer
+ * format follow each other, each bytesperline * height / vdownsampling bytes
+ * long, so multiply before dividing: dividing bytesperline first loses bytes
+ * on every line when it is not a multiple of vdownsampling.
+ */
+static inline unsigned tpg_g_buffer_size(const struct tpg_data *tpg,
+					 unsigned buffer, unsigned height)
 {
-	unsigned w = 0;
+	unsigned size = 0;
 	unsigned p;
 
 	if (tpg->buffers > 1)
-		return tpg_g_bytesperline(tpg, plane);
-	for (p = 0; p < tpg_g_planes(tpg); p++) {
-		unsigned plane_w = tpg_g_bytesperline(tpg, p);
-
-		w += plane_w / tpg->vdownsampling[p];
-	}
-	return w;
+		return tpg_g_bytesperline(tpg, buffer) * height /
+		       tpg->vdownsampling[buffer];
+	for (p = 0; p < tpg_g_planes(tpg); p++)
+		size += tpg_g_bytesperline(tpg, p) * height /
+			tpg->vdownsampling[p];
+	return size;
 }
 
 static inline unsigned tpg_calc_line_width(const struct tpg_data *tpg,
