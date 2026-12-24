Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084763;
	b=Pab2fZ9DS4VHUWcLsNz0XC+a/GiE1xHbDCKYg8QvEaQuiAfzTyEXheMjYogQSnQGjRxE
	 hk8ayMeJs2y6JKymMLrHktbqcmCX0v4t0t11jhX6jl4GaIug7lkFej46ShMBdm7mmYKqR
	 4r5uvw4iNcGNHK75pNk5Dwgo8MKAaMIWrr9PfiuaARIJssfuis+XtfK1x4SQXrUTeSAFX
	 UPdjk27MUNcIAI9cq5L9nVfGwSzI9TT/ne5uYqANJAWmpgJZKy5ainACVczegTkQxFhu/
	 0WSo5jssI4pzHwpnvjnvXfKGiNogI5gu1dvmDJFBp55yrwNggL9rjh4BpWTFh0/QuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nuSA5UL41dzoC7gPAH3DyIZ4cCslk2yKWgu9grmaAV0=;
	b=lSWGZAl/rlwFXxzWNQDGA/B32HD7d52qcXcWjk0oBAsoEASUPqS4/QbcdK64j0IHipHy
	 JnxPnM1iha7EfPfP3kl9jMgtV/0k9spc82eNGE88Kz/SesUM0aB/u7QabCiUu66489Ani
	 wMlNrdTEygBgZ84INyUiRwNbUc0sZ6cduh2uyflscHF69eOeQnX3cZvD8Ym3qSXznJAnu
	 uGRh3UjgvmIdASmg198gcKSz4xIniYcEPDQqkd+XSkJTngTv9WT7u6dYl8//yvhnxVRNA
	 dgmTQGuDksLtHjshd/uO2oA5OicQ2eg444t4opn3nY+vlex7V5qZk42VaFOudMLYtgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sgEe/BL2";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46380606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46380606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgEe/BL2
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so1118518a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798084763; x=1798689563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nuSA5UL41dzoC7gPAH3DyIZ4cCslk2yKWgu9grmaAV0=;
        b=sgEe/BL2SEUKaZ3EYn0gcGj/4uEZ5hliWGiUq3so25oVmOb9PbuU28bReKKmd74XA6
         J4bCzbi9Pwi5qJnJ5Q/tggHlil3/ubFNusbNgmEdmBaP2XKr5lMYwXpooX/PtlbtYvAf
         gZ9DF6OzKEWBPsHd8V67fUockfxvEl3ycuQPr/i20qIB+T0/DuggRPoEkf7h5HWqhrp4
         HGealdj3el1DlBuFXpbCoDd6qU0ddtE1Wo8EYEdD/S6yQhM4NxDnXorgOO03dcuWwjZ5
         z6mGk+0NfuLaKTNHXVF7g5K6BnV8t4JWw8RFhE9ztaHPKHgmLG/2nacZO+++ehQy9yC5
         8zHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084763; x=1798689563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuSA5UL41dzoC7gPAH3DyIZ4cCslk2yKWgu9grmaAV0=;
        b=a75rbHc4RynqO0w0harIc7QOpQ4wMIzmA7m1MGo9O0cjv283AArMfPLEraqSpzY45n
         ZYT0QOwM35IRTNSUaRwGbfvWYhvhIXX9Zob4YyPlfW5ZjKpYIdVtBPeC8Wwl49/1rw34
         40MtU2ZFuthESoy38W9z2yJYmt0feXl+05M5vzgOJYpK/xoKI6k/qOC27l/OaqISg9Nj
         rBkrQHil/S7H+T/Xhgx07C/DrVNc5it/ihLFsBDhebuXMeOrqs6LTRSd1WZLDHJY66Xo
         DEsxk0nVGNtTK2lAsriyNfzy8JDz65shL90OciZumscaCjUZB7Bxlq21bSW5fi2rzc/D
         8TQg==
X-Forwarded-Encrypted: i=1; AL+hErEM/BnkUB/1LmndtWERwk6xEMLtAsGM+yMR5cFV8gKuY1uEKgrMnau0zH8i67E+5bx2yVG+0LfawM8NHpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjaKre387U76i7Mh38iFv4+yShb4zUnStGSzaWXFovbvIP6lpX
	wEiEOn3HItk5fDA8DvmWf0m4rmQzLJ1diUreTfihtkNR6lApPjyecc08
X-Gm-Gg: AZFdTZdjDz5SvATWZJiItEIioNtL35lD97zkKrEoEffplzO7+YkbPjuXTvqz92S59v1
	hQXNzdLewKP5EqkCY7eNUdeqVhoKqZs8+4ErzKiI4FcY/QjNbqH5qcp7rUVNElvcmN0xN+0q1UI
	5JNbq0Msgx44+JBv33/bk5sPdrVAPYuDusbdLBN9r1h7fn5U9RH5CkxCTz1bUtHo2y6v+7flPbe
	svxit/b84ogVQnP5ZKHlGU6M/OsnJ1YnY4exctE8tm1XkWkiRvH5ql+lQB6bVVCv8gRvtpjRvu7
	P/tHL1kDSKaMEOGHpxVsfAAeKesjlTOzcdszuC3pkVA1VRtZP41UUaUnlLq+mi6MJNGdzcqwWMD
	pWIEmaZTvL1m/MyoecvhjBrY1rlkGBSu8Babr2B11Wo2MPMiVtIspkKhs9BEnHxPOmA1NSQ3r4e
	gqwSyhvt4LwIuRB3QL9EA9aS3wk8zbnryruFipDmojAX8AlkmzPITMB9ZPBPUGvKtw2PQdYjJ3a
	sZWUGwmUcmV9nHf7QxegIz1hUMROD1appsRHB1Eh9zHJDoMU1pUjYrFJtqg4HlWhydA7z94rvpY
	V5w6KuxpK9KlPp7pXYh4b3fdD02ony+Qz39Sr0jiRPmblobl228UZBU/wvPJD07KMSkjfQ7it64
	Yq0TXQ0S212AQnYtxMskVQ67uzq0s9e9UqcuwN3ciFEtBozS7bzu0048kXonEe/Q1qiGqNpOcj2
	9AujmsWtolIb5t
X-Received: by 2002:a17:90b:4b89:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3bbbb4a139dmr6561198a91.16.1798084762550;
        Wed, 23 Dec 2026 19:59:22 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm16684990a91.2.2026.12.23.19.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:59:22 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: msm8916-ufi: Enable GPU
Date: Thu, 24 Dec 2026 11:58:51 +0800
Message-ID: <20261224035858.3782329-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The GPU got disabled by default because hardly anything uses it without a
display, and because the driver only bound it together with MDSS.  The
latter isn't true anymore with msm.separate_gpu_kms=1, and these sticks
can work with Mesa to run OpenCL/OpenGL.

Tested on UZ801 v3.0.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi b/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
index 5719933fa8e0..1224235ab5e3 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
@@ -83,6 +83,10 @@ &gcc {
 	clocks = <&xo_board>, <&sleep_clk>, <0>, <0>, <0>, <0>, <0>;
 };
 
+&gpu {
+	status = "okay";
+};
+
 &mba_mem {
 	status = "okay";
 };

base-commit: 457855803966543b2fa0d6407e87df50820ec572
-- 
2.53.0

