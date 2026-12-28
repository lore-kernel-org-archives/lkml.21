Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462547;
	b=1sd40Sbouw8073LnXB9Yje7FJTrluze1uHulCQF+3ICmVSdUmY6elD42bELQ0AW5r2U4
	 yX0SXYZYKF1iBT0BGhhCarGbEvGOD/fE5IYjTKuHcO3isYP3Oiw5WRNQzCWC+YivnviZs
	 p7eckGbp7Ovdf5q9e7qBndGyIgZ6UC2lNl/MZwMuW/EzMWZYWV0m3BKwrBvqY5uHiBxJw
	 G7q7FZVbmep7SjJ8kDXTr0OPn5BvBoxElCEOegJzutSedgMs6yuRPUR5PtH0wMoT3Q+7W
	 /ajfWYpkNwBoi10LZLDb7EG3EOZV8+P6mH50994Dz2A/RR05S4odaog1tXS1gxndBdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
	b=1AbZ4gSAIFOBhpW65pOPIrMyDIoevx5kHHcFUwGWC+EM66sz6GU97FzQcDjpVHhRv1nM
	 p5tgI7QIp26VF50uwrltI5u4fK+o0+JQwfT/l5YfWF1uMWlDPKuAnfVbkagD9Pzl+S62O
	 TlaWx3GT2R0Y8uNoPdUF9dcXQbLawBa2g+vfXk4EHt3UMU2G4cLrewKokedBvKx9iZ/2/
	 GBl5Uk+M1ogCLeU8pfaUMiYZ04WZ7PBpRLqvthmv0sLVdZ+PR1Lx45Zj17KMlqmnUR3Ab
	 zUguNE1WkuhIMqFtI6BsBMYv1cP7pxKykig2We+4sALz+8i9YzTq9eZ4EKaJS+D9LoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzonPYhh;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD9460A3807
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD9460A3807
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzonPYhh
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso49888975e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462545; x=1799067345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
        b=bzonPYhhx/VUMfDE1r1kzeoFoiRq590RBGZzfC/1BwO2s53aUQl8SV3Noc1oaepgUw
         c457LYgBuNSe/pE2Z2s0EtgvruhWzm6u7G5+ph3y4B1LfpE5q29o4ek9hJw9vjJodCOS
         FteEgYgtyR5V+bDTIHWTpUo+S/4F01S25NqaB9nsDv5uC73mLAh3v4zbAJOgqkFwQMMV
         SI9AGbXWGTlfp6KG2mfB1/0la2DDovrqt5hGDlvqPvapvRSafum234kqi+lpm5zV2d2u
         2wBzFUwnmoyCupSlJi8B7dJfDEcwYByzeUazfuO+TmCVNUfH5fAKYuMgNwx7Bc0AciDH
         CM/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462545; x=1799067345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
        b=yAjIwQRla5Y2wdwUvzHRKkukENZ30P221iafQ5Vc7u7mKn/465NsoTRufFoRXOWiWi
         dekB7GhzYWp/idrazz+TJPOIKYrotre/mNpH/Qy5eA2GOHxNL5wGtwvfOl05sKcbBehz
         kHSq4ZDfFq5nTm8pYWrZhlvynJebELEiBx5N11FmgkSK+EIO3lvyEfaKKrbMsKBpdY0X
         TH86CqQZKVftZOg0EMXKU6prrmbGh6GCeKDW58U4tCGf0dwupnA/tE7Ho6zfy0gtR7gj
         3heXMgtTPSTaZro7dD2YAT/Vgbon1lY4KBRi7LhgsqXLi1TbExN9OjpGasDtOEUilnIn
         1swA==
X-Forwarded-Encrypted: i=1; AL+hErE0y3bvPjw1I/k9qlX3koLVU+/lWT9yS6hlRoXtvN11/wAQLtPVdUtng7c+m1odlkwm30K/o2WJk+wwfKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEriC7vSCuFAawpTTAhWUro46EC/+6LZkOyqpbcUGM+8ZbOFxtk
	uSE2i/q0UerPMOn8C7MgNRyQWgLXS1wjBsHzQeWDGif3ytoP2wckgWYC
