Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607263;
	b=1/MI9ikDmgpGy6HAcUAW1m5QWc27AJvR3jLKjKZwch9DTvE6T6I5fgcku6noazq+orp+
	 DycsPacHCX4aWdj/BnkU9dlY4gMPl4yJDH45v38uysaP+8O+4DRgf78ngL1j+KzV+IhhK
	 OHrQPji+uTfO+TKdIG25gq9F0Ww6nrxFaYDKmxKrtf7lSVF5M56c/+CdUiWW4HX+GcXuG
	 GqZ8T0KIVcWbmuRq0N9G7liQXrknKQcgrLRrAQ12rgvk7E3iFUhrUwnV1LYH+ri23FzQU
	 6euR8grc8HC5ANvKr6kUYqREyT/KFxjVkovkAs+Ru8Jo+6jTLAlF/0qdskuUCj2XgEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
	b=PBJx10athPQT1Wi+QSl69qjGuJVTqa/Fi7eGyM8FDDsq45HP9lGeYLS6wrmm3iI3USfD
	 V8Zwu4cTvbBt9yoiudp9RqHbMpTakvr+qaOJWHJqZ6wxNPZADMWNh0L1s+0igbXuEyndF
	 ugMa68Rvf1uiqtV6wmstnx9rxRBBf3ZYk1XxMjDQvbZxu/dRyqOi91C0ls7Msude0wooW
	 76QCZQxozWOBRHAlp7VSZ19LG+jhWKb+9Yd11k9qWAHTpMIaljTtCnSeGibYwB9m+Bpic
	 aT4T6J4g1o6dtjSlquimiWML6Gg1T24DRI6L+jRVPKZy3bhBjaqVGWmzrsbCUu4am0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmMHar09;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289A1606A6AA
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289A1606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmMHar09
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f020d0169eso11536815ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607254; x=1798212054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
        b=xmMHar09rhps6R2Gh2Ppotots6l79Uk83C9/H83Q8vfeNXDWVy/6yn62l1oXOAuwgl
         nsKWEOnKgMAQzqp7I951C+cn6JFjUoRulYbxyUNtkUPKFt3k2YaNSMZMejnMLUU10mlt
         zatJ0AVUNsRbdwAxWZ+fG6b4sDC3Ogq8vf80REB4IlBPN49ToGFFPgFHQQSxa0Nk62ev
         m1plSqkHhjl+/VL1cf1M2DopsahKs6vFlqGjesgxoJ7uNn4WHMJR7JsjbKOL2xKZDZbp
         bf/+W69SaVu4HPXF3r8viNHYnwVSYXEIw6Kv1InLdA+JbJUm5FYIc1jRags6FtDMl0ZN
         f98Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607254; x=1798212054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
        b=DDu5pwrNYPPzJbt45jMPfS5kfnCV1y75S6sSPHIh8pwPJtYwJS0XnFOzHZftpzcUdM
         fWgz5JQYa7z4WG4qitnTo2DHgihIqA0ItqiygQDWbyYu51ypans86h70YAVGZdpfA/nT
         oRLX2sheACWb/VxzzXktJsbTmBiWMJOtkXIQEoS0t/Tj7Dvl60aneUnrT+e/dTTNEqWb
         NbQEYv1abb0Xe0k14QrluQGDihkHRHeIA13CzwTjbSKUxFFOsGsLFKDh5PcUXL1QYr4K
         8FfyC1gI01yXPZ1/y6IH6ETuzol5I4wnmcj1lm5KLHBkIDJjmbplV3x3t6SghwTkOH1o
         /sqg==
X-Forwarded-Encrypted: i=1; AL+hErEkKjEj+XnlzL8jiqVC1FLr1gABWNYmvrdmiXFgfhnIpmDSVeAkxIkiHaEB2N56B6eq8dXb7zOOQG5OXiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfyIWrn9w48WWQb1IaU7uaripZWR1MkRTUOO7CmSYLp6gsUpxU
	LKMzHKG/+YQmVN0asOOiOdWmjJcGZurjfcyhWUx9MYaLSm9iMMmZ7S4d
