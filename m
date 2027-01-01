Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825664;
	b=NJ6Bt8Vy4BiGl9X5WeVC6QxkyrGz6frc7VsFTMKt/RSf6IfENo/L9z0MRYb/2e88K5dz
	 a4+t6WERzg1DNU/v5XJABaklHGa7a5s0xaDqr81Ehw//IaX2E9G8qdRMeY+XQqjDgA1Zf
	 dggViCI8Ss2YBRMWG2RpJD46XJfhuDlwhSifDeJyNPFIYgjCrVLxh7xZtKA0M2xM8nIZG
	 HmKcizFdiAmbtZloCfHDdJn0y77SPcOulmW1KlB/22LKCc20sow3Nn5WR2Y+aft9n417z
	 wEdlNzzHgobDpB06eyzKcOE0+ppuW8cfILfuF5bqF2pT9mKtoNRwSSsm9FWTi1l8lJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
	b=TLW9/fY3wu+yIQPvUqwr/huCfS2UFKqrxQCfGeQAlBTLKbushADBSnl7+U7TWNnkp3wt
	 p94Ip3KipmQt0tA6xjyW2Fc04FKqCB5yvppEqaBabaS+c0Jq7jbSGKAzELo0REXYDl/d/
	 i3YuEum6AULbi4EsLF2FgBkZvQH94lHQg9e1tjGN6u7yh4NLYoU5btjOHPz/o4wev1LhO
	 Zi/IXJ1du7jdaBd3hN8boNLcK5zz4VF291Swde7MrdOhVipPFOVrgUUGAtH0w+V+0c44n
	 4Q1+QqQ0Ud/M89/+I0Y5YalrgbfxRGEeLX/MFrMwMyz4oL3EFar424s5PohI4rteEVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJyr41pZ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6EE606A68A
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC6EE606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJyr41pZ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so61347275e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825662; x=1799430462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
        b=CJyr41pZpr2DmP3SKegGHu3TKXpYmKhVdxNlgevXipzIKr0gaueinX4/VInZKBW3EO
         MHvU5walP0MTAea5VKy0cHr1c/Rqs8PfsGDv7afIl6HI29BFAVkUUEyA2Jo72P/YuTA/
         gOpzOJEnRUVqf2hab/N/pkvdeDwJCT/5eojndwjoDosHj25QV/WTVHHXCgyT9C10+hy4
         QVsU1ROWCss77WRWgxjU5Es7EjOq6IdhAdV+fpBXlf9bSe4IiepBbpoRNfIXeoyh2yEZ
         WkYrTG/5RDu1noPmiZcwzKxJm1wmJzyUkt+NzohAAqXJTwpx6dK5d78YepDsMnScQis6
         4yjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825662; x=1799430462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1QAn7ES5FSlQp68SGfRkbuU5FqhKQ/cVgaP95H3E+XI=;
        b=elc+m8QqCWljtmo8kB3ZTeu+bOzoWK5UKglRNzsXX8wA83II4i4GW+O6FMMSLWBJ9T
         yHN1FGB1dDwhtqxhCjyhQ4xaF9DHw+/uGFwHDRPn+4G2EhxGs/n1nDyG4t8effAXXOeD
         za6hM4yWAQZw3B6o0UWrEduSQ0JDAJ/vQgMZI0lf17nPqThJYV+8sPs5KBgVkybPKpuf
         y4WsseAhHnsST5rkHDftk5tyC5EttRn+9OODGxOpOT9c9NJcs45bzkhMsEKF6XWm8PzP
         lsg0/fqphcDO52K5u+b6XPh7CN0miF4NdoMq+GmSIJiZDGCLqXMQn7CLCR/vT9FtbGB0
         JrDw==
X-Forwarded-Encrypted: i=1; AL+hErFd+tzrfTJ2yFnLPbqcfDSXFwkDWFqj+jedA16rPBMN0t390SlcsJjJlf9nnOqIAUIhmYxm1zfMZDjNsps=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnPDuDaa7HfrHJonyqX/98hzkTRVfH6hFJOUK4eEIxeYE5SHfo
	JawwsIHJzIJQ0zE33H206qavciHoSBvmkHowMYj0hvfaaFSKaRmzs++3
