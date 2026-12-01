Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160952;
	b=UEpuFkje9m4QH+6nenUiJyaUf7XzR+q1MER3ZoCmeMmr4xX4dJD9XhpVtFPxf4GExJU/
	 ZGYPU2V5FQu+E4e3sdbqtJi0hAUClJUU0mVIjcHDfySujNy/qZcklci8Roj4K+NxmklPU
	 67S0+NQSezt3fB9FkijISDvA6k4ODbJBHiGGDvvMSKhxDpiLZIVli92B3hbGKId+BYROC
	 btH/Tg2iQcjc8npmDDxmJu+RbWmI9leYa52u5euXhgn9MUnl4VxaZYgj1FFu5PS3Z9oy1
	 KtMo3YU/scqPG0vtF0QAqD0JUF7bTMZzQr+U+BhBuyq29QT5/QvuXh/1FRaQGeFt+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qRFfwssdFQgrXx0bio5zNapF7Y+vBNfzHMKwLFW3frU=;
	b=y4e0dfTa/HsEqFWE38ASluNkUywH4hGfCBgVfLAEXW4i8miUjXxIMY+I4yzw6iSIKuOT
	 d05m3bG7Rw44T9EB2hvqvKvYj+rYzufgoXrDeFxGPwKA3jelxVu44LJyvWBefPkfAkQlI
	 /w76R7cWAJyBsELB6paHL48ZLaQKCErKSNpt7pm+47EUPnhqlmrdwIlsyt3/2nSOoB3nb
	 FaiPgLj+1d5CSQSyLIMV5+hd8iA78VXd4Jn+Ky37tBbHeKKIeCF49USxSX5sBtKDPZ2B9
	 ZIIIGldkW9YxQF1hJ18AOAG+Mi1XcEUXZzlvlV3aMZBTAtU4DLvjZVOx055IXwPAeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfTsDGov;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E33C606A693
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E33C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfTsDGov
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so99573565e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160951; x=1796765751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qRFfwssdFQgrXx0bio5zNapF7Y+vBNfzHMKwLFW3frU=;
        b=KfTsDGovsz67SikzahtcsIv/yGFeEZPOht/ECuhJXLWxGVN8194UJ4mRRlJly3PeMN
         eNojSdBbIRUh31gS+1RDCNz+2RSnyKtLLX6Kx/NREx5kjf13e/1PFZN7kVfERde41O3q
         K4IHWge+KDLDXoN0e5LjbmZyByo737M8G0kYm/vc8asYpTxA7bAmJF2OMvbt+nzIDjQI
         hNvCz7ACpqiYiKShSeBWfMPK3NwQ6VV0VgKDQli/KOyfLRxQ42ZotXSNmEYC1kt8tfy6
         uShCcGFXlYETjlWuV60jzMn4BX/MxKukH3AHdFbU3zKOFyOeXXwwk7Lezc0dOcEb9HeN
         t/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160951; x=1796765751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qRFfwssdFQgrXx0bio5zNapF7Y+vBNfzHMKwLFW3frU=;
        b=FB84sWQatxM2jKxDtCtocQFc8ma9ZZ9w2vXhM6jOxx11KygN99YZjrnNy5Km77VjLd
         OZZDYQ1QCZ/owq9679v2N2tWDMKwnSsbI30AXAfv9qCxseRkZWr28ERr1rIaT0JSgj0A
         8mUnFBYDO06GGad7bzs3Djze0TIaCBrIGZq6TTwAVpaS1E7SI5BsmDp9AtPKIrPc0LrJ
         feRxH3UKaeLokouheOP2zNqhJ1G5X73HRRWknOe1vApnOXcB4YYjRi0T+yR9sYv77BSB
         7E80uUjgAGDQYmgFhZW1aLM5dzIpvRz2dtK0S5ChWTUAWb6+DDiNRk+taSP0qRa64v0w
         ia/A==
X-Forwarded-Encrypted: i=1; AL+hErG/0vCBqDfp+Rk4Ml2WLyPzbJOs7rMVb2ojXFUJAffeq4TiPcadX5/6mLNpWXeFZ+cmREctDaa67d28LM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vHBHMzmckXBsiFpILJntPYWPga7TZM1op3GLfQDhEFhO1zc3+
	IO6zt+rz9OungW22VS1ZhYUSnlTloAM9uTCBkSlc4OYUy2lO06hIsTEQ
X-Gm-Gg: AZFdTZf5YnTF2bh9Sp7OpZ+bZ+EO3bEl3xqjYHSP2ilfkxMzveWrf/U1M9ec+P8pBvX
	XcsxXgUVA2EYyTN2NXX72OgQP1wU7lpN3SBE5C0R3ss240lt9ysav80pQxepbUTne44399XjmY3
	wdtTPMoiP0nd4xYELHvv3zOIQJGETE3FDjDyyj2/8PzLhDx8aM8/a46obGLYnxyxkikyNfdsfwD
	KH8DyuYA7uhJDBQd6+cGGVkHFTEGsMLdRxSAY7Mg8RU3ltpsfG1yHYXJFnBKc4F7gEg0imVMXAv
	vo6gQVxDVUzDGGLNspcQh8zL53AfKoFZopfUUVQJHyaG6lr94QOT0TmGknJ/f/qBJR2WpfZ4e9+
	89it0zJ4uWskaF6nhD4IEWg4hAs9X+p8/n+7/U0TuBYRbNq8E/h09CeFdOJZT55706V+tz/Y3QB
	3NUj1LKxAlXQLh2YzNUNHpIcHAlGLfhEQ/5ZZk0Ijih72mgmRNpvHGXceZtzN25blzpCyPG4NaQ
	BQdLPLyqSqVAl/A5sWtQ9uPFoCNARxR0JqQIS0rTwUNyGeXTmF0s79F5s/UhbQ1JGmyDL3VLsiH
	Y3voOrpVH9ARL6//W8LoYqgatIsKsJ9fV7RSbcKfw3MBgHfZA0++KZIBlE1CRdNKNbhGjhM9Xmh
	nk4OefUV5qhoh0QNXsqWJNIahTfd0KPQ+f1QbakA0Lgl/MaznEqOi3vI41HXLrEWivVrdiKcbMn
	QDvu8R54c+yHaTi9jzXuMgISHBvEhE4mLF
X-Received: by 2002:a05:600c:46d0:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bb88817eb2mr785597065e9.19.1796160950880;
        Tue, 01 Dec 2026 13:35:50 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:50 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Tue,  1 Dec 2026 22:34:18 +0100
Message-ID: <20261201213534.343361-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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

Add the CPU speed bin, ring oscillator, initial voltage, and target
quotient fuse cells used by the CPU OPP table and APSS CPRv4 driver.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 81 +++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 89ea74ec6d13..3859c54b5ee4 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -328,6 +328,87 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248 {
+				reg = <0x248 0x2>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.56.1

