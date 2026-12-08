Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742132;
	b=22OLdvfEOB0Ybj5gjpcKerLe+cE8zs7wvC4/tUQ913Ymv+Zwqv5Bfn5jPlnAIJZlCzpf
	 QGZ1zBmXSBM5RalfkRCoJyrv0cwBPevUOFBst5zUefvQs8WTYyknFlJEkdSLNOPMZq8Vb
	 UBq6plQSJgqYX3olNA3sWQyw6W0C2YyU1pYqScFagOHjJEAg4NvHtobZ0SiAw66+WrCix
	 5QNB4+WttvlvBVNzU+baHU66sdJUWYnM0qoxdN53WrdYEZXm13OXBS2SEmeoI3lFKnnEq
	 2Wfn8iy+ENuXJOccQozz16xEn7pNjtMHEzGbu+Bj35mF6unx1yED2RVoaObgW7zXT4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
	b=yLvSgqBJ0wGcXRVvHhKhhjT9bf16o/WZ677SuqQcVwVJJDlC/axxzLqOahuttw86Xxov
	 yOzLaensBEeBgN3Y4UstAzyBSYUmSRH6UCM32pp7ThqWUnV7exdXIT5MrKTrFSPLqju3w
	 NVDLUOW4POqk0C32M2GPqPpap+ODFrYKXHu0Jxl9V8BtrLMASeek3jOcMUFgfNsI6CGSG
	 g8ePWgHbQuCkc49UyPTyy8lQJdZ8JXlAUvpkRrURp4KDlZ/Q5tFWu8pF3isXpvvSrRT23
	 3LsHCDIeZRA/oAj5Ea2Bl+lIdt5zKHZrSVcWQA23NkWsAzR7+DxsQKLNwbD24t6jdFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cl1mcp3D;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9433606A681
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9433606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cl1mcp3D
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-89d6bd67045so641305b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742130; x=1797346930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=cl1mcp3DdinupenLP1OK7IcHbg/WhkS8tRu1prwcmLk0hluQkWOleLX+ELthXPjcvh
         GOug0rOu5A4mF4XW4oxLvR+4lgWVYNG7G23bNj2HuUyf8e6hWf1SWA+XkP2cbqZf9pTm
         Ch9B0t1fSRNoR0pY6qFrabdsfEhrjshqPsXdTjbILvwkHczjUowtX8y8dc9eoPDZMK1D
         9LtI6TprJ9aYMGvXXB4WWc0lIPRAK228DA8CtgONMANkbkq7R2T3/pjHLXTwVjBlnEsJ
         3nH1PTV2jEFFkz3clxWdCOk+y7kSwhxGCb3XFwxHvcZG1a8kg2X3nC07BLX6hZht5egr
         ALVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742130; x=1797346930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=RXOQDWnfuRCwvYw6PrIy3MZTy85jBLbBqQLHSJ5Ml6oJ4hyMEWgH4bgEbMpzo1/wO2
         UIzt8LAHxinxZbHUXpKbhCbC5tssMqg9Spx7D3kYhgJmRnAt/H5s3JiDyz/+O51kB0E9
         QQkMmp5UhNybmJeBg2bj1LhsrLOSvzUno9Ctnn41/lEqByfNEAdCcfmPFv8kSVBG8dps
         BJw1lNGFl00o6TP83Rp5Au1GvUQruGlEmP+k/BNs123WXfy2WVa3eNnsoMzg3aCrcBAa
         N83dnO0neMMRLVuDr8y8LOmzEMacOMSbyYj8LnmkOuM4PIpUiuiJQ78o3tqjNUDIaC+Q
         O7yA==
X-Forwarded-Encrypted: i=1; AL+hErE/JDDCxwvVBwoiHPLz4yrGshmbyCY+8ubLgvbM3Cy2YYf9uC/7S66tlIirrKahfq94EI9onAr1m4Z3w88=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2aPFmY74d+EoT6KpXowsdb1rs9iuspeUFKW8KmYw/4OyDJbkQ
	rPenvvkuuJrfAQvYt3PA5YhGw0a1mtOliEq4AxxclZedHe7eAlL6KxcF
X-Gm-Gg: AZFdTZfxpMx5IWwkl4BbIBuQkaZHp2WPK9u4d2Ox1VEuRRBKK/URWoH0nkJDObOVIr6
	a54BDFYnlog28FSFwgR6IrLGT+FgeQA6RgwV4BZqqTrwbGaSno7GpT7lq8zrZSTMIh/ZVTUVm3m
	adPn9AGFTalgNUnUYfKRmlq1Lmi/MxPA8nr/9QdVuWSs945W6smNUkn8rBzy5AmDKtmPllc1/q3
	0vnalw5qYqFixCCaCtcGGv/sWhr3nTCpP/oQVDrfWPRewa4Gn69GKauKuLg33FBoFoTNQfiIQ9k
	CnXSv177gzyOR8+fImok5xUKMJeij+4VMtrPDX/1Meq9iFUmZh1nAaqSjs4NGRT0y2rfLsaeqzc
	dwUTDO3gNVMU2rLOzPMJdY76FjeL8kP+m5urU2QkwwKz0l1mvpH8w7j0WEXijhHz8jg4FcSyblX
	cCcDvUqr0Q+8olhpX1WEiOAZ739NOY0IRVrTloIFiYQsiqlITrJQdTEXl5r9o3CIOm63GJ25qtU
	9tFsGmrNHDu9bDlkSbTZnl9Rl1ZaeymTB6WxwGMgxYXS8ram2ueG864gUitqXFq86Rw5a9Tef/B
	u5sSpkd0Uwg9tggfEJdFOwRPMRlHex/qIdb/veykKAihW6bOddtJuFYr7uchbITajasNxFkaYGs
	1cAAvAxnq8xohW9siPw==
X-Received: by 2002:a05:6a00:801a:b0:8e0:b727:8c04 with SMTP id d2e1a72fcca58-8e39c093c8bmr2062489b3a.18.1796742130073;
        Tue, 08 Dec 2026 07:02:10 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:06 -0800 (PST)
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
Subject: [PATCH 3/8] mfd: bq257xx: Add SC8886S register and type definitions
Date: Tue,  8 Dec 2026 23:01:41 +0800
Message-ID: <20261208150146.591931-4-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its device type and
the register field definitions shared by the MFD core, charger and
regulator drivers: the 12-bit charge and OTG voltage DACs, the OTG
range-select bit, and the manufacturer/device ID values.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 include/linux/mfd/bq257xx.h | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..3f718c5b90c9 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,32 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* OTG Voltage Control */
+#define SC8886S_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886S_OTG_VOLT_STEP_UV		8000
+#define SC8886S_OTG_VOLT_MIN_UV			3000000
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_OFFSET_UV		1280000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
+/* OTG Voltage Low Range Select */
+#define SC8886S_OTG_RANGE_LOW			BIT(2)
+
+/* Charger Voltage Control */
+#define SC8886S_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886S_VBATREG_STEP_UV			8000
+
+/* ID Information */
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886S_DEV_ID				0x66
+#define SC8886S_MANUFACT_ID_MASK		GENMASK(7, 0)
+#define SC8886S_DEV_ID_MASK			GENMASK(15, 8)
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886S,
 };
 
 struct bq257xx_device {
