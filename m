Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630620;
	b=YJiR011EfR2sjnGDR5Yoty/h1KcOLBc9KvPyY76NMXLrOgyROP1Rt7nUm5PXoxGG5wiu
	 MQuwSmmJzbh0FRWsx7D7C6IEVFhSOCsu7A3nD/DHKs4KjZvjiJQcJienzTRegxy5o/rQ/
	 yNjL/HKbWa3xYIcp4zVtZbHsA7rQN48KOXLMSjfijXRmj0O69y8P3U1DPey+J3zOUKItO
	 2NBmDFAMw+h2C4FvMwUSZkBPLE/7OjR5ozag2VbgWJv6HFxPwiTg7vqH0sJLHPZ9N2VTc
	 5gyzvu3FmqgvBIz16yoDSCNqn4rFx6euAnrCRFMM5waI4s3TYtb9jQgi0Tilid4xBkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O6tWmOOrN0nYN1P2g041gm63hq/IoHzxzRlmyhmsfio=;
	b=xHmA980kqRBhqqDptlJV6cwuLtdNTFO1+g/WBfzG/XcjXpsHhFvgrs9ZjnT0nQWCvpUU
	 nAY09o/oAo1a1uOrDUSot9t9zeQWaZIoidJA9rTzcfMyRS8wkgC48j3Gf45YQnHD245l4
	 +ulONFIKK+yBlgdit1OuWK60O9NSfL72LxuMWXL05Q3g+iz9kpDDAzHLJNLyuTGkHbk/n
	 YgyvUFRhChFtfyQzvCTv2cE7l3HNakNPRO48fdieT8mcaAp6zjX+puJTkrJY5t8SoqYLn
	 EkAc9d52avVCd/SsDGe868YMKdseFRiwg3dPaxXmuH6422H6TNeIyxDyhOJ1sb+/zuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZfBl0K2;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782A0606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782A0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZfBl0K2
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3262948f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630619; x=1799235419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6tWmOOrN0nYN1P2g041gm63hq/IoHzxzRlmyhmsfio=;
        b=fZfBl0K2GC31Fm1SxLZjZEE7ihaQOn2G8yPd7W7URYG9wzfnAfaNiuOpZWxoU7k17f
         zoOpd3mrv3t1FN/udkEJ775XD7liYq9iPBDvcglV0NBcDTuWDMTGFoGdEdaU+nVvgq+y
         NmSE40xt+YEL5bgNX7t9fLlU6Xb3Rb9DL1Cfcq/jSRRyhChfgn99Fc+wOss33v7N4jRC
         WoZgdL1Jfvb0eckkf3bv22YTuyY6c15ysGbsOuqBgErW0BhpDYqgNVAxSThK+YEJcGo4
         MtDzvX/7rjZ0pBumFX/YgaEjVefxk1OzC0i8vwl5NEYeWbYrs4SUzWHgHjFTH5dJikLu
         yWbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630619; x=1799235419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O6tWmOOrN0nYN1P2g041gm63hq/IoHzxzRlmyhmsfio=;
        b=JHWZSRlP4ve8I6GTA0sMzY+c3X5n6JbZCOdYY+ZJUBn5AUZoa9c55zZVuEvZj7Wni4
         3/oPki0XYZNur1hob4Re6ZMm2QSA74bBp/Y8jmERonpwRgYJT6Pi7iLpPGfDbmF4WWoL
         uyLaeNgHNCOzj517io0L5GS0cOSXBAYH9eTaycmQWXkNki+y/+Nfm7W+CcDNbE9amyyP
         /3JSs/QeHqwCZ8N8jj3kZHuXqIXCNCfOq4Y9MKHWyOUEK+DpAxlN5CVmS2Fjp7uhQ1cn
         emhZCOtn00mDZlVSaPcpfgrI0iBm01GM05vdkemJNWVzxE3KYLzGL8+qshWLLkIK+Rsh
         /TMg==
X-Forwarded-Encrypted: i=1; AL+hErEEOA4VXQvMEieFQKhLpY7oVVs7xMCEMkQfOoRCi3GDqoEHlq5P+k00+dxKLmT31n+O94dWdlY1456kt00=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLNlt5THcpa5PzD6yEcnKSsIrfQCMjp5DkTc74cXwcMheqUPpb
	Oq6MEdT/bnsWWZEbMo3M16Rg3zTG66LdA0EattcbI/5vKE2KKeVfIAaH
