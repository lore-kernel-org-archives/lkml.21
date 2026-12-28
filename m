Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477462;
	b=RDcX0KrkqjXfp4y+AJaS3NVd7VoqhQOtg480XzMt29htVLOokOUt376lUbvaIQwWo7FH
	 X8h3lzdDCytC8x07tQarl0oRoYwafZESRu0nYKch2qpwPn1fptDic5THhY+A+Bs4DCXGe
	 Rv2lKRyUljAvQjYJfS5Vd+xPueTvT40QN/smilrUxkueP2RepCRyhQjXmIBoi4NMq5kgp
	 TQPgcUrjtAGSbsnXfv1Fu4lKiEMU3/VEZqnDuWzgvscTxZjWsq5WlDMztVNHYCk4AkhU9
	 HS93mr04UuCJUoTpVwYvL0AG1oWtlwR/YWT8VHSEJ3b1ObCOPu6WV/26Upv64tO038w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477462;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jJ20elE01I0q4Qq1UwXI+eTpftwZJGD6mtuuYx1Z2Gw=;
	b=QNgtKwHrPvYBpOf6FdI5ubcIl70a84UXS0mz18fY9d8liCQYN0StO2LK1kTjl5mXXcjE
	 GjqkgY4BYVJMlFy1yeUor+72a0l0scjtcJSHIxg7HOpUjkkBceAyfgv3mTTXax3ZS9BRs
	 hUDYrphKQCFM01IwGdUQEWvdDKUWScLhujX5A1bxK402JRmt6zDwTMovhbVjwii4nEl+q
	 avusskLFo8ZiyvXNeug8ENznXx53WRaAokwKSC2na0fvoGbYftD0Se61kiblhl21bO9c4
	 hak2N0yCXV0uqyza9DzDq29XgH8AmtQEhGJZqlKxwBY79fWNWCt53xzhv2zgBEWE6KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJpkCnko;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826C8606A687;
	Mon, 28 Dec 2026 17:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJpkCnko
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798477462;
	b=JS3YR2P6mWWDqYcopfjMfdcmubqHbKpRxcHBn5ARc/FJ7R9d1GJSKoIEijgf6VdZB4LX
	 tqJ2u9IPTGjG6g/BsbChxnch/hjY8YgWZQ3mdWawQow7WF8PEzzxPCz8Gt+aJSpoPMo3I
	 xAa/ufXauBDl4QMSksuidRSLxUouBXDs03UCsbUmWqS9LxOo39oikpuTZajXBTRFsVkvs
	 j9i2PQvv/l7jAjHtY/pJ+4kKJ232fKY0HOu7rmAGdc8YWkG7I2lSpOh6C+zX/3rUdSo73
	 vXvVRsg+K6GArJmbswoSPSQRVIeFTGCIrK1D/NIyYR2rG/o+paRM+PHflMNPfuZFEKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798477462;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jJ20elE01I0q4Qq1UwXI+eTpftwZJGD6mtuuYx1Z2Gw=;
	b=xxTvKFTyd4nJh+6KaArKJ5wIjgTk6/5Yx/bT1jAzkP/AZ4T1d+hx/hhnl+E504LP+AG6
	 gxO1YkodhVx3PLJuWZMzRKxwewvnHv7WZ/vdOplcFRj4JVA235qoFcKZ/sjoCYAEeH0dn
	 c5H2EWZJaqURDvpj1DBfQJ91slE08+O1NzIcs+WLFIWH6568cI3WU8Wlfu9MHj2M3BFAo
	 0IxWORJ1Zblk/8Dh6CMAlH8SLME1PV2W1h3B1oWDYSO2sp8zNzJ2qjNdHhmFbt0LxP0YN
	 YvDV2rIr+ZF4pQmAeqCmzd+EPFcFVFlZMt6b67xetMPAif9K5673QLrrljAmiAvUXxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C0B931F000DB;
	Mon, 28 Dec 2026 17:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477462;
	bh=jJ20elE01I0q4Qq1UwXI+eTpftwZJGD6mtuuYx1Z2Gw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gJpkCnkoV7vqYn1VCVa+25wIBwgtd0JB/0g1HZ1+3asqMWA4oK8yZ61oW0gjjU3OG
	 DzGsAqL5iyuEHd7IWa1rlmLtkfiFmSR6YCw/b1+hdymNl8OL4Z60fr7bkUGTFBnqDE
	 uIwptUpgAcGCYrrBSNi1YdgF5hzA5YJ54IvHwdWdnmz6BUX8gO6/ozYgMvS4rH9wMX
	 5QChmQAS9BemidByEL9qoWB3Lmw3QawkGfcHmKPVkW0pB3IOYZdyH4g/PjjbuW5cZM
	 RBvRRwJ7JtwzuQ5wpgdo+bY41NEUu9UjhqZiD0US480DNPqD7aiE+0bPUNEKf5vRAW
	 0bGvmAh7AtSWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48A1E58409;
	Mon, 28 Dec 2026 17:04:21 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 12:04:22 -0500
