Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887689;
	b=lGdOeENlI7qxR6zBvsMnIwpc/Aq0u4alaztgbJ2l0HDx0Tfq8XoMaroJQTrLhn+0Vs6x
	 G84RW/8bC6SJAKEccfxYfPbhbHU4CRvpuOCnoJbTmz7KXMt4CQOdKxNtC1pF73ApDBrq4
	 oLA/kRkprIOnB+rkiFNXW8jxY6Qqfli7v5mUxdmXgniQrKezvyFC4bE1jW30o4PinD0lH
	 ynLn/WpDdvXASpNxjYLqbe59mvqyJgD0Qf9ToZ5A+MCAKHmxP88GDH+nXZF5MrIYZr/FD
	 htOkcS2mErPkAeOXzKm1ztDTjKQo/aInmXyCef7YJ/+S0WGH6GnEHLNR16fhZmaottw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+q/he4Oz/Y7IDCN8rs/7/KmyKb2wTJXcOEcxXD7ngdM=;
	b=Kj67hk8lqu8zk6qGjh9pPdV5jY+cFNBywV4idFKsWAa7p2t4YnDsOuE6wLzCy2DOGEDY
	 ONR9qkt9w6s1BHaIyBYIWebcBxZxe6UKyHrsAkhkedidI8u6e9E0sv+/TyST3JVfL4lkE
	 4NZCCaEFu1jC++iwbB1F7okt/pDsy4sWU63SX2kXTh6Ec0MzbL7HADdNKHdOECACV4eZr
	 bCOu+cFeNy+oj1PPGLWjPDzeR+9zqL1a6MzyQfv9b+MPSCpxrQPBngfRHTpvtQVXXAhhz
	 2Ne9iNVbU4qBadQy9mm/OMsOnnF6ZzY/ZuNVoXsP45JZve74WYDMGSO9BZQYiV5SaNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M33d4Bim;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F1F606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M33d4Bim
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adbe81e8dso10947731eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798887688; x=1799492488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+q/he4Oz/Y7IDCN8rs/7/KmyKb2wTJXcOEcxXD7ngdM=;
        b=M33d4BimthzZVMKhNkzAzFA+f+bRjqoiBZauOxkhRucIlrWoiE+JQ1p8LjVlLIhqPX
         5bdjYcExlCWvya5AknoSqjTT1UljpWrsvu1x+M3UBX42c2btluDFXF5CFXXu/706M5w/
         LKIKhA94lMulTCdvBGMhFMo5E8ZR3Qr5UowGWZ8RtNCOwdY4OuIUfIWb4yZsHU9CQ9io
         oUPIWJDJ0PhYeSzggKovKpPHBIBYwKy/xntHrK7TGFMkeVNMx2K12sG72eyacFCuxpBx
         3biZSD+NAq8y375qG4ir2X+6PoJJzsPCsKtL6FgVJ2/nrvFhgHsT3cz2kcW/WyiwPd30
         RH2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887688; x=1799492488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+q/he4Oz/Y7IDCN8rs/7/KmyKb2wTJXcOEcxXD7ngdM=;
        b=m+1g9r2I+RauJOKD2ZJ8vP+MOJ322Y8/2x+eSCVQ/EHsUhAjbTUZgzUlvhaRHmq5YI
         4K81tKpRzKThP/V7P8AXRMh9axCK5y89GX/AKy1DrilnqRUTat56mVDizzcbZwJLiwp6
         jNP0C8BBE0MQgmQGybf9DsDw3b/Ax2/nIfJlPFVsBSeMOMqiJkJk11q8/KmMowyyMYK6
         BY8Ire3rENmq+UOrfZH2qK6uvilO8hjkzHggnX0VFULyRpd226Ybn3SJntlpX0bLcRfJ
         KApyHl7BCAHSltqowVte86bdc/NgB+CNZvqgRbthsHUk9fd4fjc/C2bp8LXPJNlKSIzt
         jbiw==
X-Forwarded-Encrypted: i=1; AL+hErFH101atzRMsgViJhgzcvOdQH0ytqY1DYxjXdJQ82ZHYKFoXEnuOR2ASVlh05g8ITP9ZyIP4wNqmAbTanQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgW1rY9MZj5QZgcJM9IFBgx9duUOzkKOO/r7dpIClHgN9ndZhs
	tjFdjcPcfJgU470SavGvYSkPWnbGx+hXI4KsmIhGBvuenggVrZ3viqeutY8ciRnB
