Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914849;
	b=g/OtuwYqhLF3fV4C+KT9xS1ubqRqAmzOBcYdFLnrEzJvhQ3KFrDenz6WKxn9Oz2HdIs/
	 PkKA5tcJcJEr1Nb3BPuDNFsQiYRk9WYDKhDkeVya66OOT68WEw4WK+YwWN8s+nmp9WCau
	 8aPA0JHdHBNxto0ieWESokbB8+kEFrPL1H1v/23yyj5oqAc8ExvFxT1g1Ux/CNzNXLrkv
	 coA403Hx91QED0VsWITdukUBtvr4xNVVKxOW2mA9gQjeFTM1gkcRSLbQaEzrvQrzK1n2Q
	 N9Xabthc8Slgl5372NBCIEndkGJmUhOX+467HTI7K9x9fLVmXEN7KnJ1UciCbfNSYUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
	b=MMwGj23e38FrkZkUbNEEa/3/37S44LdVVU+FTcU8HoQyaHftuDs1IAl2LFaoTDZJ++ro
	 /k1zh/laMsjRtkIESOrkE+NTh2DoZVQv09J2wbOM599U+iidZKKwtyQFPwOGBqt4C1Lhg
	 DREjSiiiBuW1/yU4YnPL8bSWhnwG+vspNq2hYgQXHCQdeMz7vfIEZw73t3qXvNoITwZfa
	 CNKz8GybVdEUCWgEKQMap3AyJNtOiRWTAt9TyMhQjEKDBehOrRumKWXGUodvghT7r54r4
	 JZ+2f54jZzU5zlK5qRRcfn+Vm7wEL2nq8xMIkMGsAXCfULVoZpYTB/bCjjOBDD2/owQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XO/On/hT";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E46F606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E46F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XO/On/hT
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so457658b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914848; x=1797519648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=XO/On/hTqV4+8MgJMDn/OotgYyB2BBLi1hBW6GL86KWbNGJn0boZkMUMbq7e/WPFOR
         IUVJ3u0u27Try15oo+o80ALICA+btDEO+PV8mVXaolDfN/866bnDQIyuIz8j1dV1UF5I
         uQuLFQi4LroegvB9AGJUnozHN4jYyM5C3oiN+DFmBw5ZRg2idtzrKnhH/Z8aWuomp6VS
         lfXj5Ze5ZW/vI2QRlZxTH73Cs+EoFLoIfyHd/RKAnGTn7EzCJqNVslYJ5GFEUPDhCh7t
         UJ11d0sZ6tls0hL+NQhysxyPgPEHQ/kPhtUgKfu9VhIhJSBv827fEs8Q00v6AjpLfJDc
         eWrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914848; x=1797519648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=PCJoNPjuwXwsaLPuUAdO/8tpmSykZC13tEwWWchRo5fWQT1SW2ndHlOZmMuiriKElZ
         f0Bf2pgsXJroT0tZWK2vCTOV7rSQlWvqA4yWopjAGs3N8UEixB50TDtv53NpANHmCgxc
         GcrSqlNLRJJaCIJi8XcKZfwdK+WVIMjVMZy78/Ws5PNh2zVnHT7quSlb7YNmJ9L2Fm1K
         aw2DJweT3ch77qtCjqbPeb0+6LHOjeuTlUsEPH9r6MQzFZLf+S0hh5kDHwbfrbA7wOUo
         nhujDGLUxQpZmnP0BL8IMFdCuhFDec0A81uK82Ca4KX70IiKEe69B0Y2WQm7UyWntyIm
         7Lqg==
X-Forwarded-Encrypted: i=1; AL+hErELMje5lm/D2GDordyWdwjrcSWhvAzSuYUl8/Znewvy/fT2cFUPL62Lc8CgOAQj6T1IkZrUNSD1EAal/nk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw7WS16pmAzzG3IbjbaHEbfyODWzQlXRl3zXM0gtNfJ+r5//l/
	OFxNzDssjoxAbL0Z8ZgFwJ/AclxwNPEf/XMBZtGZPNw0gGjlmvIiBd9Y
