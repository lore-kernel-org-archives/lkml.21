Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343980;
	b=hv2AcwI0yRyvReZPBrk5RNk87pZxz0SSuMVRaj1qc/KJ9mOEjZ6bAJxuK1k2zY5oAE/S
	 V89MyidtNwJ5b6ObEmGJiE+yUpj3Xu56e3d3mTIlg4pkDsN3B3/Wim9h7mcuMNh+nhWuM
	 lZJXpSnQ2B/v06OvJEWvPCVb7CMsEe3CxeNvNmLS+RA6PF2I5YbzSWe6NGnRsB/FGiMxR
	 qQC+w+X2pzE/G/1k4jW3IuS41K6wIar4pvHsgUC2K797cHFkVy5ao5YLOqQy0hkSBLgm7
	 KxYuZRqQI9Mrp7RqmWt++ObPdRlhUVqoq+/xLopNfPJ333AygPIpjFPFrgI84nOllWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cmcOnpicyz8WtEIf3qOntfObipmpmlhNju8wFELpCSI=;
	b=e4bo2/4pF8u0pUoFBzZk+wHR79B8aXmD2xgkabszlXB3CTGWi/cXuLYZlvkIrI5thqLP
	 1H+jsA6OYZ62v6jJ/Vf1QnJnrWZwKFn3hP0K31UZtOi5bGAOWCi2QWJHTLgAUv8fb2IJK
	 UdqjYu9t4XdKZ9CAtSbJ4edNF8obp3xGrMHw2GVhs7sPgvqqYe2LvGpVN+4bSvvyb9v4B
	 kmM7+e/LxVP8PNkWZzjNnr3wp7Lwz5YNmc6QruzgIvOjDWANkwamK9L7gV7UyDWvzjEWm
	 rp8kCVVb/W0pGBK3MZ439FoInpMnX8YCGLABFQXrVEbtGrnf4ArA6aoIoKbHWA/ZPAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0CMfJ/K1";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C15D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C15D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CMfJ/K1
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so517469a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343980; x=1797948780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cmcOnpicyz8WtEIf3qOntfObipmpmlhNju8wFELpCSI=;
        b=0CMfJ/K11+xL1EnGkSWaL8yvcg1E88y0GNsPqV0zzKgseed/7UFdzisutIDaiLY5J1
         CzwcWSwWAi3CbCqfD1UURZrVLXbKVVnNCLELIN2p2oLMQpDWXoIuxqNrEfem2nc40f2v
         73m9CvuCf9kKVsdYDw5qE9NcL/WiVWRg0a37dR/WXl2zYRjqU3O0ElMc98z8jjYF9b8/
         MK6AnOM/TSnoAdlRw1u8mO9Lb4wliCGCLLNrelnVU2HdXC+jAJbyBfMSraNGf20h0DTp
         kvphj8VZ+vM3sgnwj7Xuqdw36M00hxqIBhqLLU42UNpJtdl3BLW+uohrI8p1oW4qf7vc
         R0Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343980; x=1797948780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cmcOnpicyz8WtEIf3qOntfObipmpmlhNju8wFELpCSI=;
        b=RMavLvOgrvWn4McUQjhSgCZx5gYSyln8KfOrxBTFhomZhuW+CfXTWdVG1tTo9BNWkC
         c1qqWljQ1agjDNOk+I+t0VfRHCOg6cpcnDPwF2/lhnXcSsCPoSkONwtbFdKUtmJsh8QZ
         y0A4YdySCx2aKiid4XMSB/+NOt7vXXCWFNeuL0hPJ8E6e8xwgXZ9YaepUQiwMBNsBUQU
         mo6r3MjQklkjcGarBLKFESCkNdG9xOXguoGEKiz/UJxi6s8Lzd+PsLOt1vUd7Y2kp5+i
         fAGLjGLHJ0n5u3fOXFl6LGJ2NAnk/Ej2JW7ZgkeqBVmJP4LGEffY6pr8Qcenbuh+2jVv
         Q2fA==
X-Forwarded-Encrypted: i=1; AL+hErFbgncekvM06niEqAwagx5OBCv8zikbr+js9rHdfzl+vjn8zgcUj4A6Xn3Oov5RX61GQTD+/3N+7quYb4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6sfQ8kWIu5LtF5wnqKg0k6jXZ/nGa6SZFwmgBh3G1fJEW/oj1
	HcYhFUNwj3eSeV5KmAPu/WddQZwXJqPKyHTUJKBVYeLt/PhIlNAm3alL