X-Gm-Gg: AZFdTZfdUgkzWUFP7++28xbjTQt1hKS+NxSabmu/4HGAmd94P914m1SS3RVDEg4YFXK
	8wBMwV69F+Et2iMCUbjUvMXzA4074tPfnHUb9mmMt8x/iriaJPc1HAZ3uhioZDXI07DdDKkY7gH
	9BAI8n+mf+ky0JNLlT4XkOr9NHB+PH/DpRNIkTsDHSPRugQTk7g0qP+KBEAe4p0sUdIT8gyjNNN
	sRWoUKAfdb/QkS7pUHf3L7YZW4SloUQuCYGBO7R/OqGbBLbBz1+2rJ64cV5NjO3IlIWtv+BWF90
	iHKfOTZyUBGGpd3miwKvcqoVMm/IM9FoKvdR4CjGxyWUx0or2ecG6VgwVcE2X5lE7EYtrMWOQhF
	c8Jp6nBL8QHUQM28a34R6xwtkjSBjv+IkPz84gfbedrqc6rkmPRL6R4Nrpslfk6wreOoW0z4htO
	PI4AIln589G9G46McnZ4nEd11MdYyQN3/+WafXdKnSjrSItqcBoMwYvsDuTk/GQEnrtIG2Dy3uR
	xIAagfW0YTMkbUyCcsSmSut9hKmdyrqscyubZixRiL5TfJ4SVV/tgAjf6G2kpZtMChSV2JcSmpr
	CSHoaQhLkHqQeYQUdIsSJYgYVa9I8poxR3kOWp1E+gxVQG0Ts6qemoI4+CjjHRy1M8YrIaMDwN1
	uzZPNUZLOZxfe3cvB
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr56584604eec.3.1798887688189;
        Sat, 02 Jan 2027 03:01:28 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm104554947eec.28.2027.01.02.03.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:01:27 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Artem Butusov <art.sormy@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rga: Fix swapped horizontal and vertical flip
Date: Sat,  2 Jan 2027 16:31:20 +0530
Message-ID: <20270102110112.158730729c893bbb@lapis-mainline>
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

V4L2_CID_HFLIP turns the picture upside down and V4L2_CID_VFLIP mirrors
it left to right.

Mirror mode X exchanges left and right, mode Y top and bottom. The table
of start corners in rga_lookup_draw_pos() agrees with that: for mode X it
starts at the right top, for mode Y at the left bottom. But the driver
sets mode X for the vertical flip and mode Y for the horizontal one.

Exchange the two. Users who swapped the controls to work around this have
to swap them back.

Fixes: f7e7b48e6d79 ("[media] rockchip/rga: v4l2 m2m support")
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested on a PamirAI Lapis One (RK3576) with next-20261229 and two patches
that add the RK3576 to this driver, which I have not sent yet. A random
640x360 picture in RGB24 and NV12: without this patch each flip gives the
exact result of the other one, with it both are right.

I have no board with a chip that the driver supports today. A test on an
RK3288, RK3399, RK356x or RK3588 would be welcome:

  f=width=640,height=360,pixelformat=RGB3
  v4l2-ctl -d /dev/videoN --set-fmt-video-out $f --set-fmt-video $f \
    --set-ctrl horizontal_flip=1 --stream-mmap --stream-out-mmap \
    --stream-from in.rgb --stream-to out.rgb --stream-count 1

Artem Butusov found the same on an RK3528 and has the identical change in
his tree, a few days before mine. Artem, if you want to send yours, I am
happy to drop this one:
https://github.com/sormy/tvbian/blob/HEAD/patches/linux/tvbian/rockchip/media-rga-mirror-axes.patch

Based on media-committers next.

 drivers/media/platform/rockchip/rga/rga-hw.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/rockchip/rga/rga-hw.c b/drivers/media/platform/rockchip/rga/rga-hw.c
index 2e7ec8b7c20f..e6f6bd61dc4f 100644
--- a/drivers/media/platform/rockchip/rga/rga-hw.c
+++ b/drivers/media/platform/rockchip/rga/rga-hw.c
@@ -221,10 +221,10 @@ static void rga_cmd_set_trans_info(struct rga_ctx *ctx)
 		}
 	}
 
-	if (ctx->vflip)
+	if (ctx->hflip)
 		src_info.data.mir_mode |= RGA_SRC_MIRR_MODE_X;
 
-	if (ctx->hflip)
+	if (ctx->vflip)
 		src_info.data.mir_mode |= RGA_SRC_MIRR_MODE_Y;
 
 	switch (ctx->rotate) {
@@ -353,9 +353,9 @@ static void rga_cmd_set_dst_info(struct rga_ctx *ctx,
 	dst_x = ctx->out.crop.left;
 	dst_y = ctx->out.crop.top;
 
-	if (ctx->vflip)
-		mir_mode |= RGA_SRC_MIRR_MODE_X;
 	if (ctx->hflip)
+		mir_mode |= RGA_SRC_MIRR_MODE_X;
+	if (ctx->vflip)
 		mir_mode |= RGA_SRC_MIRR_MODE_Y;
 
 	switch (ctx->rotate) {
-- 
2.98.0

