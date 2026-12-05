Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481996;
	b=FuDb2QRPGIPl6/yTv0mWlbTfEkJ1mf/ta11SJbGx+c2OeO91q+Lh1OkF1suYoqwokX7F
	 bkGRllYfs214VY4KDtMijc/gQ8JWV71OSI5P5p5pIw/OszpszxRUcVyvqeyyBjjhS35/O
	 LQpvd/W6XZpu++iCUb9kvDIS9znyIuGE/XV5Hk5E3jFoXUFipv3zXWwI446eVbeecGXJ0
	 RmIsCabxRx6noyaRKNB1evdeImWLMZZ1SELyjgxUQYMy9wKa9wihpo13r278kJQOhHqJE
	 HMvfemYPn5xiAILcmPF32eGAZDPak13EKIzi0nvc6LKO/1l6lyGUcJJwMo2+CFBIFMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481996;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=69ZvU6SwbhfrfrxdL21nWydArzFpKmYrCf+015MAVe8=;
	b=Yb8LjJnjtF1omYT6ftK1nQ8YuHIIHPz7CaH5SQIWRwaJArupjL7TVbl0JfYr7fak+xTB
	 LZqFGGe2MZHaTmTtQ8ACIBF2b+lv+9Po5U4u/40F9KCJlqzPsW3YYGP8czkDy/eKtFYP0
	 dLzO4yK2tTTIfTuADUsJCXZj03VoTHxTgqqrM+ZAImKQthrxqJd79wRmMCdcQIMA1Vrck
	 Hxohwsn7anBjK0Vl7IWbvL5ipRKD7cmYBWrxHXyu06wlIO9HrxrhHrci+HrFNn3qZ7zLS
	 49YwMd7KHtqzGorGiDHWuA1TLZWYTpT1QlYNCwGJfnwhraqc1uxqm94NgRYHwXPVgFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=yj6UyQq+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hIyQiT1R;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351CC60A3822
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 351CC60A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=yj6UyQq+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hIyQiT1R
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6C1711400176
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 09:46:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Sat, 05 Dec 2026 09:46:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796481994;
	 x=1796568394; bh=69ZvU6SwbhfrfrxdL21nWydArzFpKmYrCf+015MAVe8=; b=
	yj6UyQq+B9ioUF9x3Dh5amXl5iputsGUe9+3KUTbON/IWS4x2N3HE0aOHzCw7AOH
	zzt8xCSi1Uooi+vAObyCefGTf9xcR97ew35Bqv9AMX7rhKqY5GdLn+VmLAUvJOxu
	6nSvmA8oPaZLmSNje0jObhOl8z79Uzr22aL5jAWJ9uhQgfDOkk+wthD6IR144B/i
	pxdEPRJq24dOJ5LplR/nskfG+F53uBLgMW3E82flrmQTr1/6UZocooJXB9TCGxX4
	yq6hZBtQeymiXAVTz7/8g4klh0U5baOplu6qbaUipftqQTJnV7i70Nr5dCXXd9Ye
	WiqqlqMB2W+D808M9b1mTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796481994; x=
	1796568394; bh=69ZvU6SwbhfrfrxdL21nWydArzFpKmYrCf+015MAVe8=; b=h
	IyQiT1RAi3SqMMRKJiWIVeWzNxADyM9etkvvtj6sr8fJBYpjKLbs3tUuFGohg7hI
	AFkiZAGv9QVSeboqODMDL7XjW/OOB0I8u1GB3gkap43zZukA5BXuEQs3rNcZgvs3
	An7pnAU2omtVD3BhpQafiGdkhr7cKZ7jK8XBIcm5n/vXtleAHduToorqC+eibMSP
	NY3YjUX8d5V5n1ZJ2AOi7DwcezK+EHdYp4QS299GEZbDO184Hi3SfBDwGa0ZB87i
	tzn6P9/hHpGGR0Hs7OMcvcARYA7Jx4yWdYEW44fCBICNL2U/xS879VPXjoaGDSEb
	4qy/SSpzkc5XevzoqogQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796481994; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:k3WR30RGfRJ70yAeJPd9Y1/UUHlfm6CznuXshEwPoVv904t
	DXNgmn2h1VudZaS4H8IzPrCfWqH9nmBkS4aJj7Gi2SQCAt/LpFrVq/Ca15jDG1fR
	KMS4lX74UWomm2yA/KEmGV1kXmluayivIMQZApTt5OBqnEAKMgOVNRRbwyPwQft0
	zECxCNFyZlfDeEzhMKvI9nLJIH7tCoQw7wr2eD4wlgNC6/S0RhRtc1IDCpua+bfh
	2pqad+DLnMK8BS5CaWhzmQNZa6GocWvk+CvhwEkfGc3nt8jtCXd8+sd67L2ABtY5
	i6DOzJKy1y7Bvtzk6VAORT//63r+R/QgdqRFUDw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kvds9MP1XgTSCtz9BsMjSd9ebTmjEq98gyxIClMYdT8=:4Wqz2LEOU7gd07Kb/plYkrI7Ogta6e83oH8ybBiEOFo=;