Subject: [PATCH v2 2/2] regulator: isl6271a: add DT support, mask readback,
 keep slew rate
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
Message-Id: <20261228-b4-series-2-isl6271a-v2-2-f2a5cc874aec@gmail.com>
References: <20261228-b4-series-2-isl6271a-v2-0-f2a5cc874aec@gmail.com>
In-Reply-To: <20261228-b4-series-2-isl6271a-v2-0-f2a5cc874aec@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xingjian Du <xingjian.du97@gmail.com>
Cc: Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798477460; l=5937;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=hF6CJeDkL7EYxlyrYE7HWVELNJXBSwmuPTWcUw1aKmo=;
 b=pT2n0qIzneUWQbTWwMRr7RoVoA/RIT+PdeH6EgWDbw7sU7mI8VxFSf1IA0WV74s/VgWhVktLE
 LhtahApGk9oDg8QhD+XgehaovLA/2OpC76Dj4D3CgU5Pgb/XGcMYa36
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com
Content-Transfer-Encoding: 7bit

From: Xingjian Du <xingjian.du97@gmail.com>

The existing ISL6271A driver previously only supported legacy board-file
platform data, which has been removed for PXA27x machines such as the
Sharp Zaurus SL-Cxx00 series. Add Device Tree matching (isil,isl6271a)
with regulator subnode names (core-buck, ldo1, ldo2), and fix register
handling and probing for reliable DVFS:

- Mask the readback value in isl6271a_get_voltage_sel() with 0x0f. Per
  the ISL6271A datasheet, bits 3:0 hold the 4-bit voltage DAC code while
  bits 5:4 hold the slew-rate setting. On Zaurus hardware the chip reads
  back 0x1a (1.35 V with 1 mV/us slew rate), which exceeds n_voltages
  (16) if left unmasked.
- Preserve bits D5:D4 = 01 (0x10, 1 mV/us default slew rate) when
  writing the voltage selector byte in isl6271a_set_voltage_sel(),
  rather than clearing them to 00 (0.5 mV/us).
- Set ramp_delay = 500 (500 uV/us, a 2x safety margin over the 1 mV/us
  nominal slew rate) on Core Buck so the regulator core waits for the
  core rail to settle before cpufreq-dt raises the CPU frequency.
- Check that the chip responds over I2C with an initial
  i2c_smbus_read_byte() in probe(), and log isl_rd[i].name via
  dev_err_probe() instead of dereferencing i2c_client_get_device_id(),
  which can be NULL on Device Tree probes.

Fixes: a9b2899b9dee ("regulator: isl6271a: Convert to get_voltage_sel")
Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 MAINTAINERS                            |  1 +
 drivers/regulator/isl6271a-regulator.c | 43 +++++++++++++++++++++++++++-------
 2 files changed, 36 insertions(+), 8 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 4ba55d977..e4c4bc3b0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14105,6 +14105,7 @@ INTERSIL ISL6271A VOLTAGE REGULATOR
 M:	Xingjian Du <xingjian.du97@gmail.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
+F:	drivers/regulator/isl6271a-regulator.c
 
 INTERSIL ISL7998X VIDEO DECODER DRIVER
 M:	Michael Tretter <m.tretter@pengutronix.de>
diff --git a/drivers/regulator/isl6271a-regulator.c b/drivers/regulator/isl6271a-regulator.c
index 819324033..6741d30a0 100644
--- a/drivers/regulator/isl6271a-regulator.c
+++ b/drivers/regulator/isl6271a-regulator.c
@@ -19,6 +19,9 @@
 #define	ISL6271A_VOLTAGE_MIN	850000
 #define	ISL6271A_VOLTAGE_MAX	1600000
 #define	ISL6271A_VOLTAGE_STEP	50000