X-Gm-Gg: AZFdTZfgw00j554VzDVkX+XgsQfwvxnOds/zpwZYU09gWT3S0/XNFrTVA2reEIpP6jc
	gFe998IFetMepWiUmWLLyjhUzX69XPj60op7Yup55BwdDQ4NEetYOrd0O53ruBUsLARMYeBf0C2
	/JY9ZubfpV4vPJ9D1ettomF+tLEbpaNA6nD9xxbCFHmd/bNAWoNYxi7q98QwrWyfBcKdopiiZtD
	gan1zbfpF9bCJRq0tXr4I5jeqahS248bdjIhPj1hSj8fsJ4eL/zGBkqGmF7xiWrgeRKMxbAgPuu
	uOmOMipuHlmU7+5uJKhTupK0HskhFNlC6mJDjjOLhv1zUdoT51SgaH9z4GNsOp56hfYelFr15Z4
	YX1L4dNQj7qj0bzbHGo1F/BuSPPqUPOay1/lXZfI6bzdolIhu+TftxrYnNsL8h2pdB8FG2xFiyv
	SzauNwAYQN4S4Pofy+YyrZPEisLKYA183LbYVIFdQxfKawRCFmRNc8MOaIQxMqqRxrlA6NIH8tU
	v1g7KCtrRXla9KLSS2eoXWIQRFo0A8JoFMXEFSFBgfyc9nW7n24MBpXeA+E+1MPAEom82iJ6gIF
	UWo6rtL2uzOQPUbLBSihW/aUgqcHiYk5Oz5B/5soCfiLbKjr292RG2D/hYPKRuzw/vq/ND+qHme
	d3x31TGAR1DJTZqlo3D8=
X-Received: by 2002:a05:600d:1c:b0:4bd:bed9:22ab with SMTP id 5b1f17b1804b1-4bdcf85bce6mr397382025e9.1.1798825662071;
        Fri, 01 Jan 2027 09:47:42 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:41 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 06/10] media: meson: vdec: vp9: do not loop over the buffers in use
Date: Fri,  1 Jan 2027 18:46:55 +0100
Message-ID: <20270101174659.883-7-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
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

Userspace may queue a buffer that is still a reference. When two or more
of them are queued and no other, codec_vp9_get_new_frame() swaps them
forever, in the IRQ thread. This was found by reading the code.

Look for an unused buffer once instead.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 25 +++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 5dfd44e9e..33f2a65af 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1201,31 +1201,28 @@ static struct vp9_frame *codec_vp9_get_new_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 	union rpm_param *param = &vp9->rpm_param;
-	struct vb2_v4l2_buffer *vbuf;
+	struct vb2_v4l2_buffer *vbuf = NULL;
+	struct v4l2_m2m_buffer *buf, *n;
 	struct vp9_frame *new_frame;
 
 	new_frame = kzalloc_obj(*new_frame);
 	if (!new_frame)
 		return NULL;
 
-	vbuf = v4l2_m2m_dst_buf_remove(sess->m2m_ctx);
+	/* Userspace also queues buffers that are still used as references */
+	v4l2_m2m_for_each_dst_buf_safe(sess->m2m_ctx, buf, n) {
+		if (!codec_vp9_get_frame_by_idx(vp9, buf->vb.vb2_buf.index)) {
+			vbuf = &buf->vb;
+			break;
+		}
+	}
+
 	if (!vbuf) {
 		dev_err(sess->core->dev, "No dst buffer available\n");
 		kfree(new_frame);
 		return NULL;
 	}
-
-	while (codec_vp9_get_frame_by_idx(vp9, vbuf->vb2_buf.index)) {
-		struct vb2_v4l2_buffer *old_vbuf = vbuf;
-
-		vbuf = v4l2_m2m_dst_buf_remove(sess->m2m_ctx);
-		v4l2_m2m_buf_queue(sess->m2m_ctx, old_vbuf);
-		if (!vbuf) {
-			dev_err(sess->core->dev, "No dst buffer available\n");
-			kfree(new_frame);
-			return NULL;
-		}
-	}
+	v4l2_m2m_dst_buf_remove_by_buf(sess->m2m_ctx, vbuf);
 
 	new_frame->vbuf = vbuf;
 	new_frame->index = vbuf->vb2_buf.index;
-- 
2.43.0