X-ME-Sender: <xms:yiMUa60z9SMUsLU05yf93vleSANjTHxuIQY8X9jR3rrSUcacd0Qb_A>
    <xme:yiMUa4CNgNSLF8uqqI0umUCJj_gytj3U-PleMrqM7XEEizE16431z5OJwiG-bTCIW
    dHBHVQxnujc6btmZmB5X-XmPaHlS5oFHwthoOmBs_B2F-OZUYXW6NrF>
X-ME-Received: <xmr:yiMUax625XkjucMyslXDJO6gPesLn99lM8FkDtVkLcWrHmEDEPFQjABkkPipBgk_xWsr0cSZNCz1qKhDKjJocV9ui1KhZuk>
X-ME-Proxy-Cause: dmFkZTGizQf7CzWeEZfcTU8CXbWELRhIpz7afMO5MYinnT8yjtARNTcFGVOfo0kDnbrlKI
    Ism2eidmIXd64/LF7VOUUD6lSb3ySXJlVydlZUJAOYmYavikMqYW6MQfrW2w1/zvDSzd10
    44r/VZtVQkGBrUcxYjn7xQpDzbWLtLTTS3qfylL64e4jUeN4LTc38jhY3HO6CXcmL1YolE
    kbNi/0i5TGKzx89H6q/z3OLk6LV4dYkosxgO4Z1GcgjlzTLRKv4vkzLrkQ2KH/t2Codvzq
    8WYEgRXKBCrSsadOSU28rNtwrtHWxo0lq5SYxGPii8hali7bnEMAwMbjb3sGpws8ByIZDD
    MMJuNEoPzqw+2k8qGAn28Q/+TBCwQvS71VfZIzsFaJibR5EArQTQjn6HfufU514doIIwHW
    Ipo+hdNR+lzqlOWAiO1hFJ+2zbxBHliqMFEUGDQz2adbn2Z7zKQtaIzCMLa5yS9hdHIfDO
    A+Oj/F05Ou9Px/IkeqsjdmSYRHEFt/ivK19/G8TpjkplhZ800SvwriSMOc+4RAIEfpTkf2
    bh/L/3RCFAXMnXXD94nS5wViqjEdctxXApSZSo1E2Aoz46kqIUFkiRvYgYdb8ZA6LUtKCS
    enyqwVHExAtjODov7BM9faXJvMXSiqn4tkw9piYuNdkHIf54+lKB8djO2bEg
X-ME-Proxy: <xmx:yiMUaxKD4y4wFwbkgh-GpdpBqiLHAaQgjpmnGblW12JRa2hLSs5cDQ>
    <xmx:yiMUa6vWfLpQgZxmxMCJtabcfRQnSsb63Y01QxIMmsIfCM6pcs-wOA>
    <xmx:yiMUawJ3WE6i7F1oTcBBwapIk01-ZgWKcwaoDwbcX52wr00oz1pHtQ>
    <xmx:yiMUaz9MI5DujCY1g3LjQuX66FOpteGF65tT0LWQWI6bpalEftoIoA>
    <xmx:yiMUax7D5onUVAZdYkjv-t5ycNYYUFNTWKLSPG1hQnA24k2wh4ukKyqq>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 09:46:33 -0500 (EST)
