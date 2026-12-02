Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206246;
	b=Y00Xb0Qx4F8m1V2/fkweS6A+ljX0juZQ3pZs7IZM7tD2/oPUgT2Dq6LV2PxefMK0ZNJF
	 i0wfs5i5tiiaNWyjDz2QGg80LtDwpPV7M8qzjfLedZYPqyAgwvwkhIVndi3DecVSt+sDK
	 SsyaQvFBCbVY9wplWa3NNgHy0PMQtMtBBfBcxsOEElm7vmV9lblxRGtEPZBF2y4oSvhcA
	 EOP/npecNgWKnhgtlAQSpbWh8VFmTeELOVFP5EhuAB9JCTyiNrBRn6ZMOzwGDnnJBoI8f
	 gr5YM1yJk/3CSWab0XG+k8a96YOgQr6K5E7/GZFv2kv0ipyIegCMquA0Qsv1PEez++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
	b=Ie1CndkxbATsLptK0uQ5qRyA2b3IfJLqV+oJtag3IsH8cgt5DFDkh1AYIaJiAVqcuNAL
	 4sDD28Cu9N7ww+NFiqROD/jvPspHqRCaHrXy8mu/yFMxr98Yuwat8Wc4x+l8u4N+ZhZ65
	 4oVa2oC9fbF4EP3Saqpt/KbiIa+3bG+ShoJCGoa/2WQxVN2xfpfEwY6N2nmIAvEnkqhsg
	 Z7JDOcFtNKSuscx2Xi00WVRPaaVu+wCbIoIl1mS7p2AfuCecsBNH9glNUgCf7WtEGEQi/
	 2b99Q8sNX27YxwusPYGpI59h6mJC5qF/GW5xLKqRqVz9iSmSKiLIXDVwZXil4hSaVPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZZH4y+Q;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8238B606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8238B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZZH4y+Q
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so117596595e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206245; x=1796811045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
        b=OZZH4y+Qx/o+ERV4xBuVU3nxYJyAgX9j4v6dTadhN8vgtrpBNHBOztgxXx2E24WxHy
         1VMNZHqKBQxnVYlbKmrt1CubksBHwZ3u1rE0kV1M++0dlI6fnVAnCYU4mQDK/PyxOdLd
         D2Mw1l7k+8C6GoJ8vANt928lrkqvd4TinEG3GpV6F7ErycePWDdNDgrZw0nHJiYENt8H
         dQxFcZwYmZn9vj6nEPVXlxelfSFTcok9Weo7+mTwf1hMuPcxC4EwZfBa5lWZ0805T9s+
         x7++ICMgtStzrBP6swNTkj9npwe1rCePT40HtfGFtCUlmgCz0dnnFQVFP1RLzgEBHPDx
         Vz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206245; x=1796811045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
        b=XvJGW/Z3eASrkKqaNWkN4EScNJhHocgOUY+ghkaDejgn1qSAktsj64F10JGGMWsQJd
         V5iSZ5+boefgRPtbAqw8pYuA367ifqZIFzEV73Eu55W3FBOJRKqejO2n5Ube3tIvCNAg
         WkBlsqqDu6NCOnJ6JnvPo6x201/GQrvnV6NEXkUTBIHFRPPTwFIK07bbn8msURA6Aq25
         puowv132Tfo0uOH4liWoDamh9v/I9yRY7zeVO5i2/9Y4vXjhE3sL7NL6fdb2Hq1X1Jfu
         zQaMVCfhbhZgTrsnDv2btrSehkkGOA/znh39Y8H0iMS9hCjtYFX19qdSevuwXRyyF7Q6
         xUDw==
X-Forwarded-Encrypted: i=1; AL+hErHAAGIbV/8MGDNOPN0znvdxIVeqEEEjl1g21HE9tSKC0NRLDLfchI92ouBTkwqYZS8p3nhaQrqIYWlojCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DM4Yk+T+tDoXgay6tVb4Chde/UoaTI5Bz2VJiL2f0L8A0iQhJ
	c4qAIOUV486eSFws4y8csNhZDTnTOnDalpvE2banB+mLtkQtFoQ3NqyC
X-Gm-Gg: AZFdTZcPeqzh8Wd1lDFUUTgPbTrSmQux+cXrJBs6HmN1nu+WgpqSef3Nl9BffRRNZrj
	39NxbspAlPcgXQWwS6CCpx4oLk/dZikkiWf5Arxe+WqXuq/aC7/J3J07qtvgX1+SRUJIyMFcSD1
	7VZ9mQEA1w1aqxcDOYTsbyJcb24wXUzPVQAQ6uAPm1MB787VrcBZV/+UFLM4zajRB8sCSPVyxOb
	F6hEA5zn/aFRNKna5D34IMI7wiv9HNl9plAoHOqWr/ap5P4JywAZnrDZ5uCqnBpqRr9OFioQUNL
	5RKEvnHDDkhhE9iknpPrKaVnMsYBoUV7BtWDBsrXnfKp+whW6xWB9B2m+hWbV3ZI6bpdfHfkYaq
	s/Tf+UXqSo0KY3YQgiNraytJMSo9Gn3fNya4vpBtvWj5K22k8QQoCWEm/1t2ZTeGJPd2qaeKYQy
	le/tqrmRMdAnvHaG26vDDWMDZ7e9+WPNALUpl67Kxho4fWNMZEakRjaxnsGQh4yo2u+higwcxVN
	Ae7VLuXJlzny5AQNtPWphU/Yq+RkzfIwF5pMJaBcgD956dh4DsboYiZ5nlDeM+bS8sM69F/B1Gq
	fnzeiSX/WPDxUNvQ1NBec98vB1I3z/Yx0gOHgColrEj2IA==
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bb8880f25cmr726583725e9.11.1796206244892;
        Wed, 02 Dec 2026 02:10:44 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:43 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 22/35] arm64: dts: amlogic: a1: add crypto node
Date: Wed,  2 Dec 2026 11:10:23 +0100
Message-ID: <20261202101036.116145-2-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This patch adds a crypto node declaration. With the
Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
index 6f6a6145cba1..396260b7b398 100644
--- a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
@@ -686,6 +686,14 @@ sd_emmc: mmc@10000 {
 				assigned-clocks = <&clkc_periphs CLKID_SD_EMMC>;
 				assigned-clock-rates = <24000000>;
 			};
+
+			crypto: crypto@6000 {
+				compatible = "amlogic,a1-crypto";
+				reg = <0x0 0x6000 0x0 0x48>;
+				interrupts = <GIC_SPI 120 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clk81>;
+				power-domains = <&pwrc PWRC_DMA_ID>;
+			};
 		};
 
 		usb: usb@fe004400 {
@@ -767,4 +775,10 @@ xtal: xtal-clk {
 		clock-output-names = "xtal";
 		#clock-cells = <0>;
 	};
+
+	clk81: clk81 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <64000000>;
+	};
 };
-- 
2.47.3

