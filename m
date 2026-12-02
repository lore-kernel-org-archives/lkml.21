Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170829;
	b=XYuozk3gaUSadQp4hH5qM4fEOuqIyb2hMbQKi/m7GhjePMPMJ7LmvTesLBXCp628aAYi
	 KddTO1c++LZ1mTDM7RcU3gNr2S0HdP9w/BrzaUcKXCq3ZMLEWR9X43jtSm4YAZ+1u/SPw
	 gbr8L92G/B4qePUmq2WRkFl0MnaU0VSH7Ipv504Xoj/wnvOgpkY9stPCcFZWyPtCUW/fp
	 atyYmdRsnvhonQPX5o895ZD7FX3avh6SNyvN9rTwviDrbYSuN6Wj6jN0iV4pksWh5VmkF
	 F/t1sql1QU5p/65/vkwfumoBtv5/f7zZKvw0cbOf0NijlBHYVHCZ3ANNNOMrL29Z1+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6diwxPt/WpiIAVXK9jyHzKkWOK5hCDcregGoPkKQwio=;
	b=P0AuGuEeYOELadnCoCXTssMZX/+aerZzVQzUKMQjNE2VQs7kdl7PISiHRwoMbHshTDy6
	 ZaEun4tCjkDZlvLqv29vAULTYVnk8Jusd4UDV2sVSxdpts+qh6rDTgIEjSgHranB7UBkY
	 pKP3mRoM9IEcPpYM6VDKA97jhslVDckr5L6pLsSzRWln8gsYUEC6skx9zOlwOiu45SRA9
	 WwjTqiNhM/qsvMhpTj0yz8QPmynX3oEJ0DH5+d2CyvIw+BQgy1XOkYKiFvV4aHydq5XpB
	 j09fxvulZ1Hguj1RO9kyUNSJIrNvGXuD8qiS1GSLHhQcpbwL1MSa175S60/3KQIQsxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiM94Um8;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2A960A2630
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD2A960A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiM94Um8
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso7980805f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170827; x=1796775627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6diwxPt/WpiIAVXK9jyHzKkWOK5hCDcregGoPkKQwio=;
        b=XiM94Um8F1NgL4RCX8eA073skpJnpHs916c2a6YQftmRYNWrHVuZT+MX0EM0aA3VZC
         4DUs1xzBmGUMLq80S3l6NNuT9PBuvREqnkSxquwmNGF+8DOqsOIZipGjEE/l1IyGjQMW
         /ibfe//s1ITVRk8fkhX6TPZK1MmiLQrKnESNkmVPkSZ4Ja1XkoQw+pvmNSLnYUZFRJLC
         aCTWTTzrYKAtsaTo1WCFVz9sTQQ9eWJtntdHo1S+RV2SWCAIka2tcfGqZREB85Vy1LJQ
         gOOKz+WyTxt4eyaU97lK5KuLD58GEo101yDUgdhJHlRvCA8XLGdxzXVvCpFsGr2bdeKA
         5ksw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170827; x=1796775627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6diwxPt/WpiIAVXK9jyHzKkWOK5hCDcregGoPkKQwio=;
        b=Zx9WTx5OQN9F8yNDqDg8BxPMpgIGIBYBFvwGK8+5aHB2uCxIZmRKG7DR718FOp7rHx
         kud3tPNmwWMFaQoRUfAEtp8TDkbJMZc6yPWS4WBFo7fuxmJOn4SDQ+GmPWiynX/8vv+v
         Vhi7tFImvGyPgtAwhdCNYjcqlIU+8WULYqGgmz/nQYVUjFCgZsZhG/nn1M4yfhxedAtS
         YC/BKetT4Z+Kb8CqSF7nKeDklKZZZmbblEriJzQb5NMhuWCVcdqpdFn3gotDUGMx1k77
         g0Mwydh02UbSTT+qyoRv/UtSGiB30jahbWA20p41CRlqe7OoIKtzhYx5I+Ps/UeBbkUd
         0gBQ==
