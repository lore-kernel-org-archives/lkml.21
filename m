Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485065;
	b=TymW7giiM1YV5iYgzzHAgtH9wXnVfeZ/neXGOIeKbMg11a8fpdpF3iDxmQJIPZbkRHbp
	 zBePSA0/0PvFZ/xF0fcKltqTdqg2zU4J0hnzDeS/qaavt7T1R5xk01cnu3jFspAGEbUKx
	 2tbV3/MJEqWNQvVAoCbUibc+on0zFq0j7/zUUD5kFgq/pUN77HjTMTmrbQbY6AGurDAbT
	 +KPqd31asdOub77ZTD64vmlDXAuyUzZ/eOvvfTJ9/aeJKF9XwxCb3/3bCvfImgkBTG+l3
	 U5ceVhYtX0mRoHXZQdRWycjSSJ6sShfH8r9zirvGY+Yd/X9g7fz1hZIZYoTfT1UULLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AE4aFsVbPU8r8zmI7L9Ty242kpTrKwzcp7cQCbRZzjI=;
	b=bZLIMkOe9mcI06kae8loA0aydi3iS6YHjhErCBfNXE8aE7DS9X90PmzkvZExi3g1fov4
	 9tW/nHbCyFFZL8L+UMPoNct5B4TYqyLJvAT3xCRbZQcgnxBsR/4Zet6QAwLriBdAtxu5/
	 q6T3Swvz9ZOqOXy9oYWMPWOyS00EY3//O1k+jFLCapn9WaCszJ0icZrZU/rcuhhOyjf9K
	 JX6hP+2qv/Z6QIkGCC+2ySL2sLI4mHGxkpr/NERN5dgycXbjnFO5k0dKo9XLZUowBm4cz
	 1VeTcaAnCyBxgMsSf6jN4zR6h1PvhWuM6auAVVS1cntlkJtaLML+VNO0u6WUTXeKXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=D4ZgsjRf;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BBB606A68E
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BBB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=D4ZgsjRf
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1071845f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485064; x=1797089864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AE4aFsVbPU8r8zmI7L9Ty242kpTrKwzcp7cQCbRZzjI=;
        b=D4ZgsjRfw1s3DXgcHX5FbBmZDsNffKgLkJ9nHI0S6jxK70ofhYwIwwyWWhI7rIlwTR
         EMvQMxBCqyj+dHM3+ZF1jRcUr2FCVeaM89QCXQrEpmBxpMfQJpa0TMwkXCo4is7hWdmb
         vDN7+MrRev7btxu0+S0a9OrLclOpITsWU88zSrBzO/l6Y7iVFr5mI8tXzHtTTH4/vNJy
         jdHanzdWfbCasl4zSxX8pTWBC6uSDP81vpQko4mLN/2wIKpFBEcyCRGL8hi9qbmKzN7T
         wE+BYljDAS6kG5LgYHkWnEEmSWAW+yHZUGnmtE1CJ9DhxRXCAdoB/pK0UFcEQptGROpN
         L36w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485064; x=1797089864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AE4aFsVbPU8r8zmI7L9Ty242kpTrKwzcp7cQCbRZzjI=;
        b=nMPjaep/3vG0oGG3Tc7zDP7q+//Yf50teLxXwxtJQZjfABmLw+3mla2FQIRFUryuhL
         TXcVlZ57wC0biY6szxL3xs0qfd2FOK3WIW+9qzUMjwzSxSduAdSRjYVKbEQOakijmo7M
         MbIFWgKAcBG0Hv0e+3YmeXKAOBmD2Inl1rrnkpayFpc5moWtmFaVYjgMs+fwtwUlACXX
         dT+/hT6y6zcrFcTMfepjLFU97WIcBhzRE6WKpZmFfyDK0vqdh6N4+x3VbCLwhbvkHUDi
         wWYU3WvEi04PhmKi1ZTobuvJ6XPxRh9B/QN9jf0jkonK66veymvneM9sIfclqpRpdMau
         c7qw==
X-Forwarded-Encrypted: i=1; AL+hErHQpHlUaOe2rcF4kwmzAP5fFrynE+eIuYIznNu8svXv1A92No4UGRJ44b6OFmyyYFGdNFCkjf/VS1nQ6Wo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl1UGo0IfbJvtRd/ALeAGNR2bLi51XkswkPWTXQZt+4MMCVVaC
	VmUjV6mp0WaPuBRiJP1tWxP0FtpDfya/tkYjrsxAsGQIJBXibBqYJhkVWJgYho5XUNk=
