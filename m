Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613092;
	b=ti/vBJ+aIafk5zc1letaEPgabp0ftamIw+o4aSg0tXvBWKX1l+cedZLb+tC+meZ0Jmef
	 bjqW0YfvtrLp3RnymeelJf9U8l51tEiE5fkiDmodjNuAJq9LcssVDH/zneBUU8hw0Ki+E
	 CxxXN8BXGzr74HhzcxJ7rfKO1w87icJ9n1sK6I1vgJplz/h/gp1AXAdqyDtE+DE+zFVdN
	 R/kJ7zA1ILSZr1TXtTOPpjEvMKKDrP1/Z6VNUO2ns93wxFyc0Ml5MC4sbbfMyo3Av2WO3
	 10RMWxS5GSpZw2YSUX3GUNEGP2AlitzeEKkGUp1ItNO/ko/4nwybua0yxPhYPSgFVsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ksd3G8AuDUIxepGwGGRj87B8YtB7DYlwV5n5n7mvlg4=;
	b=4YiChEcpBXQFuFWU3+QBZKptIs2zw9BvHfLwJ1NeS+9kVlEBdHqkzlH/0dg2mR8vS22Z
	 jBJPcCHddSc1fpStv3s+TWNYg8psHu51O+sRbq+1nyA8la/XnNHvYdhyJhHKA3SHbrjXM
	 wGr4Dq5BvPV6PIBNRvJgMHeZ4Lu/eF+UJlen2BrbzpeMHMB0M4+Vv1GK4xU5kB9q4Z/TV
	 rrlKk24kGQ3PCawI/2zIRdzOt+8reojydzNRl0+1plu7Kz8bVUikwu2oqhty1VHg58MNE
	 gv9IwtV/oKV4oPfegtuauXvuGehC/7q1do2ihJy18O+bw34gbF6yPcENcndEz5zvUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQlYKVOS;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0670E606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0670E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQlYKVOS
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so3125855b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613091; x=1799217891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ksd3G8AuDUIxepGwGGRj87B8YtB7DYlwV5n5n7mvlg4=;
        b=vQlYKVOS8/XMgoXBAysFSnCGso652TVQ4gJNF1NGZvLQ+pTbRodItd9267vMwYOqqf
         76CcWxqYosq9PFzCDph4nd/dzaBDpy8LLiT745W0U5Nrgo8IYrYfzIrGmRpC+/+TqSK+
         ViWFlV3SOpxeGSxNEWitT+mg66ATNP/PAtjgEI8M7/xhmK7794GXu+AK+yHWhRYn2OGy
         040iC66OWs3MyODsDunc8UeBiAx2jP7HYgHEgvHj4zEljBc48jFIbbHtzjs3JA9xmyiV
         i7cgXovsC3bflLwRhA/7sesJ3zdZgsQTMj59t/eU1L3d7QxxqnrutjedaFZwEoQDwkH4
         6Siw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613091; x=1799217891;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ksd3G8AuDUIxepGwGGRj87B8YtB7DYlwV5n5n7mvlg4=;
        b=R2jset2ljCnwcHhGY1KJWdBT6z7TV9wXCtAlbHdQjpqZ9ghDuT+nfzIqtYvuXQhh1I
         sjQthAPlxVLjizFJOK5BSRT39MiGjGCXyRw7I699Gl4blQW/rPoDJRXWPEyOGdsKOX2x
         xkFvLlZia8sgWe4pA5kZckC5hWP2dLtxWXkwjSaLc6B6F3/GedlTn5sOdXl1xcAOWSKQ
         5j7ftFdVgP+UzER1RXmFgN8vRCKMx9nhEa4Qu7I1dFLqYttemKvswrGybXwss7+pnPDq
         b03gADsELB87NP1WVKZ71oeiTJZ0mv+pQ5vqF8VGHAjaH1+ErTVTemWGJcsnNx5YXMaq
         MUfQ==
X-Forwarded-Encrypted: i=1; AL+hErFX49mbeYtVPant5bkpZ5GEns+3vQwufk41w0VeSYNHcewvZ7pqwgB/gOowVCdv65KZaaVDqfk9LY5ypFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLSOn+FfxvU7pWDVJ5RZvpsyw3l5vEDanVN3bi9j1GB6sJZBXv
	6/RCHoGFHzQK1w9G5+ZFlxUDRqPzongEc4JH40tjv/HStaDy7drcoz62