X-Gm-Gg: AZFdTZcgj3Ne1ZMPNP576+a+B5KeLwqQMXLLwClD79k9DU6uQUBRgMF4zcrMJfBcnpJ
	VZrytec0fbL//NKzGuqo+gsAVxuKCWcY9H2bN5dBTbAaOL+Tq3aAprJpB+UznfCKUaGUNdP4sU1
	vwEqQiBhl5AwNwZFKS9H6yYS85Xj+w34CUxXydpcAo35RL5yw8c3D2+qOsQ1E7x7c6nHn/oDjQ2
	eFrTWcAbCV+ne3HKke53EUE+fGXzGH8agfF1/afbEwO1fMK0g/YBWLuflY3f1ztpLeedfnxOMiw
	wswUyFgS6xi+q0swz+YYpQJF/X3sEkcjuQ7GsU0ZTt7NTCs7FtPGa4nbyi7RvGJBenT/LwAqfr0
	4F5lgaWxVSVIhrA9xVrTE24sTmat3qjqVEHDZ+wmlEGFSSQ98ZlX3arMGPgxyxFfpKyyzSBD3ZW
	Lw8toXLRyPr+lXa4YwZNeu40urBQvfrhDztVh1t+PHvMnGLGXY9YppM0x4yBXVtiJF09OSjUAPR
	PVBZqGHb5+gYtPVYm017KZ5ULi3h/+fdyq3Ovw3sZbNmoiJOHXjHVY8uYA8+yTkC7MaD40X11lF
	rw1V63Sw5dc9nQYX23uGbxD5PREIe3ZkBrzPQmu5mqmVR21RNN2Ll6rd5Eiar5I3bIWG/As9bSx
	kiXAZAooMFI3HToXWxuQ=
X-Received: by 2002:a17:90b:3886:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b86f85826bmr6476873a91.65.1796914848482;
        Thu, 10 Dec 2026 07:00:48 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:47 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Thu, 10 Dec 2026 23:00:01 +0800
Message-ID: <20261210150003.853955-7-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map, so it reuses the
bq25703 regmap configuration. Register it in the I2C and OF match
tables.

The SC8886S is register-compatible with the BQ25703A, but some registers
differ, so the two parts must not be used interchangeably and need to be
told apart. Read the ID registers and verify they hold the Southchip
values, failing probe otherwise.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/mfd/bq257xx.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/mfd/bq257xx.c b/drivers/mfd/bq257xx.c
index 80811890ad83..d5d80bdbcd2e 100644
--- a/drivers/mfd/bq257xx.c
+++ b/drivers/mfd/bq257xx.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2025 Chris Morgan <macromorgan@hotmail.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/device.h>
 #include <linux/i2c.h>
 #include <linux/mfd/bq257xx.h>
@@ -87,6 +88,40 @@ static const struct mfd_cell cells[] = {
 	MFD_CELL_NAME("bq257xx-charger"),
 };
 
+/*
+ * Verify the device ID matches the type selected by the compatible string.
+ * Only the SC8886S is checked; the TI parts are not.
+ */
+static int bq257xx_check_dev_id(struct bq257xx_device *ddata)
+{
+	struct device *dev = &ddata->client->dev;
+	u32 manufact_id, dev_id;
+	unsigned int id;
+	int ret;
+
+	if (ddata->type != SC8886S)
+		return 0;
+
+	ret = regmap_read(ddata->regmap, BQ25703_MANUFACT_DEV_ID, &id);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read device ID\n");
+
+	manufact_id = FIELD_GET(SC8886S_MANUFACT_ID_MASK, id);
+	dev_id = FIELD_GET(SC8886S_DEV_ID_MASK, id);
+
+	if (manufact_id != SC8886S_MANUFACT_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
+				     manufact_id, SC8886S_MANUFACT_ID);
+
+	if (dev_id != SC8886S_DEV_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected device ID 0x%02x (expected 0x%02x)\n",
+				     dev_id, SC8886S_DEV_ID);
+
+	return 0;
+}
+
 static int bq257xx_probe(struct i2c_client *client)
 {
 	const struct regmap_config *rcfg;
@@ -102,6 +137,7 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	switch (ddata->type) {
 	case BQ25703A:
+	case SC8886S:
 		rcfg = &bq25703_regmap_config;
 		break;
 	case BQ25792:
@@ -119,6 +155,10 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, ddata);
 
+	ret = bq257xx_check_dev_id(ddata);
+	if (ret)
+		return ret;
+
 	ret = devm_mfd_add_devices(&client->dev, PLATFORM_DEVID_AUTO,
 				   cells, ARRAY_SIZE(cells), NULL, 0, NULL);
 	if (ret)
@@ -131,11 +171,13 @@ static int bq257xx_probe(struct i2c_client *client)
 static const struct i2c_device_id bq257xx_i2c_ids[] = {
 	{ .name = "bq25703a", .driver_data = BQ25703A },
 	{ .name = "bq25792", .driver_data = BQ25792 },
+	{ .name = "sc8886s", .driver_data = SC8886S },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, bq257xx_i2c_ids);
 
 static const struct of_device_id bq257xx_of_match[] = {
+	{ .compatible = "southchip,sc8886s", .data = (void *)SC8886S },
 	{ .compatible = "ti,bq25703a", .data = (void *)BQ25703A },
 	{ .compatible = "ti,bq25792", .data = (void *)BQ25792 },
 	{ }