X-Gm-Gg: AZFdTZemb3B0vQz/Qipa+Pn2MVibrmis7M1W37UXxuRGBF9TCyOKLt49AcSAY/iHIWv
	5Qx/+8J9GqDz2MI62sb8VOf4nzhfQfgKlkaNvHYIN6/PmyfQLijjaamJr6GQVPr5fAeG+6d1Z9M
	R89gENce/kGykYZ/5aoCLU08773zruZgjwSsWWVEDIkNLLJgId2nB3peS2AQc50Y9OSw4+/bQzK
	ppkY3QKWM1j6ZdlKL/YK5Bi7kEDUW7VSCQYje5r9MwcDobqwtCtclvZoG01TZdrdM2F094/W7Be
	ManLyD2b9khG7AvvN6cxQOLzo5rxReLbHdmvShw/oZHdp3SgkrOdxaflseqFlY1mgYnzsQikIuH
	ty0vj4K2prAV20Qvc9H3v4urAjWJzzgBHKHAZHiEbsuCniz7IgqZ3PKb64jhDBPCQOIA653gfNB
	GI5THEGXoTnvda0phhq2MtZKWszL9HS+MG0RqK1tlnVyEL4ixCTRvfrWAZJCR9DaDoywRIMOSgF
	ty2pb+ZW218IGzMGqPUrS4JwX76yrY4ZS4j2fDOhY+AJeG6gYV8qrqDveFKeefKDKBnji7LuxgS
	xuiqG5bPLRAqII+9wSm6KWRLm9fs7CiZI3gl2KE/aBsTK2eL2OM5a5L2Sxh4/VzCxk2fJqeCI0U
	gJ0qMbODok1tJ9KekSdcTaGxYwi/wT0fITxdu/HY55lnC2YvmMS6Gb1A2czmPZwHX4e1pQeUKif
	g=
X-Received: by 2002:a17:902:e849:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f549021370mr57528495ad.38.1797607253926;
        Fri, 18 Dec 2026 07:20:53 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:53 -0800 (PST)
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
Subject: [PATCH v4 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Fri, 18 Dec 2026 23:20:17 +0800
Message-ID: <20261218152022.13561-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
device types and the register field definitions shared by the MFD core,
charger and regulator drivers: the 12-bit charge and OTG voltage DACs,
the OTG range-select bit, and the manufacturer/device ID values.

The two parts differ in their manufacturer ID and OTG voltage ranges:
the SC8886 reaches 20.80 V in its high range, the SC8886S 24.00 V.
Define the common DAC mapping once and the range limits per part.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 include/linux/mfd/bq257xx.h | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..ff61897add38 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,42 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* SC8886/SC8886S OTG Voltage Control */
+#define SC8886_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886_OTG_VOLT_STEP_UV			8000
+#define SC8886_OTG_VOLT_MIN_UV			3000000
+#define SC8886_OTG_VOLT_OFFSET_UV		1280000
+
+/* SC8886/SC8886S OTG Voltage Low Range Select */
+#define SC8886_OTG_RANGE_LOW			BIT(2)
+
+/* SC8886/SC8886S Charger Voltage Control */
+#define SC8886_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886_VBATREG_STEP_UV			8000
+
+/* SC8886/SC8886S ID Information */
+/* The datasheet lists a default of 0x00, but hardware reports 0x01 */
+#define SC8886_MANUFACT_ID			0x01
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886_DEV_ID				0x66
+#define SC8886_MANUFACT_ID_MASK			GENMASK(7, 0)
+#define SC8886_DEV_ID_MASK			GENMASK(15, 8)
+
+/* SC8886 OTG Voltage Ranges */
+#define SC8886_OTG_VOLT_LOW_MAX_UV		19520000
+#define SC8886_OTG_VOLT_MAX_UV			20800000
+#define SC8886_OTG_VOLT_NUM_VOLT		2226
+
+/* SC8886S OTG Voltage Ranges */
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886,
+	SC8886S,
 };
 
 struct bq257xx_device {