X-Gm-Gg: AZFdTZdoFfvR00wiECccMspRa8pIkxeQlYT8gZrII8jUA3NzN6CzLzFNytSR1sYFR0r
	KNZTYDk7Kn0Rdj+lxNy9FZS0sEhcTNLMQFDLQRkFV42Z3j7RQd0sQ0UmI/EbsWddZ4JwRoHjVuE
	//Qw6rcicHWJ56VGqBHxGVzwIse0AjLa3FE5SPCGRPDgFjANVeSdxNiKU80wv+/an2rDlaggPvR
	6XIjWMDqGuyGI6aK3YaZfUx8rTAutnDw3UGCovshB/iy5mmlwhCUHS/pNkhXqKTJU60GExcILEs
	MkfU/Gq4VpnsINuzx4IKwL2A8dtH4jruT2rT9pll5Z/FcZZaYbN2JJ+Eyq/p7Q3wb5bKjBGEUL+
	dDZR6+jJ5Jg2N8abFocJy2RzKtvKKC53iADVhsVgbE7os3PbDdJTGnzoImjuIrZQwdf0LoePvrF
	8MR/QrUdfwFMoFortWJFW/wYdaft2VsLPTTWsjb8PdRzsXgCxR3MVWOvQGDzCWs4SrFbQchPJ8u
	k9e+ptD2lZnH/WV2V0vOh8LotjC/jzhPn7ZbWX0RTSXSXQsQCBxrMZCNDf4//3x7I0YqUnHrMfQ
	Y4NkUYQm59Gbff01hBczD5Ue91SsPOjE2ZA=
X-Received: by 2002:a17:90b:1b02:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3bbbb7c3b32mr20849070a91.47.1798613091282;
        Tue, 29 Dec 2026 22:44:51 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm52351470a91.17.2026.12.29.22.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] media: sti: delta: unregister video device before releasing m2m_dev
Date: Wed, 30 Dec 2026 14:44:46 +0800
Message-ID: <20261230064446.1396012-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

delta_unregister_device() calls v4l2_m2m_release(delta->m2m_dev) before
video_unregister_device(delta->vdev) and without holding delta->lock. A
concurrent open() can enter delta_open() and pass the freed m2m_dev to
v4l2_m2m_ctx_init(), causing a use-after-free when subsequent m2m
operations (such as v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  delta_release

Unregister the video device before tearing down delta->m2m_dev, detach
and clear delta->m2m_dev under delta->lock, and check
video_is_registered() and delta->m2m_dev under delta->lock in
delta_open() so in-flight open() calls past v4l2_open() cannot bind to a
released m2m_dev.

Note that file descriptors already opened before unregistration (or an
open() thread delayed until after remove frees the devm-allocated
delta_dev) still require converting driver state to a reference-counted
V4L2 release callback.

Fixes: f386509e4959 ("[media] st-delta: STiH4xx multi-format video decoder v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Detach and clear delta->m2m_dev under delta->lock in
  delta_unregister_device(), and check video_is_registered() and
  delta->m2m_dev under delta->lock in delta_open() to close the race
  with in-flight v4l2_open() calls.
- Clarify the remaining devm lifetime limitation in the commit message.
- v1: https://lore.kernel.org/r/20261229044934.2618673-1-0xbeac@gmail.com

Notes:
  Compile-tested with W=1 (`drivers/media/platform/st/sti/delta/delta-v4l2.o`,
  0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN
  QEMU guest using an out-of-tree test module, and verified 10/10
  iterations pass cleanly with this patch applied. Not tested on
  physical STi hardware.

 .../media/platform/st/sti/delta/delta-v4l2.c    | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/st/sti/delta/delta-v4l2.c b/drivers/media/platform/st/sti/delta/delta-v4l2.c
index f1aeed6..78e82b2 100644
--- a/drivers/media/platform/st/sti/delta/delta-v4l2.c
+++ b/drivers/media/platform/st/sti/delta/delta-v4l2.c
@@ -1628,6 +1628,10 @@ static int delta_open(struct file *file)
 	int ret = 0;
 
 	mutex_lock(&delta->lock);
+	if (!video_is_registered(video_devdata(file)) || !delta->m2m_dev) {
+		ret = -ENODEV;
+		goto err;
+	}
 
 	ctx = kzalloc_obj(*ctx);
 	if (!ctx) {
@@ -1796,13 +1800,20 @@ err:
 
 static void delta_unregister_device(struct delta_dev *delta)
 {
+	struct v4l2_m2m_dev *m2m_dev;
+
 	if (!delta)
 		return;
 
-	if (delta->m2m_dev)
-		v4l2_m2m_release(delta->m2m_dev);
-
 	video_unregister_device(delta->vdev);
+
+	mutex_lock(&delta->lock);
+	m2m_dev = delta->m2m_dev;
+	delta->m2m_dev = NULL;
+	mutex_unlock(&delta->lock);
+
+	if (m2m_dev)
+		v4l2_m2m_release(m2m_dev);
 }
 
 static int delta_probe(struct platform_device *pdev)
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