X-Gm-Gg: AZFdTZeaGlnq3L8Ir9LSAUiZ/H1A8d2ltquPRGHPwjCJFlhqdqChy0NRsG9jRvl310s
	tnxdxCRHE9TeqdJ3J5t6raz4otVxTwp4uoSoub3bfzCjBzOBy31HQPzxskkaa+WMVEk5yQrEGCU
	OkcPRHvGwFBD+nidhgpSWs+UyLxAEG+S/v86lvvqRKbB6rH/RuctnoPykZQvcuI395il7r9mJt+
	8nanobKC63+IuYDRh0fmeectmInrPhcMBBT8kg2meHvGVTrF0Cwk7iEH0e+vfFqoA7CMKf6BkGc
	cY7W3mXAUG63X8QEadEPDZWcjjTeKMC3u6/Uf4bc+VA79jNK/66dPKFn+Q+BxcO3nEEO3lFCYF3
	o3nYNyXfU/hq2v4WGPLaPhFJvmNfOQ/YKpt3CyxiEAAWwwRsAqsxUNnR1AF+1Xz2AHKJE6oXtAg
	fdBtxVruAZ8kmcgPleNR7OMugZ6P7Fx8SqL2/34sOsT8lCZLJHczZqhGzLWzs6Gvqrv1FXuJ7MF
	rl2KvF5u6EIoVv8a6qE9P2eOaBCMSHTmJ00Uni2I+yuAOa+lY+ssdHjqHBdNYrhSq6zu5LkVhwA
	PLpFtRDC8a7M7iWfv0SNSmQZSMDvGqdJ5WEWoGVHCC4IB3o75EZ4yZfN1F43VeL66maeuJv37Dn
	27yKNyP1vAtvoILlYKH43le6CEpyOj6mhHjLL45INQu7856XH7ifaAe10YoJiTtGu/ehTI3Hs2x
	TdgXp63cAUWkwTKG88z1iwKWUQBWjjxYY/WDfTd4FzJTaYEhyfTNf1W6o=
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdcf8ce2f8mr313527495e9.19.1798462545527;
        Mon, 28 Dec 2026 04:55:45 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:45 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 7/7] arm64: dts: qcom: ipq8074: enable APSS CPRv4 on HK01 and HK10
Date: Mon, 28 Dec 2026 13:53:58 +0100
Message-ID: <20261228125528.482525-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

The PMP8074 S3 regulator supplies the CPU cores on HK01 and HK10.
Include the PMP8074 description in the common HK10 device tree so
that both HK10-C1 and HK10-C2 can reference S3. HK01 already includes
the PMIC description.

Connect the APSS CPRv4 controller to S3 and enable it on both board
families to allow CPU frequency scaling.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- Extend the HK10 PMIC patch to connect PMP8074 S3 and enable
  APSS CPRv4 on HK01 and both HK10 variants.
- Move this patch after the SoC changes (previously patch 6).

Changes in v4
- No changes.

Changes in v3
- No changes.

Changes in v2
- Move this patch ahead of the APSS CPRv4 node so the S3 regulator
  is defined when the controller starts referencing it.

v4 https://lore.kernel.org/r/20261224164554.970498-7-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-7-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-6-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074-hk01.dts  | 6 ++++++
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 7 +++++++
 2 files changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts b/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
index 2a3b497f9598..9e4581627550 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
@@ -28,6 +28,12 @@ memory@40000000 {
 	vreg_dummy: regulator-dummy { };
 };
 
+&apc_cpr {
+	vdd-supply = <&s3>;
+
+	status = "okay";
+};
+
 &blsp1_i2c2 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..0c768c6e935f 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
@@ -22,6 +23,12 @@ memory@40000000 {
 	};
 };
 
+&apc_cpr {
+	vdd-supply = <&s3>;
+
+	status = "okay";
+};
+
 &blsp1_spi1 {
 	status = "okay";
 
-- 
2.98.0

