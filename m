Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939343;
	b=wBhbrmBr9pxxp9gw8+rO7m2J9sH2gHBieV1Vqyc7zkkP63DsNzWK/1TgTABknJQSqqV9
	 WC5jbvGnfWpirILZk24Xqvm92LdvvYtb0OMAe5hXGvdgCB8yNgIFYtwa+LB6Z3rxL0byv
	 vd/RAdhDy+veIKZIf7qggmxr22YcV+QuxLjZSu6fqH/x2PqxO5RHgTZjIKrWZ5jRKUfaI
	 1TOnc35qlJZfdW/OFDVHs6UKElX7ZrRUbk5lYCmt6Y2GUQ9xgpITKJJsv0c/k2k2fczwb
	 WCUQgYgh3MGt3KDlkOXjEWJimNmB7Kw2j9hxFJpQgxlxkp9ifKI6wxnnKDlz9z/ER+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939343;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=5ULh2BOzilLnMjpEbCoPkfcJbejNAQ/0QTdQnTgO2yM=;
	b=x07QGfXHofcPSoZWV6TDixoKKjLFjta1o1FxXAAAf5XZrtQgcdKeh4mv4xgC1Wmb7+Jy
	 WjjG8YUN4lemPTAOoTxEZzYYA4jHLA/QgLy6hKkNElQrqo4V2PGtpSHXTf8vFT0o9isWO
	 wphldKAB6Rgbpo9Cm82Y+46dLW1szGkboenn7odxCtcp3QTV6cjO0wQaEXK5NG1RtZ/CP
	 uJs9minPzjbHGQNM5Q9pVHBhiw1gIx9w5ruSToaKTJ8mZHEsLI8if+jkTFW3anBdKlME3
	 Hexlx2qAC+aobxmkt3bLEeP0ZQm/aKyozOLePq8cuhZ391cuTtq1OMNsTkxYBlGOVhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SCl2hH+r;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C81606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SCl2hH+r
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 919FC4E41964;
	Thu, 10 Dec 2026 21:49:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 65CC460861;
	Thu, 10 Dec 2026 21:49:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8004B11ED1349;
	Thu, 10 Dec 2026 22:48:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796939335; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=5ULh2BOzilLnMjpEbCoPkfcJbejNAQ/0QTdQnTgO2yM=;
	b=SCl2hH+rADg9LOSEG2SenFL72p32IvuvOAeFu4YcCEyjA70H5gqjCLObFijIAPeE3PZ6Bb
	OFpDcTC7yuJiYNcQ2BAogJy3GZuaYc02GEVQK9b7ULWLzUnUBpz9h0qJtBd3c1kKceZv0f
	nGzIMlAN/5nLOPx1Va73UkoEt1XZ0+6kOZ3bkQm7mdWo4/oG3gsddeIHfS7neHkC/ppT9Y
	sB3HDIGds51pib/bQLB9BxgXWHYyz2DlcHeT0uXpFeSCwwKCFKFDtqgC/W5rbM/xsqbuXS
	h1Cv6SmReHRpOE14KeMqv/VfHPsAaOAY347M3XzrraiSF1axEfE9VrKL3XPWxQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 10 Dec 2026 22:48:31 +0100
Subject: [PATCH v3 1/4] drm/bridge: ite-it66121: check for read errors
 reading IDs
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-drm-ite-it66121-log-probe-errors-v3-1-aa52866e5416@bootlin.com>
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
In-Reply-To: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
To: Phong LE <ple@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Julien Chauveau <chauveau.julien@gmail.com>
Cc: Paul Cercueil <paul.cercueil@bootlin.com>, Nishanth Menon <nm@ti.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

it66121_probe() calls regmap_read() four times to read the vendor and
device ID registers, without error checking. This leads to silently
continuing using invalid ID values when any of the reads fail (which has
happened and is being fixed [0]).

Adding error checking on all 4 regmap_read()s would be annoying, so switch
to regmap_bulk_read().

[0] https://lore.kernel.org/lkml/20261105-drm-ite-it66121-fix-reset-v2-1-02039d66af29@bootlin.com/

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

---

Changes in v3:
- Use u8, not __u8

Changes in v2:
- Use just a u8 array (Javier)
- Split v1 patch 1 in two parts (Javier)
---
 drivers/gpu/drm/bridge/ite-it66121.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/bridge/ite-it66121.c b/drivers/gpu/drm/bridge/ite-it66121.c
index 14e95d1a1406..4eddb1dc27bc 100644
--- a/drivers/gpu/drm/bridge/ite-it66121.c
+++ b/drivers/gpu/drm/bridge/ite-it66121.c
@@ -1570,7 +1570,8 @@ static const struct it66121_chip_info it66xx_chip_info[] = {
 
 static int it66121_probe(struct i2c_client *client)
 {
-	u32 revision_id, vendor_ids[2] = { 0 }, device_ids[2] = { 0 };
+	u8 chip_id_regs[4];
+	u32 revision_id;
 	struct device_node *ep;
 	int ret, i;
 	struct it66121_ctx *ctx;
@@ -1634,19 +1635,19 @@ static int it66121_probe(struct i2c_client *client)
 	if (IS_ERR(ctx->regmap))
 		return PTR_ERR(ctx->regmap);
 
-	regmap_read(ctx->regmap, IT66121_VENDOR_ID0_REG, &vendor_ids[0]);
-	regmap_read(ctx->regmap, IT66121_VENDOR_ID1_REG, &vendor_ids[1]);
-	regmap_read(ctx->regmap, IT66121_DEVICE_ID0_REG, &device_ids[0]);
-	regmap_read(ctx->regmap, IT66121_DEVICE_ID1_REG, &device_ids[1]);
+	ret = regmap_bulk_read(ctx->regmap, IT66121_VENDOR_ID0_REG,
+			       &chip_id_regs, sizeof(chip_id_regs));
+	if (ret)
+		return dev_err_probe(dev, ret, "Error reading device IDs\n");
 
 	/* Revision is shared with DEVICE_ID1 */
-	revision_id = FIELD_GET(IT66121_REVISION_MASK, device_ids[1]);
-	device_ids[1] &= IT66121_DEVICE_ID1_MASK;
+	revision_id = FIELD_GET(IT66121_REVISION_MASK, chip_id_regs[3]);
+	chip_id_regs[3] &= IT66121_DEVICE_ID1_MASK;
 
 	for (i = 0; i < ARRAY_SIZE(it66xx_chip_info); i++) {
 		chip_info = &it66xx_chip_info[i];
-		if ((vendor_ids[1] << 8 | vendor_ids[0]) == chip_info->vid &&
-		    (device_ids[1] << 8 | device_ids[0]) == chip_info->pid) {
+		if ((chip_id_regs[1] << 8 | chip_id_regs[0]) == chip_info->vid &&
+		    (chip_id_regs[3] << 8 | chip_id_regs[2]) == chip_info->pid) {
 			ctx->id = chip_info->id;
 			break;
 		}

-- 
2.56.1