X-Gm-Gg: AZFdTZdCbkbUgmLiRCvdosdZ4Eg/+1H4ccn1CPJvGTC3px5f5aC6IQTpqyqf+2Jo4gO
	O5GVicv+ogXYSzZ6fQIuCxhe+3vngVF/0n595/zuNwNDZQBpmB0/eqkAZwuS+thkvv7VQtDzss4
	tVALLyNO8/ygVZTrt8E0lX5ejNy0rb9VSFt+TgJsWpYhtrL38UJG8mQ08GvvnGYk7DdrdqdcFz3
	V2z/tSKU3RB7zjhX9P8sUU2Rtq97e8WgTrLCE/dS7m3/NZAOQG6WABgMwtKKjUZNhusH8Z7oTPJ
	GQQ8N7C3NoRwpVrbVUMgc9qoH239ytwMcXf0X5Dvq4YSLVmoe0tdkOFYeU36ckARokE5rE/z9Sx
	OmoKHbPYU7Vd0gJk/d9zaJV2iJFhQHLpvIM0ONchOnUu3UTBRdR9t8g9kCoO0CH3VlE3to6bxP3
	y1DUTG7hycxm7/cZQa5BoTTvVomnB7VLQYN3MojgvjlS+xoLlBqkGFCGEUe1ZnlqcrHymMdAdjl
	M1woTpr3FRWWxdYxJKdgjjknCXa5uhECukK+ExZCMcwRVDnVDfkeoiPS5YSpXnGWL2J2u4/AlgL
	owqCdn0Q4lpFDvq1OdTRbWeC1Ody+Tf35IvgeFxDaN5uXX0eYfrvQMaS84MJfIM=
X-Received: by 2002:a05:6000:240f:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4d1e2360259mr11541171f8f.2.1796485063731;
        Sat, 05 Dec 2026 07:37:43 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:43 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/7] regulator: axp20x: Add support for the AXP2101
Date: Sat,  5 Dec 2026 16:36:20 +0100
Message-ID: <20261205153625.21329-4-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

DCDC1 (1.5-3.4 V), DCDC2-4 (0.5-1.2 V by 10 mV, then 20 mV steps, DCDC3
up to 3.4 V by 100 mV), DCDC5 (1.4-3.7 V and 1.2 V), ALDO1-4 and BLDO1-2
(0.5-3.5 V), DLDO1 (0.5-3.3 V), and DLDO2 and CPUSLDO (0.5-1.4 V by 50
mV). The DCDC frequency is not known to be configurable.

On a HiBy R1 the selector values read back as the voltages the stock
firmware sets: DCDC1 3.3 V, DCDC2 1.1 V, DCDC3 1.8 V, DCDC4 1.2 V.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Mark Brown <broonie@kernel.org>
---
 drivers/regulator/axp20x-regulator.c | 88 ++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/drivers/regulator/axp20x-regulator.c b/drivers/regulator/axp20x-regulator.c
index e88da44aa..bb9b97dce 100644
--- a/drivers/regulator/axp20x-regulator.c
+++ b/drivers/regulator/axp20x-regulator.c
@@ -765,6 +765,81 @@ static const struct regulator_desc axp313a_regulators[] = {
 	AXP_DESC_FIXED(AXP313A, RTC_LDO, "rtc-ldo", "vin1", 1800),
 };
 
