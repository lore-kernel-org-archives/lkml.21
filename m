Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343961;
	b=Ixplz4vejGToug7p5pHL4MNvgy5Ah+1ZkK/za+bX4eQYxap946wcQpL/sx2xvmMdEs7l
	 lCJTK4/h6X6RlMrw2qn+W3dCF5t3e7qRo80gI8BGZ/zgYxjYcLFKzKvr52HQMq0p83ts7
	 zIvcUC5jmCfHmDsaVfpJqu4FGsHCJK5FZfrEau1tCdTQnKkphooGoKdMqWifj0v4bouFp
	 E5qXFNY7ifWVzMPo8QE+YTA/rQHvGQqvFq2PfX4xYop1weVgbHjjmxHq0NqtY1c9g74mY
	 NzmkHy+c48+DQZC8zfh333XlMNN+P2vfmSkHodJMfdc377oK4yfXCKMO0emrimdm4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6mp6IlrJTAksVyi8sImsqyali7btWrGUgRgulx5E72M=;
	b=df+NLOjlvs0BtwEsn/8M1yChXV2xurqOvqqj1frSB8J4/5Dbv+3eFv8NkUKxJZU/QVyk
	 GNI2og7XNybMxM6Q2dS2pVI6sLjNfDrZUKPAWaIGtxZPqjWsdGKYUV61VXmI4q47lfsIe
	 HiS/0/kQVYWc1GXue330FaJPJhDJY2M+4yBfjYI1x0swv2mBgEsmlUBAviK2maLUvYcky
	 Dl/LmgJ/+/R3G9NiaEITWXATRA344HWOfkThb+3GA0tKx20yJdYwU3tvAcW3vL2XfVy4c
	 ynPZLuUEXvEHNA3nLbdXSpWEmGwLXrcj/4W3Z+FVNgjh8qd92qLKAxwd16g12+bGsrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBGpXT7D;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86128606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86128606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBGpXT7D
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so725864a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343961; x=1797948761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6mp6IlrJTAksVyi8sImsqyali7btWrGUgRgulx5E72M=;
        b=FBGpXT7DOv6Ik5n1/kf0vE1rFXk8HtG4/lP6nn+KqYo/6QiabzzNzi3uVllLSeOyAY
         wIL6rJaULIMDOxBTxEJF3K2N3YMok52JwqVbAAbCXoC5bZ+s6tnxM1YtBiWXxMi6TcPn
         l8nb79nzM1XKO8WjRhDLvmO6BJdK0hS97KnIFRDPrHaAYkxEXGvHUw8kaXoEmFP8LQYB
         Uj+eRx2znFcVlXAeRpBFsmRVwqpIasdBdDpvYxULNZStl1NzVPsmp4X+T5UOePgyfZ58
         G7w3JuVczFNcDbv4ztPsWgEO90T09UqFKHl8CGY5tVrmd4OtHZBTmQcf1zXp+qKARfPR
         fgkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343961; x=1797948761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6mp6IlrJTAksVyi8sImsqyali7btWrGUgRgulx5E72M=;
        b=RKRYmRhvQjRKhuAVHiued8YGlIzzItqrM5b9hNkga5Fg/sT8D3MEfDWWmiZPOP4lmP
         P4sZQ4UDFBJig5UQ30aseFU0ThZUaZGEqJ5NRf+CBViQvEmaze4qka+uaOo9FBB/Bt78
         SeryzaRyxp1r7cTob/CfwGdZZncHCW8ULaKWm8z262Gj+XfryQb6dNa8EsGdx9lSleM5
         IlNMOrx6Hi82MnfuVzNmzswbSTLn9KClsr+r16pivI7jNG9x2L+34IOdUPWLMgh/0r94
         HBNsJht9I9t9Bk1gcgVahrb/qyQT2gj+aK7qaxwrKNue054srLUFOxLx3o5RrlEKWnRm
         CTOA==
X-Forwarded-Encrypted: i=1; AL+hErFXdEX8Ug8UsFpWPHuDOsf/8VumcaAZvyoLHLK09loREJfQPWr620JAdnWwHP4aXwxhp/aETsoXpdTQPVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgwAqnPv/4tUi+N5lU938a2nCnmmYqB+waYeepsU3rGnBLTGja
	COjNsIPsmKUvl5p9gO+8iuexCajnA5C5B+6NMlrUlVEIkCsUSYigDA95
X-Gm-Gg: AZFdTZf2VMiplJZch8F+evn1/Qamh2Mmj+7IYsC09F2oG9kFc9c5ywjDscqXYQwP/ZL
	hSC8cLN5yO3Que0R2w40f8mqFlM6iQJJBWeS0qXADD2y7RbbXUFB2xnOJ8mNos9Dtl5iMIvMq9O
	f+K9scK86itnRRNz7WVrrmEm6eyD7DESX3wcuh5CKORniFhBrMq40K8RJyiO7jWsQpDPbJoLtdZ
	opuNElohdyGcOEFxwKA13JJn4pDJX6yNTbwtIT1MB9xJLGcVrZcvi3asvRD3EO2DZS3xcRyfztV
	FuYtubGoYnyyYNRG6MC+guW4jbL+CC9KoyElmX/oO/P/HzlMO+t2Ja04SQ31ctxlxfhOZvAFqOh
	nSiKFM43dg2FLetH+mKxfiM92SFS3qPtRDyqBPJTsM0reKBu1dMrscgVZeoBCgOFxExDajIPzDw
	d1egjo78FdY1X0xSNQvgMmiCuCdFWwLN4nIYkSSjnt3vKfFBKvN0dVbhoaVAl+WYiEx9qLbrsDP
	cTKIAAtj2QVdJzg1FGy4eNV2ftANZbxdGPdx5ITqqZosLGRyJz6qleDmHAkMWswfm2RkbphvUVK
	XJHgCGaYSAgp9bXMlFRESvxv40zXoGb/lBI/dIyd/i+kKLqcpYf+IVeh1hOPtWXcFgHlEBi442U
	XW+Q=
X-Received: by 2002:a17:90b:2f8b:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b931c9cad5mr1356631a91.8.1797343960698;
        Tue, 15 Dec 2026 06:12:40 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:40 -0800 (PST)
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
Subject: [PATCH v3 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Tue, 15 Dec 2026 22:12:04 +0800
Message-ID: <20261215141210.617139-4-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
device types and the register field definitions shared by the MFD core,
charger and regulator drivers: the 12-bit charge and OTG voltage DACs,
the OTG range-select bit, and the manufacturer/device ID values.

The two parts differ in their manufacturer ID and OTG voltage ranges:
the SC8886 reaches 20.80 V in its high range, the SC8886S 24.00 V.
Define the common DAC mapping once and the range limits per part.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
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