From: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Date: Sat, 05 Dec 2026 15:46:10 +0100
Subject: [PATCH v3 3/3] media: uapi: videodev2: Add 28-bit Bayer formats
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-v4l2-add-raw-pix-v3-3-675e105dda32@ragnatech.se>
References: <20261205-v4l2-add-raw-pix-v3-0-675e105dda32@ragnatech.se>
In-Reply-To: <20261205-v4l2-add-raw-pix-v3-0-675e105dda32@ragnatech.se>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8137;
 i=niklas.soderlund+renesas@ragnatech.se; h=from:subject:message-id;
 bh=4Wqz2LEOU7gd07Kb/plYkrI7Ogta6e83oH8ybBiEOFo=;
 b=owEBbQKS/ZANAwAKAQm0/3kE+U0kAcsmYgBrFCPAjD0uxzHX1zRjTbD02bwbu7mR7I28yLNMI
 wJQ+g8NY+WJAjMEAAEKAB0WIQRwy9J0OLNPX3a0+3gJtP95BPlNJAUCaxQjwAAKCRAJtP95BPlN
 JAE5D/90Cp6rhJmpC6n1njBOSJalCQWFIn/ChKAm/U70mr1oyOTIfkBW/HNjCvJCmYf0ZuLDQt7
 xDgieo5vfH+MBki1TsNnQtb4sqsofpkR8I7pynXD0nQJUXmTVPYN2YqynEwYFLFi5IGZLAz0WsG
 RDa/BSfgFj+EwpaJEFuFWdUUupoPpp0QC50/6O7GVjF5E1fOa/fi9qhUzPAWo+ntPDysCzsGaVx
 BIOHD0CyyUW3wh0OpGtDNYktTvCqKUDrMUWHsk3ZmrGrd6gsQzclbjAtY40u2+3hYJGxzP4zIze
 /OIZgw3GclXOZwhhomWNEbkV4Nuge9w8b85sGJR7oNcNQcezZkNEbJ+G5ySX6IdCHLvAz+JLWIt
 LkOUOR9TRV3DirxGspIhFYoufDY1gsGsAUFY0CfQ0kyloq3CP7deopcpVw3s+PTAZT+I3CSfbyf
 yePegqpT9fMRBFIbL4ty5Cg3Xb0STqX3MNX21No31uaIkLygXBBXjhM9T/h53yMdDWFfMowrKcf
 nYHLYdd7qnioiQtQYaVLaZuTWwOtl3RvBpvQkyyyg5jSH0S2u5IRb5DzjfVU9aQWGNvx9cABymM
 bqjf/YLnXwKSZhw9CdhIobyyWDMcWntF8AD4di2rJ35CVjOEu/94tjDY02JLC/yg0mmRjdcVzZl
 cmTE001JxLeQjxw==
X-Developer-Key: i=niklas.soderlund+renesas@ragnatech.se; a=openpgp;
 fpr=9976695FE98693307BF360A2F1591ABD9588DA5F

Add 28-bit Bayer formats and documentation.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
* Changes since v2
- Extend documentation with unused bits.
- Add all permutations to v4l2_format_info()

* Changes since v1
- Use same table format example as for other Bayer formats.
- Add format to v4l2_format_info()
---
 .../userspace-api/media/v4l/pixfmt-bayer.rst       |   1 +
 .../userspace-api/media/v4l/pixfmt-srggb28.rst     | 103 +++++++++++++++++++++
 drivers/media/v4l2-core/v4l2-common.c              |   4 +
 drivers/media/v4l2-core/v4l2-ioctl.c               |   4 +
 include/uapi/linux/videodev2.h                     |   4 +
 5 files changed, 116 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst b/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst
index 9d76def66648..ca915889199e 100644
--- a/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst
+++ b/Documentation/userspace-api/media/v4l/pixfmt-bayer.rst
@@ -35,3 +35,4 @@ orders. See also `the Wikipedia article on Bayer filter
     pixfmt-srggb16
     pixfmt-srggb20
     pixfmt-srggb24
+    pixfmt-srggb28
diff --git a/Documentation/userspace-api/media/v4l/pixfmt-srggb28.rst b/Documentation/userspace-api/media/v4l/pixfmt-srggb28.rst
new file mode 100644
index 000000000000..3b3482eae189
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/pixfmt-srggb28.rst
@@ -0,0 +1,103 @@
+.. SPDX-License-Identifier: GFDL-1.1-no-invariants-or-later
+.. c:namespace:: V4L
+
+.. _V4L2-PIX-FMT-SRGGB28:
+.. _v4l2-pix-fmt-sbggr28:
+.. _v4l2-pix-fmt-sgbrg28:
+.. _v4l2-pix-fmt-sgrbg28:
+
+***************************************************************************************************************************
+V4L2_PIX_FMT_SBGGR28 ('BG28'), V4L2_PIX_FMT_SGBRG28 ('GB28'), V4L2_PIX_FMT_SGRBG28 ('GR28'), V4L2_PIX_FMT_SRGGB28 ('RG28'),
+***************************************************************************************************************************
+
+
+====================
+28-bit Bayer formats
+====================
+
+
+Description
+===========
+
+These four pixel formats are raw sRGB / Bayer formats with 28 bits per sample.
+Each sample is stored in a 32-bit word, with 4 unused high bits filled with
+zeros. Each n-pixel row contains n/2 green samples and n/2 blue or red samples,
+with alternating red and blue rows. Bytes are stored in memory in little endian
+order. They are conventionally described as GRGR... BGBG..., RGRG... GBGB...,
+etc. Below is an example of a small V4L2_PIX_FMT_SBGGR28 image:
+
+**Byte Order.**
+Each cell is one byte, the 4 most significant bits in the high bytes are 0.
+
+.. flat-table::
+    :header-rows:  0
+    :stub-columns: 0
+
+    * - start + 0:
+      - B\ :sub:`00`
+      - B\ :sub:`00`
+      - B\ :sub:`00`
+      - B\ :sub:`00`
+      - G\ :sub:`01`
+      - G\ :sub:`01`
+      - G\ :sub:`01`
+      - G\ :sub:`01`
+      - B\ :sub:`02`
+      - B\ :sub:`02`
+      - B\ :sub:`02`
+      - B\ :sub:`02`
+      - G\ :sub:`03`
+      - G\ :sub:`03`
+      - G\ :sub:`03`
+      - G\ :sub:`03`
+    * - start + 16:
+      - G\ :sub:`10`
+      - G\ :sub:`10`
+      - G\ :sub:`10`
+      - G\ :sub:`10`
+      - R\ :sub:`11`
+      - R\ :sub:`11`
+      - R\ :sub:`11`
+      - R\ :sub:`11`
+      - G\ :sub:`12`
+      - G\ :sub:`12`
+      - G\ :sub:`12`
+      - G\ :sub:`12`
+      - R\ :sub:`13`
+      - R\ :sub:`13`
+      - R\ :sub:`13`
+      - R\ :sub:`13`
+    * - start + 32:
+      - B\ :sub:`20`
+      - B\ :sub:`20`
+      - B\ :sub:`20`
+      - B\ :sub:`20`
+      - G\ :sub:`21`
+      - G\ :sub:`21`
+      - G\ :sub:`21`
+      - G\ :sub:`21`
+      - B\ :sub:`22`
+      - B\ :sub:`22`
+      - B\ :sub:`22`
+      - B\ :sub:`22`
+      - G\ :sub:`23`
+      - G\ :sub:`23`
+      - G\ :sub:`23`
+      - G\ :sub:`23`
+    * - start + 48:
+      - G\ :sub:`30`
+      - G\ :sub:`30`
+      - G\ :sub:`30`
+      - G\ :sub:`30`
+      - R\ :sub:`31`
+      - R\ :sub:`31`
+      - R\ :sub:`31`
+      - R\ :sub:`31`
+      - G\ :sub:`32`
+      - G\ :sub:`32`
+      - G\ :sub:`32`
+      - G\ :sub:`32`
+      - R\ :sub:`33`
+      - R\ :sub:`33`
+      - R\ :sub:`33`
+      - R\ :sub:`33`
diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-core/v4l2-common.c
index 558adcf6675d..be7cdcb08b1d 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -410,6 +410,10 @@ const struct v4l2_format_info *v4l2_format_info(u32 format)
 		{ .format = V4L2_PIX_FMT_SGBRG24,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 		{ .format = V4L2_PIX_FMT_SGRBG24,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 		{ .format = V4L2_PIX_FMT_SRGGB24,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SBGGR28,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SGBRG28,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SGRBG28,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
+		{ .format = V4L2_PIX_FMT_SRGGB28,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 4, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
 
 		/* Renesas Camera Data Receiver Unit formats, bayer order agnostic */
 		{ .format = V4L2_PIX_FMT_RAW_CRU10,	.pixel_enc = V4L2_PIXEL_ENC_BAYER, .mem_planes = 1, .comp_planes = 1, .bpp = { 8, 0, 0, 0 }, .bpp_div = { 6, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index daaa209fee34..549b669f1528 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1442,6 +1442,10 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 	case V4L2_PIX_FMT_SGBRG24:	descr = "24-bit Bayer GBGB/RGRG"; break;
 	case V4L2_PIX_FMT_SGRBG24:	descr = "24-bit Bayer GRGR/BGBG"; break;
 	case V4L2_PIX_FMT_SRGGB24:	descr = "24-bit Bayer RGRG/GBGB"; break;
+	case V4L2_PIX_FMT_SBGGR28:	descr = "28-bit Bayer BGBG/GRGR"; break;
+	case V4L2_PIX_FMT_SGBRG28:	descr = "28-bit Bayer GBGB/RGRG"; break;
+	case V4L2_PIX_FMT_SGRBG28:	descr = "28-bit Bayer GRGR/BGBG"; break;
+	case V4L2_PIX_FMT_SRGGB28:	descr = "28-bit Bayer RGRG/GBGB"; break;
 	case V4L2_PIX_FMT_RAW_CRU20:	descr = "14-bit Raw CRU Packed"; break;
 	case V4L2_PIX_FMT_SN9C20X_I420:	descr = "GSPCA SN9C20X I420"; break;
 	case V4L2_PIX_FMT_SPCA501:	descr = "GSPCA SPCA501"; break;
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 027c7c7a352c..0611ba1e5fd9 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -752,6 +752,10 @@ struct v4l2_pix_format {
 #define V4L2_PIX_FMT_SGBRG24 v4l2_fourcc('G', 'B', '2', '4') /* 24  GBGB.. RGRG.. */
 #define V4L2_PIX_FMT_SGRBG24 v4l2_fourcc('G', 'R', '2', '4') /* 24  GRGR.. BGBG.. */
 #define V4L2_PIX_FMT_SRGGB24 v4l2_fourcc('R', 'G', '2', '4') /* 24  RGRG.. GBGB.. */
+#define V4L2_PIX_FMT_SBGGR28 v4l2_fourcc('B', 'G', '2', '8') /* 28  BGBG.. GRGR.. */
+#define V4L2_PIX_FMT_SGBRG28 v4l2_fourcc('G', 'B', '2', '8') /* 28  GBGB.. RGRG.. */
+#define V4L2_PIX_FMT_SGRBG28 v4l2_fourcc('G', 'R', '2', '8') /* 28  GRGR.. BGBG.. */
+#define V4L2_PIX_FMT_SRGGB28 v4l2_fourcc('R', 'G', '2', '8') /* 28  RGRG.. GBGB.. */
 
 /* HSV formats */
 #define V4L2_PIX_FMT_HSV24 v4l2_fourcc('H', 'S', 'V', '3')

-- 
2.56.1