+static const struct linear_range axp2101_dcdc2_ranges[] = {
+	REGULATOR_LINEAR_RANGE(500000, 0, 70, 10000),
+	REGULATOR_LINEAR_RANGE(1220000, 71, 87, 20000),
+};
+
+static const struct linear_range axp2101_dcdc3_ranges[] = {
+	REGULATOR_LINEAR_RANGE(500000, 0, 70, 10000),
+	REGULATOR_LINEAR_RANGE(1220000, 71, 87, 20000),
+	REGULATOR_LINEAR_RANGE(1600000, 88, 106, 100000),
+};
+
+static const struct linear_range axp2101_dcdc4_ranges[] = {
+	REGULATOR_LINEAR_RANGE(500000, 0, 70, 10000),
+	REGULATOR_LINEAR_RANGE(1220000, 71, 102, 20000),
+};
+
+/* DCDC5 has 1.4-3.7 V in 100 mV steps, and 1.2 V on selector 25. */
+static const struct linear_range axp2101_dcdc5_ranges[] = {
+	REGULATOR_LINEAR_RANGE(1400000, 0, 23, 100000),
+	REGULATOR_LINEAR_RANGE(1200000, 25, 25, 0),
+};
+
+#define AXP2101_DCDC_V_OUT_MASK		GENMASK(6, 0)
+#define AXP2101_DCDC15_V_OUT_MASK	GENMASK(4, 0)
+#define AXP2101_LDO_V_OUT_MASK		GENMASK(4, 0)
+
+static const struct regulator_desc axp2101_regulators[] = {
+	AXP_DESC(AXP2101, DCDC1, "dcdc1", "vin1", 1500, 3400, 100,
+		 AXP2101_DCDC1_CONTROL, AXP2101_DCDC15_V_OUT_MASK,
+		 AXP2101_DCDC_OUTPUT_CONTROL, BIT(0)),
+	AXP_DESC_RANGES(AXP2101, DCDC2, "dcdc2", "vin2",
+			axp2101_dcdc2_ranges, 88,
+			AXP2101_DCDC2_CONTROL, AXP2101_DCDC_V_OUT_MASK,
+			AXP2101_DCDC_OUTPUT_CONTROL, BIT(1)),
+	AXP_DESC_RANGES(AXP2101, DCDC3, "dcdc3", "vin3",
+			axp2101_dcdc3_ranges, 107,
+			AXP2101_DCDC3_CONTROL, AXP2101_DCDC_V_OUT_MASK,
+			AXP2101_DCDC_OUTPUT_CONTROL, BIT(2)),
+	AXP_DESC_RANGES(AXP2101, DCDC4, "dcdc4", "vin4",
+			axp2101_dcdc4_ranges, 103,
+			AXP2101_DCDC4_CONTROL, AXP2101_DCDC_V_OUT_MASK,
+			AXP2101_DCDC_OUTPUT_CONTROL, BIT(3)),
+	AXP_DESC_RANGES(AXP2101, DCDC5, "dcdc5", "vin5",
+			axp2101_dcdc5_ranges, 26,
+			AXP2101_DCDC5_CONTROL, AXP2101_DCDC15_V_OUT_MASK,
+			AXP2101_DCDC_OUTPUT_CONTROL, BIT(4)),
+	AXP_DESC(AXP2101, ALDO1, "aldo1", "aldoin", 500, 3500, 100,
+		 AXP2101_ALDO1_CONTROL, AXP2101_LDO_V_OUT_MASK,
+		 AXP2101_LDO0_OUTPUT_CONTROL, BIT(0)),
+	AXP_DESC(AXP2101, ALDO2, "aldo2", "aldoin", 500, 3500, 100,
+		 AXP2101_ALDO2_CONTROL, AXP2101_LDO_V_OUT_MASK,
+		 AXP2101_LDO0_OUTPUT_CONTROL, BIT(1)),
+	AXP_DESC(AXP2101, ALDO3, "aldo3", "aldoin", 500, 3500, 100,
+		 AXP2101_ALDO3_CONTROL, AXP2101_LDO_V_OUT_MASK,
+		 AXP2101_LDO0_OUTPUT_CONTROL, BIT(2)),
+	AXP_DESC(AXP2101, ALDO4, "aldo4", "aldoin", 500, 3500, 100,
+		 AXP2101_ALDO4_CONTROL, AXP2101_LDO_V_OUT_MASK,
+		 AXP2101_LDO0_OUTPUT_CONTROL, BIT(3)),
+	AXP_DESC(AXP2101, BLDO1, "bldo1", "bldoin", 500, 3500, 100,
+		 AXP2101_BLDO1_CONTROL, AXP2101_LDO_V_OUT_MASK,
+		 AXP2101_LDO0_OUTPUT_CONTROL, BIT(4)),
+	AXP_DESC(AXP2101, BLDO2, "bldo2", "bldoin", 500, 3500, 100,
+		 AXP2101_BLDO2_CONTROL, AXP2101_LDO_V_OUT_MASK,
+		 AXP2101_LDO0_OUTPUT_CONTROL, BIT(5)),
+	AXP_DESC(AXP2101, DLDO1, "dldo1", "dldoin", 500, 3300, 100,
+		 AXP2101_DLDO1_CONTROL, AXP2101_LDO_V_OUT_MASK,
+		 AXP2101_LDO0_OUTPUT_CONTROL, BIT(7)),
+	AXP_DESC(AXP2101, DLDO2, "dldo2", "dldoin", 500, 1400, 50,
+		 AXP2101_DLDO2_CONTROL, AXP2101_LDO_V_OUT_MASK,
+		 AXP2101_LDO1_OUTPUT_CONTROL, BIT(0)),
+	AXP_DESC(AXP2101, CPUSLDO, "cpusldo", "cpusldoin", 500, 1400, 50,
+		 AXP2101_CPUSLDO_CONTROL, AXP2101_LDO_V_OUT_MASK,
+		 AXP2101_LDO0_OUTPUT_CONTROL, BIT(6)),
+};
+
 static const struct linear_range axp717_dcdc1_ranges[] = {
 	REGULATOR_LINEAR_RANGE(500000,   0, 70, 10000),
 	REGULATOR_LINEAR_RANGE(1220000, 71, 87, 20000),
@@ -1346,6 +1421,15 @@ static int axp20x_set_dcdc_freq(struct platform_device *pdev, u32 dcdcfreq)
 		def = 3000;
 		step = 150;
 		break;
+	case AXP2101_ID:
+		/* Not known to be configurable. */
+		if (dcdcfreq != 0) {
+			dev_err(&pdev->dev,
+				"DCDC frequency on this PMIC is not configurable.\n");
+			return -EINVAL;
+		}
+
+		return 0;
 	case AXP313A_ID:
 	case AXP323_ID:
 	case AXP717_ID:
@@ -1589,6 +1673,10 @@ static int axp20x_regulator_probe(struct platform_device *pdev)
 		regulators = axp717_regulators;
 		nregulators = AXP717_REG_ID_MAX;
 		break;
+	case AXP2101_ID:
+		regulators = axp2101_regulators;
+		nregulators = AXP2101_REG_ID_MAX;
+		break;
 	case AXP803_ID:
 		regulators = axp803_regulators;
 		nregulators = AXP803_REG_ID_MAX;
-- 
2.39.5

