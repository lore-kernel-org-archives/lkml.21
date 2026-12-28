Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454397;
	b=a7jL/MBeUsTMGIdSPvSYcw3FAB+JbphTw+ABMKLwAf0OXUlTUq0ZQZF9t1uTWTSsi+U8
	 VewBH2yKlfoS4hdareJPDty321F1Mo1yxOQ3duDoNnN+AW+RVNNU2OW9Rv876aMmkqxup
	 P04fNNK8vLcPAUBqPl6uGCvF3K7Hd5gifp5PGr7aJeBmnqxA4yh7F80oAhPsiTxj/Fmu1
	 ufdGI7s2+Pd5SwIpnyoUeSyjUWNiCBhy/KkiD3QHDxsynbhxXtSsNfPKp9N992qBYmWdz
	 1WQrkUPC0kDUGG+dblqXeAs1QneFS0zInUb8/zQqa5ngToLpeT9wqR5Xhs6ivq+5jfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
	b=Bc1InIO6A0pf5tJD6WDomS4I8eSOyJoHITiQJWaGngv3hHnMtegaTEXuAxzNDSqv0x/L
	 wX/01WqlphtNKgO5a3bMpUBLz+ANmroDcrV/j1Wdh1m9qLeOcQK+c1xh+1XSAD7LYktIm
	 OlJHUOjmNlYCZK1l2TbGqqmgKDfT86D6hD9ogV6cW/iVsiQtluvBKZvIqQBezELPf2kys
	 D9VhvdEdNZ/NsSTvVBZ8D725UXMTz/yUE9KBwNkbKkoLLJvwJxcP1rVPZFvqNDWPqaSOm
	 DNn+3vzd16Czf8aZjCDLa4i5gPPRDf7yQXQTuEo7XUeKELD1yyRGaEeCw6iRgeHPB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNDpm4Rq;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1B9606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F1B9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNDpm4Rq
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so2193084f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454395; x=1799059195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
        b=HNDpm4Rqj8QtkFsC/UjRzjGy499i3eipGPUlNKBsKJrJw3CbLMDO4KlJOQex0KsQzK
         ZuPLIEiUfkM5cjAGSix6BslBeyWh6HXHABao4cWoOs68p7va2QmyVIOYiEiRK10tU4lG
         LTMeMkJxrkRKL3rvuewlMc/bFmyO8Hr0M6rbj7cV2oHQM8yKp+g7nJMGseQ8JqWvec+x
         RadAURFDE/DZzVw2zBe+IMJz1dhtIKAPAvzkKwii5b4GDS3snRzdNr5XAN/NrX8mrQ7+
         Wim3CrxWBjVN1Gyr2tbp6818DaerJXvvHOVw9g4/tOvWpqyKQDeJAVZeANon+mdXAloq
         YoXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454395; x=1799059195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
        b=AG+enFfIIC25vnN53eg78+Zjh1Uzf2z5cVKOWYuSKTIvbMgVnxxVbhc7xmdha8h4Lx
         Krm5wT5x0NLy7S0oiaIOVcwRQPyplWhZLSL2qridBvFqUolbKg3BfyXMU+NwDsDoVXRY
         TAnSBwJbZXSAiw1SPix72tmhIpsqIF1icqMm3k8mfdpxEVntnbuXfW7OPdJfDRLg8alY
         aW2XFXSrinhZiJ4tVQP0btmSbRZxxx+uyKPAZROMecgJA5NEfBsgV3tDgw36UQI3unxH
         CtGQ5Cugb/T4FpZZAol2kyrpy3t6OH0QOjDGZ+5K3bO8rnzZkew1Co7peXOeZR3VzIzS
         +5Jw==
X-Forwarded-Encrypted: i=1; AL+hErH9ar/ZO1gd+bKkYjSbMts52KvJjIX9inb9IZT9Bgo1hnD8khqKdScVrNIdOubJbebYppEKMVHUk+vfbhg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT42cEzswWUSNhdXb88g+zIr0hGYx79YENurXf0RX0hBuIvTGy
	AN2aoYhBdGohvwD/EGAA+2CHY6QFNY7Os6gII+ZrhGdnmuLAfiQ6WueS