X-Forwarded-Encrypted: i=1; AL+hErH6llkrlJNv1PDrKSBvj9OxzdhIYNTYxZOIw6IzRIeDzDqpyh1ThdEx4xn4P3hAfPvsXGc6h9XdRmnGP/c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZlODfjKZm0kKri/6LX4cotE1kk5y3Hvlk+jKolLIVSG/CvKYm
	9gqynnfL9w39xM1PA9O2AvxUDZnrBSqCwVraVaEY/wSKphw9F9qsZi4f
X-Gm-Gg: AZFdTZcTW0A7ccQVfT/8IcKacz2Ept63kNjHtPvg+4Gxnu4JbAlyhUGYv4InUGmtNr/
	8h2eHFDN9LRINP2+Hwu1NKgSwxHJE0hU8uekjgSzDq7WQ9zDyy3o1fcNuHyAU4BnhI2wtUZ81vI
	sfVqUaiL0H+/40LRKn3gKJz0KRA8lz2FyGNCe51jitceXEms3rhSEqJjXr/F6pzHJKIz8umZcg5
	Yn9YD4shVIPwW+GOOQ2JZD4XBmbHLJleimZdduL6FeRKLfWeiqQvMFaWrOKCmpo8vkBFD9MAGpE
	9Kp74gq6IXloH2QxLiE8ynPFjQciHVzf9KWfh2bOSFAr5FOti1n/9gcGqbBs0ouW9WZo/eUrNVU
	Zf7JUUnSfvpLT5UkBQO8z0H4qFykzhj+x4c2TWwEE6PRjJQc6/P0aUjOHsJPNyTcd5pw/nwAjpH
	gRSENKh6sQvGJiD63Ps/UAfhqcYYhDh6r24CU03twcjvsOOjbOZ2DQ2ULElwCurOF5FtAPCdMJa
	TbwDSlQhKap9C/nYllV0xeW53rE9GPXnIjPUOyNLlV1N2zCyERCPmQnQ41miXh0NMEQNDcT2Waz
	kJlnJuKLEzq36SsRWDNjAWAulsI5fAey39MV0el4m6xXIv9Wn8Vnqxb+8zKHKWYkOv9x9r+CBy4
	=
X-Received: by 2002:a5d:64c4:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4abb5fa17f2mr79774278f8f.40.1796170827142;
        Tue, 01 Dec 2026 16:20:27 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm73933670f8f.44.2026.12.01.16.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:20:25 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Nikita Travkin <nikita@trvn.ru>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for MICBIAS1
Date: Wed,  2 Dec 2026 03:20:23 +0300
Message-ID: <20261202002023.441356-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Samsung Galaxy A3 (2015) uses an external bypass capacitor on
MICBIAS1 (matching the downstream vendor devicetree). Without
qcom,micbias1-ext-cap, MICBIAS1 noise drowns out AMIC1/AMIC3 capture
(noise floor ~1850 vs ~55 with the property enabled, tested on
SM-A300F).

Enable qcom,micbias1-ext-cap on &pm8916_codec.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Changes in v2:
- Drop patches 2/3 and 3/3 (SM-A300F binding and separate DTB) per
  Nikita Travkin's review -- SM-A300F is hardware-identical to SM-A300FU
  for DT purposes and should reuse msm8916-samsung-a3u-eur.dts.
- Collect Reviewed-by from Konrad Dybcio.

v1: https://lore.kernel.org/linux-arm-msm/20261129001334.988276-1-vlwwwwww@gmail.com/

 arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
index 906d31f1ea..7c889ab7b1 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
@@ -109,6 +109,10 @@ &mdss_dsi0_out {
 	remote-endpoint = <&panel_in>;
 };
 
+&pm8916_codec {
+	qcom,micbias1-ext-cap;
+};
+
 &touchkey {
 	vcc-supply = <&reg_touch_key>;
 	vdd-supply = <&reg_key_led>;

base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
-- 
2.43.0
