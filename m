Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404530;
	b=xwx5aoOpbYZ9S/7hlPsKkj1sqfCfuemQ9+uKPAcq5jGviu6C0zDKMwpMOptbhpNPY0nw
	 KT18NHMfYcF+URJ84Dro0SSCuFFYMwWK0r8vBgdYEpAAWMuJ/SAyp2Bakd407tWHPDrtc
	 CYDjALeDmj6N2m6ke2gOnYVsXouCQ+yISM8QmKmYeGols8vJ4minKt7VmVVVCD7AimJdi
	 ceP0x+Nhbngvs8PClVVvjK74RWw4P8fEXndM7DXFD7bh2/fKYv72QbL9LOlTMlIldt+RN
	 fLb1yC6ucbmCHY+66UHAGC/Kl4tplmsfhWjM/QySTs2q++PkMFyihnu/jbXER2MNCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404530;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=AlW78yUuWIMxndIvpi3S5+dCW7dOTIzIivss4voxAvg=;
	b=VEgOjZ/EDUyyyG0h9WkGH8Ooi9JEzb7sLnMdd2YYVXC3OmvOCRrTWkOk8lMjNSNvDWx+
	 tJY2XjeokRKDVoEbruO9JZMKWI9+WybMaZ3LqL5RTzwVuBMDJOKviaN7wjosl6Vi3xh3H
	 VlGqe/yFkh2o3CD/Q6UxqN/aNLjbLJTGo+KcV2uZ/TP3obYMCMTV1Qj9B6Ho8gc+WaktJ
	 vDhfMS+6AG21Ylrt6N0yiAGwOJ0kFZ/N30tcCsLpkm8vr3LngaWTx3FL0jdcJUiV5mKGB
	 3usE7IkUADqBqCQg4FJ45gRcRi+D8vWbWsuUkyG7AKbUI5VzMrSg7HrjNBW8y9LHrQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=p6BFKlub;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C960606A332;
	Fri,  4 Dec 2026 17:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C960606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=p6BFKlub
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 74DC84E41899;
	Fri,  4 Dec 2026 17:15:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4991A603C4;
	Fri,  4 Dec 2026 17:15:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DB8D511EA0778;
	Fri, 04 Dec 2026 18:15:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796404521; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AlW78yUuWIMxndIvpi3S5+dCW7dOTIzIivss4voxAvg=;
	b=p6BFKlub56KlIP+evG7aQuyxJCEzgvqvfCIRL3OLPwOzIw0/x4IAZPC4rAGDsHbdJgPi1b
	xSiwN28Z9qojdymPIpU7JtWl4w8WQXa/F97PegMHVs78/L1JtisiiaCqCWGm1EPqRL+ioE
	up7CKx7CikqZgI1ZH5O6S+YArbsKQYtBEFDQEOY/aBs3/4aPtZC1CaJncBVjoe0XQIzsmi
	KACBtLePmpVOrDz5KRFOJhXri8B1LOFTY/DhCe00OdYT4+TfT8CZRxghqNZ8wo4Oml5qu6
	gOfQyECdcX0SBqLflwPMaiIlDVGkhj6eDBUi86ewDkiQ4qfjQfIiQdRdGiJRIg==