X-Gm-Gg: AZFdTZdcmXJoZlaiWHDWlfeoLPY3f/kNvLtXEoqO0aUKYl4hNNVi/jQcJeZsF3jJWfh
	ZuYq28K4OxuDQUICfi9mCBCTDOGLUKqqtf7ScgiBddVNgrMZJ/XSaPVreFzx3DZ0Lk+FzsHdvdo
	JGCgTpw/EF6DH2m/HBYlnMnxHTH8PJkDfrkAfdZ7/obBqVRPPV7/NmHt5x1CaFF5d2fsjmJNphg
	meIRn75x3wauc75sxwYtVDsf2NfzwlA5nR9M0dZloxkLhNHuQN2kJJ6HtSYIH4R0gzFhqRtnCmE
	YOkeIsRNxGf/RfanrtI96iQC7snJgWYqNn80fFFcoo3n9K5Kk/x0UnpFfrhvB8BZr/alWvutXOg
	Cf/YYNGme2uq8ya3yrxsr/Wzbwg1AVOg6sTXBkqSWHyNG2CE9qygb4RJVA1HPyIQ+TqJKaBPILg
	kAeVYxeI/owgVUGmcYpCl5gPaRaPx+ScNC78SvsFrupG6y9mKoMNiKKKO8X5ehh2wOPd6vdoVL6
	MBgMI4kIdEGWrfW1sRFlAW7lBq5YKvIAYa8p2xC0yUyiNdduw9CBe15SIHRloAysqoq4yUU5FSG
	VF2ZqGG/Me0AG0m8FoZKwQVhXPAocbpqth13EXOjBDw2fDR++4XgkhTPXRea0ED5ANz8o37Icyr
	LjQ==
X-Received: by 2002:a17:90b:398f:b0:3ab:a3ee:33ad with SMTP id 98e67ed59e1d1-3b9312e9baemr2647737a91.22.1797343979532;
        Tue, 15 Dec 2026 06:12:59 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:59 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 6/8] mfd: bq257xx: Add support for Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:07 +0800
Message-ID: <20261215141210.617139-7-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S are register-compatible with the TI BQ25703A, so
they reuse the bq25703 regmap configuration. Add them to the I2C and OF
match tables.

The charger and regulator drivers select their register layout from the
compatible string, so a mismatch between the compatible and the hardware
would program the wrong registers. Verify at probe that the ID register
holds the manufacturer ID of the selected part (0x01 for the SC8886,
0x03 for the SC8886S) and the shared device ID 0x66, failing probe
otherwise.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/mfd/bq257xx.c | 52 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/mfd/bq257xx.c b/drivers/mfd/bq257xx.c
index 8fd3c859550f..8baeaba9845e 100644
--- a/drivers/mfd/bq257xx.c
+++ b/drivers/mfd/bq257xx.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2025 Chris Morgan <macromorgan@hotmail.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/device.h>
 #include <linux/i2c.h>
 #include <linux/mfd/bq257xx.h>
@@ -87,6 +88,47 @@ static const struct mfd_cell cells[] = {
 	MFD_CELL_NAME("bq257xx-charger"),
 };
 
+/*
+ * Verify the device ID matches the type selected by the compatible string.
+ * Only the SC8886 family is checked; the TI parts are not.
+ */
+static int bq257xx_check_dev_id(struct bq257xx_device *ddata)
+{
+	struct device *dev = &ddata->client->dev;
+	unsigned int expected, manufact_id, dev_id, id;
+	int ret;
+
+	switch (ddata->type) {
+	case SC8886:
+		expected = SC8886_MANUFACT_ID;
+		break;
+	case SC8886S:
+		expected = SC8886S_MANUFACT_ID;
+		break;
+	default:
+		return 0;
+	}
+
+	ret = regmap_read(ddata->regmap, BQ25703_MANUFACT_DEV_ID, &id);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read device ID\n");
+
+	manufact_id = FIELD_GET(SC8886_MANUFACT_ID_MASK, id);
+	dev_id = FIELD_GET(SC8886_DEV_ID_MASK, id);
+
+	if (manufact_id != expected)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
+				     manufact_id, expected);
+
+	if (dev_id != SC8886_DEV_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected device ID 0x%02x (expected 0x%02x)\n",
+				     dev_id, SC8886_DEV_ID);
+
+	return 0;
+}
+
 static int bq257xx_probe(struct i2c_client *client)
 {
 	const struct regmap_config *rcfg;
@@ -102,6 +144,8 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	switch (ddata->type) {
 	case BQ25703A:
+	case SC8886:
+	case SC8886S:
 		rcfg = &bq25703_regmap_config;
 		break;
 	case BQ25792:
@@ -119,6 +163,10 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, ddata);
 
+	ret = bq257xx_check_dev_id(ddata);
+	if (ret)
+		return ret;
+
 	ret = devm_mfd_add_devices(&client->dev, PLATFORM_DEVID_AUTO,
 				   cells, ARRAY_SIZE(cells), NULL, 0, NULL);
 	if (ret)
@@ -131,11 +179,15 @@ static int bq257xx_probe(struct i2c_client *client)
 static const struct i2c_device_id bq257xx_i2c_ids[] = {
 	{ .name = "bq25703a", .driver_data = BQ25703A },
 	{ .name = "bq25792", .driver_data = BQ25792 },
+	{ .name = "sc8886", .driver_data = SC8886 },
+	{ .name = "sc8886s", .driver_data = SC8886S },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, bq257xx_i2c_ids);
 
 static const struct of_device_id bq257xx_of_match[] = {
+	{ .compatible = "southchip,sc8886", .data = (void *)SC8886 },
+	{ .compatible = "southchip,sc8886s", .data = (void *)SC8886S },
 	{ .compatible = "ti,bq25703a", .data = (void *)BQ25703A },
 	{ .compatible = "ti,bq25792", .data = (void *)BQ25792 },
 	{ }