X-Gm-Gg: AZFdTZe32+ZmGIk8pV4a7xwZQJwNZjs+/KESwsVFmov4EGpXM1syUM5N4eIqWPoaKkw
	nDjDjf9MHBI2yW2sueaa4r2BBIqGH4Q80R1fTq2HBi5gi4ZS8YdLQIaMMCEdEAtNIQDepPq8p/I
	qBsPKgMrDewwCIESbt0fdXJHDJiV/+khnk2cee/hSswX+FpRBc7QmqXAbRTcZVgy7EHx/OZp6IU
	bpQSYF8OFBguACtCyBlHwH4QwUWtTrmGJdlHHgvEQA76Xq0dldLH4qPnA3Q31Gj9KdofVRIUGhI
	CKaOn8AX2fZtI6fMfxhEziS569tSJP3vo7RWVM7TGKa1LmrEvvmXmoHRJArmG0cIeN9WT1sWt1m
	lhCoGE3n2tbuKmm2V2nB83HZpJtApQpUcz92SLwUT/MgOAAugfGCQNz+FtcZnZQ/3XiolYbeGpi
	R/r58SnS0lk1lqtNVdLCyOW2v1aiBfBylB9Ix6A1rOFJU0wftbazo4IwiKy7y/ZeznJC0VhfAc9
	tu6SyoA6geDbyU2XzaFWzhs0SSLb53UWkyU/4DCUB5/KCWZUvbn6xSxXjnzN0WabpdPa0SwfZtS
	IsrlasyU16+/93/W8OtAQ19Zci8sz2ifGh/JblzHzz9M9ZcFlRJgkvCJSzVUMqgsFsI3AOYQT7/
	pOJ1vZV8PmLX+xtnC9OrvG3iRpRmTVeXdMnLUIhzn+6hQ5az1or1Ujazrl61MchD27vOf6MRfAR
	f26p4=
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr269655335e9.3.1798454395510;
        Mon, 28 Dec 2026 02:39:55 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm27675149f8f.3.2026.12.28.02.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:39:55 -0800 (PST)
From: Igor Klochko <igor.klochko@gmail.com>
To: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	noodles@earth.li,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Igor Klochko <igor.klochko@gmail.com>
Subject: [PATCH] ARM: dts: sun5i: chip: Add the Bluetooth reset GPIO
Date: Mon, 28 Dec 2026 11:39:52 +0100
Message-ID: <20261228103952.951895-1-igor.klochko@gmail.com>
X-Mailer: git-send-email 2.98.0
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

On the C.H.I.P., Bluetooth is missing after a warm reboot and only comes
back after a power cycle. hci_h5 registers, but the RTL8723BS never answers
and no hci device shows up. Nothing is logged.

The driver has no way to reset the chip. It opens the port at 115200 baud,
but the previous boot has switched the controller to another rate, which it
most likely keeps over the reboot.

According to the C.H.I.P. v1.0 schematic, the Bluetooth reset pin is wired
to PB4 (net BT-RST-N). Describe it as enable-gpios, which hci_h5 already
pulses before it talks to the controller.

Tested on a PocketCHIP (C.H.I.P. with a carrier board) running v7.4.
Without this change the controller did not answer after either of 2 warm
reboots. With it, it answered after all 16.

The cause was found, and this change and its description were written, with
the help of an AI coding assistant, using
the schematic, the driver source and boot logs from the device.

Fixes: efb09e4ea81a ("ARM: dts: sun5i: chip: Enable bluetooth")
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---
In 1 of the 16 warm reboots with this change, the controller answered, but
the firmware upload then failed:

  Bluetooth: hci0: Invalid header checksum
  Bluetooth: hci0: command 0xfc20 tx timeout
  Bluetooth: hci0: RTL: download fw command failed (-110)

That looks like a separate problem and is not addressed here.

 arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts b/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
index 8c784a2c0..a03dea273 100644
--- a/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
+++ b/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
@@ -258,6 +258,7 @@ &uart3 {
 
 	bluetooth {
 		compatible = "realtek,rtl8723bs-bt";
+		enable-gpios = <&pio 1 4 GPIO_ACTIVE_HIGH>; /* PB4 */
 		device-wake-gpios = <&axp_gpio 3 GPIO_ACTIVE_HIGH>;
 		host-wake-gpios = <&pio 1 3 GPIO_ACTIVE_HIGH>; /* PB3 */
 	};

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