From: Kory Maincent <kory.maincent@bootlin.com>
Date: Fri, 04 Dec 2026 18:14:56 +0100
Subject: [PATCH v3 3/3] drm/panel: ilitek-ili9881c: Add Saef SFTO340XC LCD
 panel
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
Message-Id: <20261204-feature_sfto340xc-v3-3-2417aeda6126@bootlin.com>
References: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
In-Reply-To: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kory Maincent <kory.maincent@bootlin.com>, luca.ceresoli@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Add support for Saef Technology Limited SFTO340XC LCD panel.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 232 ++++++++++++++++++++++++++
 1 file changed, 232 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index a858830c9f520..b090cb2a49725 100644
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@ -45,6 +45,7 @@ struct ili9881c_desc {
 	const unsigned long mode_flags;
 	u8 default_address_mode;
 	unsigned int lanes;
+	const unsigned int msleep_delay;
 };
 
 struct ili9881c {
@@ -460,6 +461,207 @@ static const struct ili9881c_instr k101_im2byl02_init[] = {
 	ILI9881C_COMMAND_INSTR(0xd3, 0x3f), /* VN0 */
 };
 
+static const struct ili9881c_instr sfto340xc_init[] = {
+	ILI9881C_SWITCH_PAGE_INSTR(3),
+	ILI9881C_COMMAND_INSTR(0x01, 0x00),
+	ILI9881C_COMMAND_INSTR(0x02, 0x01),
+	ILI9881C_COMMAND_INSTR(0x03, 0x73),
+	ILI9881C_COMMAND_INSTR(0x04, 0x03),
+	ILI9881C_COMMAND_INSTR(0x05, 0x00),
+	ILI9881C_COMMAND_INSTR(0x06, 0x0A),
+	ILI9881C_COMMAND_INSTR(0x07, 0x05),
+	ILI9881C_COMMAND_INSTR(0x08, 0x00),
+	ILI9881C_COMMAND_INSTR(0x09, 0x40),
+	ILI9881C_COMMAND_INSTR(0x0a, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0B, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0C, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0D, 0x40),
+	ILI9881C_COMMAND_INSTR(0x0E, 0x00),
+	ILI9881C_COMMAND_INSTR(0x0f, 0x3c),
+	ILI9881C_COMMAND_INSTR(0x10, 0x3c),
+	ILI9881C_COMMAND_INSTR(0x11, 0x00),
+	ILI9881C_COMMAND_INSTR(0x12, 0x00),
+	ILI9881C_COMMAND_INSTR(0x13, 0x00),
+	ILI9881C_COMMAND_INSTR(0x14, 0x00),
+	ILI9881C_COMMAND_INSTR(0x15, 0x00),
+	ILI9881C_COMMAND_INSTR(0x16, 0x00),
+	ILI9881C_COMMAND_INSTR(0x17, 0x00),
+	ILI9881C_COMMAND_INSTR(0x18, 0x00),
+	ILI9881C_COMMAND_INSTR(0x19, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1A, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1B, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1C, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1D, 0x00),
+	ILI9881C_COMMAND_INSTR(0x1E, 0xC0),
+	ILI9881C_COMMAND_INSTR(0x1F, 0x80),
+	ILI9881C_COMMAND_INSTR(0x20, 0x06),
+	ILI9881C_COMMAND_INSTR(0x21, 0x01),
+	ILI9881C_COMMAND_INSTR(0x22, 0x00),
+	ILI9881C_COMMAND_INSTR(0x23, 0x00),
+	ILI9881C_COMMAND_INSTR(0x24, 0x00),
+	ILI9881C_COMMAND_INSTR(0x25, 0x00),
+	ILI9881C_COMMAND_INSTR(0x26, 0x00),
+	ILI9881C_COMMAND_INSTR(0x27, 0x00),
+	ILI9881C_COMMAND_INSTR(0x28, 0xB3),
+	ILI9881C_COMMAND_INSTR(0x29, 0x03),
+	ILI9881C_COMMAND_INSTR(0x2A, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2B, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2C, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2D, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2E, 0x00),
+	ILI9881C_COMMAND_INSTR(0x2F, 0x00),
+	ILI9881C_COMMAND_INSTR(0x30, 0x00),
+	ILI9881C_COMMAND_INSTR(0x31, 0x00),
+	ILI9881C_COMMAND_INSTR(0x32, 0x00),
+	ILI9881C_COMMAND_INSTR(0x33, 0x00),
+	ILI9881C_COMMAND_INSTR(0x34, 0x23),
+	ILI9881C_COMMAND_INSTR(0x35, 0x00),
+	ILI9881C_COMMAND_INSTR(0x36, 0x00),
+	ILI9881C_COMMAND_INSTR(0x37, 0x08),
+	ILI9881C_COMMAND_INSTR(0x38, 0x3C),
+	ILI9881C_COMMAND_INSTR(0x39, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3A, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3B, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3C, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3D, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3E, 0x00),
+	ILI9881C_COMMAND_INSTR(0x3F, 0x00),
+	ILI9881C_COMMAND_INSTR(0x40, 0x00),
+	ILI9881C_COMMAND_INSTR(0x41, 0x00),
+	ILI9881C_COMMAND_INSTR(0x42, 0x00),
+	ILI9881C_COMMAND_INSTR(0x43, 0x00),
+	ILI9881C_COMMAND_INSTR(0x44, 0x00),
+	ILI9881C_COMMAND_INSTR(0x50, 0x01),
+	ILI9881C_COMMAND_INSTR(0x51, 0x23),
+	ILI9881C_COMMAND_INSTR(0x52, 0x44),
+	ILI9881C_COMMAND_INSTR(0x53, 0x67),
+	ILI9881C_COMMAND_INSTR(0x54, 0x89),
+	ILI9881C_COMMAND_INSTR(0x55, 0xAB),
+	ILI9881C_COMMAND_INSTR(0x56, 0x01),
+	ILI9881C_COMMAND_INSTR(0x57, 0x23),
+	ILI9881C_COMMAND_INSTR(0x58, 0x45),
+	ILI9881C_COMMAND_INSTR(0x59, 0x67),
+	ILI9881C_COMMAND_INSTR(0x5A, 0x89),
+	ILI9881C_COMMAND_INSTR(0x5B, 0xAB),
+	ILI9881C_COMMAND_INSTR(0x5C, 0xCD),
+	ILI9881C_COMMAND_INSTR(0x5D, 0xEF),
+	ILI9881C_COMMAND_INSTR(0x5E, 0x01),
+	ILI9881C_COMMAND_INSTR(0x5F, 0x00),
+	ILI9881C_COMMAND_INSTR(0x60, 0x00),
+	ILI9881C_COMMAND_INSTR(0x61, 0x01),
+	ILI9881C_COMMAND_INSTR(0x62, 0x01),
+	ILI9881C_COMMAND_INSTR(0x63, 0x08),
+	ILI9881C_COMMAND_INSTR(0x64, 0x0E),
+	ILI9881C_COMMAND_INSTR(0x65, 0x0E),
+	ILI9881C_COMMAND_INSTR(0x66, 0x0F),
+	ILI9881C_COMMAND_INSTR(0x67, 0x0F),
+	ILI9881C_COMMAND_INSTR(0x68, 0x0C),
+	ILI9881C_COMMAND_INSTR(0x69, 0x0C),
+	ILI9881C_COMMAND_INSTR(0x6A, 0x0D),
+	ILI9881C_COMMAND_INSTR(0x6B, 0x0D),
+	ILI9881C_COMMAND_INSTR(0x6C, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6D, 0x02),
+	ILI9881C_COMMAND_INSTR(0x6E, 0x14),
+	ILI9881C_COMMAND_INSTR(0x6F, 0x14),
+	ILI9881C_COMMAND_INSTR(0x70, 0x15),
+	ILI9881C_COMMAND_INSTR(0x71, 0x15),
+	ILI9881C_COMMAND_INSTR(0x72, 0x06),
+	ILI9881C_COMMAND_INSTR(0x73, 0x07),
+	ILI9881C_COMMAND_INSTR(0x74, 0x02),
+	ILI9881C_COMMAND_INSTR(0x75, 0x00),
+	ILI9881C_COMMAND_INSTR(0x76, 0x00),
+	ILI9881C_COMMAND_INSTR(0x77, 0x01),
+	ILI9881C_COMMAND_INSTR(0x78, 0x01),
+	ILI9881C_COMMAND_INSTR(0x79, 0x08),
+	ILI9881C_COMMAND_INSTR(0x7A, 0x0D),
+	ILI9881C_COMMAND_INSTR(0x7B, 0x0D),
+	ILI9881C_COMMAND_INSTR(0x7C, 0x0C),
+	ILI9881C_COMMAND_INSTR(0x7D, 0x0C),
+	ILI9881C_COMMAND_INSTR(0x7E, 0x0F),
+	ILI9881C_COMMAND_INSTR(0x7F, 0x0F),
+	ILI9881C_COMMAND_INSTR(0x80, 0x0E),
+	ILI9881C_COMMAND_INSTR(0x81, 0x0E),
+	ILI9881C_COMMAND_INSTR(0x82, 0x02),
+	ILI9881C_COMMAND_INSTR(0x83, 0x02),
+	ILI9881C_COMMAND_INSTR(0x84, 0x14),
+	ILI9881C_COMMAND_INSTR(0x85, 0x14),
+	ILI9881C_COMMAND_INSTR(0x86, 0x15),
+	ILI9881C_COMMAND_INSTR(0x87, 0x15),
+	ILI9881C_COMMAND_INSTR(0x88, 0x07),
+	ILI9881C_COMMAND_INSTR(0x89, 0x06),
+	ILI9881C_COMMAND_INSTR(0x8A, 0x02),
+	ILI9881C_SWITCH_PAGE_INSTR(4),
+	ILI9881C_COMMAND_INSTR(0x6C, 0x15),
+	ILI9881C_COMMAND_INSTR(0x6E, 0x1a),
+	ILI9881C_COMMAND_INSTR(0x6F, 0x35),
+	ILI9881C_COMMAND_INSTR(0x8D, 0x1f),
+	ILI9881C_COMMAND_INSTR(0x87, 0xBA),
+	ILI9881C_COMMAND_INSTR(0x26, 0x76),
+	ILI9881C_COMMAND_INSTR(0xB2, 0xD1),
+	ILI9881C_COMMAND_INSTR(0x3B, 0x98),
+	ILI9881C_COMMAND_INSTR(0x3A, 0x24),
+	ILI9881C_COMMAND_INSTR(0x35, 0x1F),
+	ILI9881C_COMMAND_INSTR(0xB5, 0x27),
+	ILI9881C_COMMAND_INSTR(0x31, 0x75),
+	ILI9881C_COMMAND_INSTR(0x30, 0x03),
+	ILI9881C_COMMAND_INSTR(0x33, 0x14),
+	ILI9881C_COMMAND_INSTR(0x38, 0x01),
+	ILI9881C_COMMAND_INSTR(0x39, 0x00),
+	ILI9881C_SWITCH_PAGE_INSTR(1),
+	ILI9881C_COMMAND_INSTR(0x22, 0x0a),
+	ILI9881C_COMMAND_INSTR(0x2E, 0x50),
+	ILI9881C_COMMAND_INSTR(0x2F, 0x00),
+	ILI9881C_COMMAND_INSTR(0x31, 0x00),
+	ILI9881C_COMMAND_INSTR(0x53, 0x4a),
+	ILI9881C_COMMAND_INSTR(0x55, 0x65),
+	ILI9881C_COMMAND_INSTR(0x50, 0xbf),
+	ILI9881C_COMMAND_INSTR(0x51, 0xbf),
+	ILI9881C_COMMAND_INSTR(0x60, 0x14),
+	ILI9881C_COMMAND_INSTR(0x61, 0x00),
+	ILI9881C_COMMAND_INSTR(0x62, 0x20),
+	ILI9881C_COMMAND_INSTR(0x63, 0x10),
+	ILI9881C_COMMAND_INSTR(0xA0, 0x04),
+	ILI9881C_COMMAND_INSTR(0xA1, 0x39),
+	ILI9881C_COMMAND_INSTR(0xA2, 0x48),
+	ILI9881C_COMMAND_INSTR(0xA3, 0x13),
+	ILI9881C_COMMAND_INSTR(0xA4, 0x17),
+	ILI9881C_COMMAND_INSTR(0xA5, 0x29),
+	ILI9881C_COMMAND_INSTR(0xA6, 0x1c),
+	ILI9881C_COMMAND_INSTR(0xA7, 0x1d),
+	ILI9881C_COMMAND_INSTR(0xA8, 0xbb),
+	ILI9881C_COMMAND_INSTR(0xA9, 0x16),
+	ILI9881C_COMMAND_INSTR(0xAA, 0x24),
+	ILI9881C_COMMAND_INSTR(0xAB, 0x9e),
+	ILI9881C_COMMAND_INSTR(0xAC, 0x16),
+	ILI9881C_COMMAND_INSTR(0xAD, 0x14),
+	ILI9881C_COMMAND_INSTR(0xAE, 0x48),
+	ILI9881C_COMMAND_INSTR(0xAF, 0x1c),
+	ILI9881C_COMMAND_INSTR(0xB0, 0x22),
+	ILI9881C_COMMAND_INSTR(0xB1, 0x51),
+	ILI9881C_COMMAND_INSTR(0xB2, 0x60),
+	ILI9881C_COMMAND_INSTR(0xB3, 0x32),
+	ILI9881C_COMMAND_INSTR(0xC0, 0x04),
+	ILI9881C_COMMAND_INSTR(0xC1, 0x39),
+	ILI9881C_COMMAND_INSTR(0xC2, 0x48),
+	ILI9881C_COMMAND_INSTR(0xC3, 0x13),
+	ILI9881C_COMMAND_INSTR(0xC4, 0x17),
+	ILI9881C_COMMAND_INSTR(0xC5, 0x29),
+	ILI9881C_COMMAND_INSTR(0xC6, 0x1c),
+	ILI9881C_COMMAND_INSTR(0xC7, 0x1d),
+	ILI9881C_COMMAND_INSTR(0xC8, 0xbb),
+	ILI9881C_COMMAND_INSTR(0xC9, 0x16),
+	ILI9881C_COMMAND_INSTR(0xCA, 0x24),
+	ILI9881C_COMMAND_INSTR(0xCB, 0x9e),
+	ILI9881C_COMMAND_INSTR(0xCC, 0x16),
+	ILI9881C_COMMAND_INSTR(0xCD, 0x14),
+	ILI9881C_COMMAND_INSTR(0xCE, 0x48),
+	ILI9881C_COMMAND_INSTR(0xCF, 0x1c),
+	ILI9881C_COMMAND_INSTR(0xD0, 0x22),
+	ILI9881C_COMMAND_INSTR(0xD1, 0x51),
+	ILI9881C_COMMAND_INSTR(0xD2, 0x60),
+	ILI9881C_COMMAND_INSTR(0xD3, 0x32),
+};
+
 static const struct ili9881c_instr kd050hdfia020_init[] = {
 	ILI9881C_SWITCH_PAGE_INSTR(3),
 	ILI9881C_COMMAND_INSTR(0x01, 0x00),
@@ -2677,6 +2879,9 @@ static int ili9881c_prepare(struct drm_panel *panel)
 	if (mctx.accum_err)
 		goto disable_power;
 
+	if (ctx->desc->msleep_delay)
+		msleep(ctx->desc->msleep_delay);
+
 	return 0;
 
 disable_power:
@@ -2736,6 +2941,23 @@ static const struct drm_display_mode k101_im2byl02_default_mode = {
 	.height_mm	= 217,
 };
 
+static const struct drm_display_mode sfto340xc_default_mode = {
+	.clock		= 34000,
+
+	.hdisplay	= 800,
+	.hsync_start	= 800 + 10,
+	.hsync_end	= 800 + 10 + 5,
+	.htotal		= 800 + 10 + 5 + 10,
+
+	.vdisplay	= 800,
+	.vsync_start	= 800 + 10,
+	.vsync_end	= 800 + 10 + 5,
+	.vtotal		= 800 + 10 + 5 + 10,
+
+	.width_mm	= 87,
+	.height_mm	= 87,
+};
+
 static const struct drm_display_mode kd050hdfia020_default_mode = {
 	.clock		= 62000,
 
@@ -3060,6 +3282,15 @@ static const struct ili9881c_desc k101_im2byl02_desc = {
 	.lanes = 4,
 };
 
+static const struct ili9881c_desc sfto340xc_desc = {
+	.init = sfto340xc_init,
+	.init_length = ARRAY_SIZE(sfto340xc_init),
+	.mode = &sfto340xc_default_mode,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+		      MIPI_DSI_MODE_LPM | MIPI_DSI_CLOCK_NON_CONTINUOUS,
+	.msleep_delay = 100,
+};
+
 static const struct ili9881c_desc kd050hdfia020_desc = {
 	.init = kd050hdfia020_init,
 	.init_length = ARRAY_SIZE(kd050hdfia020_init),
@@ -3160,6 +3391,7 @@ static const struct of_device_id ili9881c_of_match[] = {
 	{ .compatible = "bestar,bsd1218-a101kl68", .data = &bsd1218_a101kl68_desc },
 	{ .compatible = "dcltek,dt300249", .data = &dt300249_desc },
 	{ .compatible = "feixin,k101-im2byl02", .data = &k101_im2byl02_desc },
+	{ .compatible = "saef,sfto340xc", .data = &sfto340xc_desc },
 	{ .compatible = "startek,kd050hdfia020", .data = &kd050hdfia020_desc },
 	{ .compatible = "tdo,tl050hdv35", .data = &tl050hdv35_desc },
 	{ .compatible = "wanchanglong,w552946aaa", .data = &w552946aaa_desc },

-- 
2.43.0