+#define	ISL6271A_VOLTAGE_MASK	0x0f
+/* D5:D4 = 01 selects the default 1 mV/us slew rate (matching Sharp 0x1a). */
+#define	ISL6271A_SLEW_1MV_US	0x10
 
 /* PMIC details */
 struct isl_pmic {
@@ -38,7 +41,11 @@ static int isl6271a_get_voltage_sel(struct regulator_dev *dev)
 		dev_err(&pmic->client->dev, "Error getting voltage\n");
 
 	mutex_unlock(&pmic->mtx);
-	return idx;
+	if (idx < 0)
+		return idx;
+
+	/* Voltage DAC code is in bits 3:0; bits 5:4 hold the slew rate. */
+	return idx & ISL6271A_VOLTAGE_MASK;
 }
 
 static int isl6271a_set_voltage_sel(struct regulator_dev *dev,
@@ -49,7 +56,9 @@ static int isl6271a_set_voltage_sel(struct regulator_dev *dev,
 
 	mutex_lock(&pmic->mtx);
 
-	err = i2c_smbus_write_byte(pmic->client, selector);
+	err = i2c_smbus_write_byte(pmic->client,
+				   (selector & ISL6271A_VOLTAGE_MASK) |
+				   ISL6271A_SLEW_1MV_US);
 	if (err < 0)
 		dev_err(&pmic->client->dev, "Error setting voltage\n");
 
@@ -71,6 +80,8 @@ static const struct regulator_ops isl_fixed_ops = {
 static const struct regulator_desc isl_rd[] = {
 	{
 		.name		= "Core Buck",
+		.of_match	= "core-buck",
+		.regulators_node = "regulators",
 		.id		= 0,
 		.n_voltages	= 16,
 		.ops		= &isl_core_ops,
@@ -78,8 +89,11 @@ static const struct regulator_desc isl_rd[] = {
 		.owner		= THIS_MODULE,
 		.min_uV		= ISL6271A_VOLTAGE_MIN,
 		.uV_step	= ISL6271A_VOLTAGE_STEP,
+		.ramp_delay	= 500,
 	}, {
 		.name		= "LDO1",
+		.of_match	= "ldo1",
+		.regulators_node = "regulators",
 		.id		= 1,
 		.n_voltages	= 1,
 		.ops		= &isl_fixed_ops,
@@ -88,6 +102,8 @@ static const struct regulator_desc isl_rd[] = {
 		.min_uV		= 1100000,
 	}, {
 		.name		= "LDO2",
+		.of_match	= "ldo2",
+		.regulators_node = "regulators",
 		.id		= 2,
 		.n_voltages	= 1,
 		.ops		= &isl_fixed_ops,
@@ -99,16 +115,20 @@ static const struct regulator_desc isl_rd[] = {
 
 static int isl6271a_probe(struct i2c_client *i2c)
 {
-	const struct i2c_device_id *id = i2c_client_get_device_id(i2c);
 	struct regulator_dev *rdev;
 	struct regulator_config config = { };
 	struct regulator_init_data *init_data	= dev_get_platdata(&i2c->dev);
 	struct isl_pmic *pmic;
-	int i;
+	int i, ret;
 
 	if (!i2c_check_functionality(i2c->adapter, I2C_FUNC_SMBUS_BYTE_DATA))
 		return -EIO;
 
+	ret = i2c_smbus_read_byte(i2c);
+	if (ret < 0)
+		return dev_err_probe(&i2c->dev, ret,
+				     "failed to read initial voltage\n");
+
 	pmic = devm_kzalloc_obj(&i2c->dev, struct isl_pmic);
 	if (!pmic)
 		return -ENOMEM;
@@ -126,10 +146,10 @@ static int isl6271a_probe(struct i2c_client *i2c)
 		config.driver_data = pmic;
 
 		rdev = devm_regulator_register(&i2c->dev, &isl_rd[i], &config);
-		if (IS_ERR(rdev)) {
-			dev_err(&i2c->dev, "failed to register %s\n", id->name);
-			return PTR_ERR(rdev);
-		}
+		if (IS_ERR(rdev))
+			return dev_err_probe(&i2c->dev, PTR_ERR(rdev),
+					     "failed to register %s\n",
+					     isl_rd[i].name);
 	}
 
 	i2c_set_clientdata(i2c, pmic);
@@ -144,9 +164,16 @@ static const struct i2c_device_id isl6271a_id[] = {
 
 MODULE_DEVICE_TABLE(i2c, isl6271a_id);
 
+static const struct of_device_id isl6271a_of_match[] = {
+	{ .compatible = "isil,isl6271a" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, isl6271a_of_match);
+
 static struct i2c_driver isl6271a_i2c_driver = {
 	.driver = {
 		.name = "isl6271a",
+		.of_match_table = isl6271a_of_match,
 		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
 	},
 	.probe = isl6271a_probe,

-- 
2.98.0


