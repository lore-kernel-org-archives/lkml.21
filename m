Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742143;
	b=1Ve79yBkohVaYgRHM3KsWTUxWJ2W2ARAXJwOjzGvDazJMwMAs0oI6QrJSWM3gGkHCIWo
	 bDLGh8IGnPVC3ec3Nj1BSMjfGs4aALSir3Epw2P6UagyqkLl+CTUa3zdR2rGqbgLZNgt1
	 3fc8M8T+TAi3DP5N8QtzzQAdagGYod9NaIYMT5nC4F5RRmOEIHaORWErc4No8QW5qOVr0
	 9E1Cxk1Qs3WHZ6pMV+cX1uAEBSi+kxhMox2aYl2Q3PTYl0K01c57niKEavdWDVjhNZNum
	 fC6XBY8m28HYOUOlyX4F6vlTz7hTnNA5aPJ6tTaa0DseYFQObtdBGa5ZO5MpqML6btQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
	b=BYJjKPUQjiEU8b5uAZPal7rL/9z7HRzNL+Et1WrgpuKispOe31ss0DvggaJSjJxh4Rtv
	 DDKIaT1sa7aRHO3JghumUVeOsY2MrrunkVw7+dTWkrlFnjEFvhDjakM4ludUZHg+hdCwC
	 A2jhTIDFOh1i+DJksd8aQezXBwj/f9FNTLx6t+x/LnFghyYIUj6egvCLa1ywGQ5yti+LX
	 S129hlv1n1vuIEijkAVptmH+1qRG12NihRbe8ez3a9p/5nDGCQepXK3UcLJdLmo9s0eiw
	 N/0DBh7H4XW5As4n6OqunzZZivxqdpm7xQbEei7dF4WggIQAgXrvJg4kDejPWqR/7vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDTg9Mmw;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA87C606A680
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA87C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDTg9Mmw
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so2004150b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742142; x=1797346942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=yDTg9MmwszkzPW/R50AXQfBX+ytmXnVhJIlD3bL33148FmKRRvcWUmk59yJGeKEMkh
         ICBD1OxdFfwMTSD3wMzPHakleIxxnffi6ZRcT3+92zNo/trWDToPmsi8rNvrXOxlwZk6
         mEf5GhUlnxVeLZfZgCqsrnri63+cPyA587jAEzPIcwuOF2chvEm+eI0pbem5vFfBOCpn
         wMdGMoTylR3b2zI9IwneMcpDe0/FyrAPVP5oyTTtA9y/rBBnrgDE77gkLZzDmN6FXD/g
         AG8PjVOm0fPKmxVFR+pNahkXJNbnKi8EnDNFDa23UZJIKaLCxc8OMYTpzN1jqAxIWUwJ
         QXQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742142; x=1797346942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=Bk7CSS//fegJ+zaNOrR15oFPFM/o6zdAuDtZoKmVxRDBMUJCybCFh+ODxdIMqoCBWL
         o98kO8q8jIpVt2Y2wZkTY421ofBVNc90cGA8C//nU7HcO94GyYM5UvutNMXm8/Q+GcXV
         Al96Re9+KVHngZYPA/I7LrwW9XqqmlErKGZth6l3fHKKq/+kgIcXbXNCBrohrGGt82ms
         6WhDK3+zBMfizPJEcX59zK2UL0PH7h8KSZIDBO+iOJUB8nOgXDJHPy/DE/DzU80alo84
         GUsx+RTrJSM0LnJM3ZXTqaXoiKOQRZr0fuyuQpPKGzElwdhaAN3DPKKkkfXsPwNSl/Zw
         iDcg==
X-Forwarded-Encrypted: i=1; AL+hErFSFb3BXHXRPGo99FnUf0a3A4L6m2fJz4dew0vEdXISi+n7fD50U2tP8YqKjmliE3LNTYoG82Cf/hskYcQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9K30tUT5qLAP2GGH2eJlyOHkwqm0oe2+ku3gxKrYUIlkmrbB5L
	pF9JJ9l8P3zQnmDg3LBrm5SVsNGRftk+tCXa2icQx3ftuytmvvMP8sRz
X-Gm-Gg: AZFdTZe0GG+ArYcYe0p/aTAvKVHVh2JWFe7Wf6gyGHVk7jutJ9fciD5l4FIPRzJLv3B
	esCY0vIaWjRDYsuaeWlV54qHLT/tWlTToDwuLnLOq48AFfwc4chUzPr/RbT3exIEfYjqRuSYiEI
	7157w379+kOhv3C2jPJFhdurATgL5EPsb6/APjHVzgoCZbQQSUgoH1PF6rAWia22WV4eb6LvxKY
	QiVg87ELSq6zlxZs6ThXCsDkAxe7DLb+qWxLcdatQIcjtPqezQK77UDVXZiKMOV80j9woi+uyIO
	cYeON1xmayQQJ/ALdZdteOV/9pxVvThpl0cSmUz+LoRa18pWk2Vwoigs1flXJmq1/wN6Rxc0gwB
	sK6KPlbyFB/6S859BcjIrwNZep3r+RcUXRVSDN19sIIZSjqWqKkCc0uCAf9Qaic1ZaT1NEyPAdi
	rfAGdlPrbtP+EHoTzpCzX4vDjrbZ7U1+I7WsWJs712EoSsKEHrvFZ+RkmFVQxCkz3pTuFnxITnM
	S7lMX/nmnumTNpMC3uqiwy6WMJPeMZVlICqZvMUyO+ZHR+d7U69+ldQo4FFVyVyxtLbUdK2xNkw
	g1HE8evZSj9igF41GqlG+jhk/DbcwKQltYqPu/iJ2LYGPG80lYWMqXMjVx5A7mOWZTPO3iMeLmk
	hkigwrHHi7I6wb9+dWg==
X-Received: by 2002:a05:6a00:8d6:b0:8b6:54c2:a752 with SMTP id d2e1a72fcca58-8de2ca5161bmr10957581b3a.12.1796742142363;
        Tue, 08 Dec 2026 07:02:22 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:21 -0800 (PST)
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
Subject: [PATCH 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Tue,  8 Dec 2026 23:01:44 +0800
Message-ID: <20261208150146.591931-7-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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
