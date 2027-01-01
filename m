Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825657;
	b=tqmTamTZmdtkASn6p0icPXnwZKQ7l+LEHo2M657SXKA0hrhuRoq/t5swD6ehyf4tzwMO
	 fyoa5tUOUPq0CghX48nut/z49Bv/hl0J1aRFFYBdHrl3ooo2IUrphEPtaL5egEy7UJ7yd
	 RB4bjYqXzr7EPyz/epR7AW4QWMIgI23fFwjlO8KoyKrnHGf1JG6CLqEnt+XnPa/ZW8Pc6
	 YLtDEDsD91hl3mZZoTvO6GXvi0tF3RwDReU15y03uEtKwtQWXGkkZCgF7Erv6xzvqiJJD
	 2KFHL8+RpqZVNOSuYXUI7wQtor8E6xCUnD6ft/fD40ZWdWGNHxdos9FVwb9QuLS5PXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
	b=u0afJq8VN6nuUfKKEyeEFgvuE04ZHicyshmb04ne/IEN9okTDTqqFKWbFw7hd96nnw8V
	 sxkUAQ4zfukMUb7++ZQQriRnyuyU6lPIsJPI4zcVpNYTgEs0dhTqh7+xQsy/JOoyAHiij
	 0wToJIm4Z6m2syMrTp2oAok6m35VlJS1ueS+JXTRBnjklwg1qARsTCIjApd/nJcc3LVeV
	 1+s8Eo/Gv7LPfi0ITW0GpEkRTcUFyAcHzERdoMsFpwy4FaICoMk3UVpvlwhVI1V/lP026
	 AOafT97H6jHJLbN6EXQ/JyPfHjl6wsoUTffMuXL6a3SVOW1NMrqS+5yPui+qwi0C7MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+AESkiO;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB61606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+AESkiO
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so56817985e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825655; x=1799430455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
        b=a+AESkiOPVHQn8NwhhXaaOBBsCNdnBuWlBbX0G5dVGCHNMbd5QpXRUxEQIuf2EDRQY
         34y9DXAcUFAyoYkCWcRxsYP55eHQH7qLHEatHBWpNBhFQfkQhhT6R+0JqztJzTFxCHLS
         mpsurh3w7eyZzKFmbfCiEx5RHgOYdvm4NN5g2vZXnPgGYi68GtwfXPCwEN5+wglVV9cn
         bv37n3hkMuIrfI71TR6SeiPX7HxzSr7MKw3+493aKa4R42UE6dkZpRGeoBQA+d9sbQPU
         cSiw/iZcj9WS7DN0QG1eyQEXNlBECR+9f/gWs9eh6bUzSGria4Kw2r1dIaBiHnXE2iZ9
         nNng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825655; x=1799430455;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TU0NIg9kxMoNGa+T51WWoMH/8XqPtYzwMvBf/V21FtA=;
        b=HaCT9uuHvNhGilIKEi6YBiT6+Q1SDBhDKA6d/Y/Iq0RvNRi822uQP4K05wkYSUYuvR
         RS9TpHCQNvDnuW/k3nxUwcRmLXeRqNbHIuZBdj5tSXeRQ5yPzPQBfsC4yDPfxbfh2QoH
         6abiWmd1bJdR/ZfovONPG8KZ1d9DM8J5361zWxeAVllTPK0HqUGfvOiBbglFGeunbqgp
         X5CpCTIxYIXuSRA8TRlvlDZ55kBOO4w1NtT9/TwuADM725tKZDvoXNgcS8NX3K/i02y2
         ERSiuOldQI8h1NS0eE+WSqWIvUjV0LDz+qAJDO1wRnOxMYyKdzNtMk+1rqG6+vEkx6V5
         16KQ==
X-Forwarded-Encrypted: i=1; AL+hErFmlLGok7/QNpHlWqvYuEmZ68HNKS6Ad1srw5gX+oIEhuTje8czH5q326ZVI8NEIF1uM3hU6WX7OmtvsUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoNoqnYzQh1rb323/J8xjlGX+LB+7976kJHHtaAS0noWbXbij8
	IlJhe1z+TKzcIwcphUGf7xVqc4+5xqhTMTI+PsgSGKjemEw8VsavUERz