X-Gm-Gg: AZFdTZfTy3UTTtHBa7iiy5UtJza+dlK1deOwRMH8IJA8XWi9RpaoifduR8uBOuWWQDP
	kSNypt8kLLo5SWIg8xwxFhg0sQQQ/abpxry0nwQwTP7tRECUU6/YRM146KtTwwxnxSPuy0Y8Gg6
	20pGFDlSCxVZ7f3oEfxNy3MIV4xlakf942/BlLF84jZQCQWRgXEMqT5iCWlcojt0fwkz2utTayc
	ZunP29SixSmfd8mGb+oiBr5wrXQpopQ3aOkn2WaH7Fl/5xIr6rh1UxRDwsZhG+hBa6z7H30GFhw
	1fJXrDlOF5SFhDV4sl42JO7ge/gai1WkcN2Hz+7KSy5sZkjbl1hzxFCLWiCdcxWkYXF86flsVRh
	Njkzc+qt9l+JSZPmdv7qt4Fac9Q4uONUSaOBYfDvv7L4DePi0ymZMFRFqvFVZzaYizmxUyo1tU/
	vRk08VvHDoLpFqUKXKsA2HRdarukWI5MAGqN1fmhjIjvhGuILh0yV4SOK6qgYDWcwZcQ6r64mXU
	C4HmsWfE438Z0S7dnazYwFopdJQGesYQIVFh+n1iTGLAHc/ao2sCYMA/Gj/xlylnAgMvy3emlH5
	X8z/QES6WRAWsu8bT++PoqxpP+27p7fDJm9VOnObT3+hXEKGA4RWQNJGsNPKdSWJvS7j5rPn79b
	oL8hQPs905OXqhUKGuTCufsoshPvDrA6ge2oxo8C2fV8D2d3/VR8=
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr28198256f8f.51.1798630618775;
        Wed, 30 Dec 2026 03:36:58 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm43038996f8f.43.2026.12.30.03.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:36:57 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michael Riesch <michael.riesch@collabora.com>,
	"Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	imx@lists.linux.dev
Subject: [PATCH 2/3] media: synopsys: dw-mipi-csi2rx: Use the active number of data lanes
Date: Wed, 30 Dec 2026 12:36:53 +0100
Message-ID: <20261230113654.1816893-3-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113654.1816893-1-b2rancourt@gmail.com>
References: <20261230113654.1816893-1-b2rancourt@gmail.com>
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

The driver configures the receiver and the PHY for all the data lanes
described in the device tree. A source may use fewer of them: the
TC358743 HDMI bridge picks the number of lanes from the video timings, and
reports it through the .get_mbus_config() pad operation. When the numbers
differ, no frame is received.

Get the number of lanes in use with v4l2_get_active_data_lanes(). It
returns the number of wired lanes for the sources that do not report it,
so nothing changes for them.

On i.MX93 and i.MX95, wait for the stop state of the lanes in use only, as
a source may leave the other ones unpowered.

Tested on an RK3566 with a TC358743 wired with two lanes. At 1280x720p60,
the bridge uses a single lane: no frame was received, and capture now
works. 1920x1080p50, which uses both lanes, works as well. The i.MX part
is only compile-tested.

Fixes: 355a11004066 ("media: synopsys: add driver for the designware mipi csi-2 receiver")
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/platform/synopsys/dw-mipi-csi2rx.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
index 745a180a1..6f877e1a6 100644
--- a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
+++ b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
@@ -118,6 +118,7 @@ struct dw_mipi_csi2rx_device {
 
 	enum v4l2_mbus_type bus_type;
 	u32 lanes_num;
+	u32 active_lanes;
 	u64 enabled_streams;
 
 	const struct dw_mipi_csi2rx_drvdata *drvdata;
@@ -372,12 +373,12 @@ static int dw_mipi_csi2rx_start(struct dw_mipi_csi2rx_device *csi2)
 {
 	struct media_pad *source_pad;
 	union phy_configure_opts opts;
-	u32 lanes = csi2->lanes_num;
 	u32 control = 0;
 	s64 link_freq;
+	int lanes;
 	int ret;
 
-	if (lanes < 1 || lanes > 4)
+	if (csi2->lanes_num < 1 || csi2->lanes_num > 4)
 		return -EINVAL;
 
 	source_pad = media_pad_remote_pad_unique(
@@ -385,6 +386,13 @@ static int dw_mipi_csi2rx_start(struct dw_mipi_csi2rx_device *csi2)
 	if (IS_ERR(source_pad))
 		return PTR_ERR(source_pad);
 
+	/* The source may use fewer lanes than are wired. */
+	lanes = v4l2_get_active_data_lanes(source_pad, csi2->lanes_num);
+	if (lanes < 0)
+		return lanes;
+
+	csi2->active_lanes = lanes;
+
 	/* set mult and div to 0, thus completely rely on V4L2_CID_LINK_FREQ */
 	link_freq = v4l2_get_link_freq(source_pad, 0, 0);
 	if (link_freq < 0)
@@ -919,7 +927,8 @@ static int imx93_csi2rx_wait_for_phy_stopstate(struct dw_mipi_csi2rx_device *csi
 	u32 val;
 	int ret;
 
-	stopstate_mask = DPHY_STOPSTATE_CLK_LANE | GENMASK(csi2->lanes_num - 1, 0);
+	stopstate_mask = DPHY_STOPSTATE_CLK_LANE |
+			 GENMASK(csi2->active_lanes - 1, 0);
 
 	ret = read_poll_timeout(dw_mipi_csi2rx_read, val,
 				(val & stopstate_mask) == stopstate_mask,
-- 
2.98.0