X-Gm-Gg: AZFdTZf3saWXYzGswzTMeT7V2JG1XvMrDNRQM7asxp7eOgUl0Y9npc2gEr9Z/DVQlj2
	qPNqWBZDCrwVwOSZQmw69m4oJFv7ecy8PEsUDE45zRhYrsFC3n7K7zBjZ3CYmH1vT4TqWMm/cbp
	J93p1cbRckE83vO1yBpIn75Z04re6EINzBbRT4s6GmgQG5Bst5qNbY34umkMDqz3gfgm8Kuxjd+
	p5s/NeBC2Djq2sTMlny2zh1XYIFGqAOjyDcVRHoqniuNVazo3mKB7W2PezHOTEpq4IR4uUpHDFG
	gRMCe/Y45nFAUlX+aVKavk5qBIXtIgj3BCC0vv+5oNW18bt3Kde2AmCmejtvJPEy25sjcMcqXyA
	b7sxnornBD+tf5VVPLQzN8RRi0CijOFBXA0Nyi+yRGMMArwlKy5bRvyRFNAqYE+Q4kk3fC2aVg4
	Qt2cORgX7bs+L7SEOI4I/3afOjfyMGn525WKaC9ih0uNmtA9Nu+7ErIhgI/fkPM3VL8LNczt3QC
	Xp7/3ByjJD2awCZPWhBgF+FzbEV2RZ1LTPy4WH3xtK1H5DYIGmr6Eid1U1H7wxBGhTvETsdilzw
	eXHTO14Mn57OXRcnaJRmdRln9gwsLxha5OL5TYWnKhWQgl2zz+a48W/nvtkEf2XbMIviopG1USK
	bFmzeRhG8oX4yPdWgcJU=
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr508411015e9.35.1798825655315;
        Fri, 01 Jan 2027 09:47:35 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:35 -0800 (PST)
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
Subject: [PATCH 03/10] media: meson: vdec: resume if the CAPTURE buffers already fit
Date: Fri,  1 Jan 2027 18:46:52 +0100
Message-ID: <20270101174659.883-4-sancelot88@gmail.com>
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

The firmware can parse the stream header after userspace allocated its
CAPTURE buffers, but before it starts the queue. amvdec_src_change() then
clears changed_format and waits for new buffers. If the old ones fit,
userspace has no reason to change them: STREAMON does not resume the
decoder, and no picture ever comes. With ffmpeg this happens at random
when a video starts.

Remember the resolution the buffers were allocated for, and resume at
STREAMON if it is still the right one and there are enough of them.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/vdec.c | 17 ++++++++++++++++-
 drivers/staging/media/meson/vdec/vdec.h |  4 ++++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index c7c755ea9..7c7c8331b 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -250,6 +250,8 @@ static int vdec_queue_setup(struct vb2_queue *q, unsigned int *num_buffers,
 		}
 
 		process_num_buffers(q, sess, num_buffers, true);
+		sess->cap_width = sess->width;
+		sess->cap_height = sess->height;
 		break;
 	default:
 		return -EINVAL;
@@ -278,6 +280,19 @@ static void vdec_vb2_buf_queue(struct vb2_buffer *vb)
 	schedule_work(&sess->esparser_queue_work);
 }
 
+/*
+ * The stream header can be parsed while userspace allocates its buffers. If
+ * they fit anyway, userspace has no reason to change them.
+ */
+static bool vdec_cap_fits(struct amvdec_session *sess)
+{
+	return sess->changed_format ||
+	       (sess->cap_width == sess->width &&
+		sess->cap_height == sess->height &&
+		sess->num_dst_bufs >=
+			v4l2_ctrl_g_ctrl(sess->ctrl_min_buf_capture));
+}
+
 static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 {
 	struct amvdec_session *sess = vb2_get_drv_priv(q);
@@ -301,7 +316,7 @@ static int vdec_start_streaming(struct vb2_queue *q, unsigned int count)
 
 	if (sess->status == STATUS_NEEDS_RESUME &&
 	    q->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
-	    sess->changed_format) {
+	    vdec_cap_fits(sess)) {
 		codec_ops->resume(sess);
 		sess->status = STATUS_RUNNING;
 		return 0;
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 7a5d8e871..9af51da76 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -209,6 +209,8 @@ enum amvdec_status {
  * @keyframe_found: flag set once a keyframe has been parsed
  * @num_dst_bufs: number of destination buffers
  * @changed_format: the format changed
+ * @cap_width: width when the destination buffers were allocated
+ * @cap_height: height when the destination buffers were allocated
  * @canvas_alloc: array of all the canvas IDs allocated
  * @canvas_num: number of canvas IDs allocated
  * @vififo_vaddr: virtual address for the VIFIFO
@@ -258,6 +260,8 @@ struct amvdec_session {
 	unsigned int keyframe_found;
 	unsigned int num_dst_bufs;
 	unsigned int changed_format;
+	u32 cap_width;
+	u32 cap_height;
 
 	u8 canvas_alloc[MAX_CANVAS];
 	u32 canvas_num;
-- 
2.43.0

