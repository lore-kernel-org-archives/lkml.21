Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286301;
	b=SssEKIXXTWf7yt2zhUGtq3Xv+xRFrHGnD0E4ZU6Y6c5CDj7C8eicGTSF1ZZInhldCSxK
	 9CjBjiBou3eUwCb3h6LdEbgxKHp5LZFjrXM8l2JyJMh2std/plp+HbRSayRNYi+16QT1D
	 yMFpUGdQIXgHfz6+L6px0VnrUvIhKeoKjVJJO1f9uU/voa7NwVAeu05uzRCFaSJWH3iOk
	 FG+SbuJUD81TAqFK1bHLTgmnCFqG+tA2XFUYecVi1gQWWHhO+21Oqbvm6YS8OmIEc6cqk
	 G7HK190roPBLELGNeIRghRJhjQEnfBfgLH+vYubw/KRCL+rnVu27zkMGwkrGvNJzaVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
	b=F4ZItX51P6aVFi9v3Bwkjc1POe+mgn3Ei3VnNNs5OTXDwjC8wljipPHIa6v97LzmM5U8
	 mTI1Wkp+yU+0ExDOnIhrJhA0UGmJbnS/JIUH9NoVYxbhvWdWzp+ZXXxad3YMLmVp4Vpef
	 JxD/9wuowQ69lHLVEKBMcAYF5qW5uLXT+REzoApquPW9tm5hCyNK4cu+wpNDR+rw1K5KA
	 tf2UJqIARO80aepv5FI6w5obK33XzopLNZ8ppbDkIOqJtHOXqGe/sbgOeruGMe93RhwKv
	 72NXSJUrXJ7pyddZzdZFaW6ogzyMGp24Yj85MYhXUHj0Gz/dU2rDvMKSHGduwBe3RkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiDKPCf9;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61ED606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiDKPCf9
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so161442c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797286300; x=1797891100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
        b=yiDKPCf9yt/mLitX+7+g5zp6x7p2UOdHIjyA0l06iNDPanLLdXqy+gJ8ATIYvbsDIC
         vefehiIhK0t1mXIF12ypL6X0EPuqIFo2jOvcA87JU1RiCfLK1mbSQlu/yAjL2XOsqMXk
         DlH4ak/Q/wmCMB+RM9gQu5BEFS8zI2FgFOsL7ZCnyWMaXR3F/6jSuxqLUmSsB0OEIiKH
         auBRiwszEzGJ1ow40n4S0cyhHa4yPmWBBYR4Ty2vlFfSZLhiziSTMoJ6gvqOL19B9Kle
         CoAS/ZtjJXeeKXyde6O2ijqwFUZDb/BDvvyM/0s1E+mGtP4SqmGjWLCHpxna9RsBfnVS
         BoDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286300; x=1797891100;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
        b=TygynVHepHD+ynrgwIhQ2jepcB7XDFn0yYAKEUU/gqB2Tw2YJekdmXyeiRnsInQzjn
         Eojxdsb4G9dwWysU9QDqi/hpbm0nQRrt/k3SZNWrK+RhwPTrvek3ka2CucWB/4CvUxeX
         Uu+JUQnH3CbzOZaMM+GNDS3fMVzGKrnRpYxYLQidt2AgGtc1BDtFpzrybKdm2DXJMO8r
         YaH6O2j1dAndxka9nh1lvh9y7ZPlwGE4mJvMTFVWgqkeuB93sYBHU5SahKh2eHilVt8E
         vH0KR3oILq886aZAR3yqJtuy54ts7aLIC65EIaA1pAvtQxs2qWzWJKGlswizWk7tSW1o
         GfOA==
X-Forwarded-Encrypted: i=1; AL+hErGvcBmcfiu4EXdH1Sz459RGcoIo/QAwW6O3GynkXl/n4YRMo3SZl6iyH+hpsrDv9CZjqGsfh7+c8UPE/kI=@vger.kernel.org
X-Gm-Message-State: APuU4Z889ubc0IEtsyKyShWcRpGMMt9/18KO+9PElIdrTvbbMqjum6+6
	Pu+nEa1ziPAEIWuQpS2LYDOd+cVpaKYVjfCzmUaC7s3mtOtyO5Scse+t
X-Gm-Gg: AZFdTZeRvxGXhY03WkX0taMlo9m+LBcdlcwuRFHyYMtMevS65Ss7Jr11J/ZjaH8btO0
	VFO/bg6j/HLSQbtvjEUtRlnKP9ADxOgJzbYazays9L2e9dwkrdK1p8ic1sE0akozd39eakwYpKt
	GHKF+2s3qG7ZX8u0yVHBROBvVYgoKkd72mdHbKd9FdmrzauTX7GM4ZNMYD3gbzticN4OJMJ61T3
	vrjyNydW6yZcqTxbGLFQrdJDBUMIF2A2/5OlmpuQllvvITj7t9npzQ/1RlBPcpfqQKcs04Gx3zP
	eC9DLfZWTW1ccbDh27HynBN3U++DHFTlnm8Fw9tDhT+gvHCvDnN3AuI92lzzXnm69iInL1XZg06
	7FqOPBkHx+qtMCASsYrAb9dAe1WpA7dVQPyUnOCqsrP//hXQRgxYYnbOFMiXSZsN+gMZHvW3+l7
	ASfzAd67wuO3yQI0NL67F9F0J9vFuestNVWWp0Vgy1eBBnuskhwpAGsbYZ3RIBdqMl28itAUinM
	KDPMl5Ie+D7hN4RFtywxENrAtOq185u19cPjyBla4eQmgknabVaHL5vN3B2V6i81q2J4h1dSdLN
	jVudm5WBMW8Z1LwK/X1SdnlaMbIZjFG3Oy41fzpXhxd3bMUSLFSSQHRB3hNuQKSnI7Vbq86vR8k
	oSbydkS3E5Q1U6Lhc4J/lHA==
X-Received: by 2002:a05:701b:465f:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b62529ee36mr5553551c88.19.1797286299802;
        Mon, 14 Dec 2026 14:11:39 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm27162302c88.2.2026.12.14.14.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:11:39 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: allwinner: sun60i-a733: Add watchdog node
Date: Mon, 14 Dec 2026 19:11:38 -0300
Message-ID: <20261214221138.17409-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the watchdog at 0x02050000. The address and interrupt (SPI 106) come
from the vendor BSP device tree. The vendor driver programs this block
with the same register layout as the A523 watchdog (control 0x0c, config
0x10, mode 0x14, key 0x16aa), so the A523 compatible is the fallback.

Tested on a Radxa Cubie A7A: systemd's runtime watchdog drives it, the
board keeps running while the watchdog is pinged with a 10 s timeout,
and it resets 9-10 s after the pings stop.

Signed-off-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
---
The compatible was added to the binding by Nguyen Minh Tien's patch,
applied by Guenter Roeck for the watchdog tree:
https://lore.kernel.org/r/20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog
Without it, dtbs_check reports the compatible as undocumented; with it
applied locally, dtbs_check shows no warning for this node.

The same node (address, interrupt, clocks) is in the A733 dtsi of
Alastair's U-Boot series, so Cc'ing him in case he planned to post it.

Tested on v7.4-rc6 + sunxi/for-next (c9700803), with the A733 series
this board needs. Patch based on sunxi/dt-for-7.5.

 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e22223797..1bb30bd6d 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -214,6 +214,15 @@ ccu: clock-controller@2002000 {
 			#reset-cells = <1>;
 		};
 
+		wdt: watchdog@2050000 {
+			compatible = "allwinner,sun60i-a733-wdt",
+				     "allwinner,sun55i-a523-wdt";
+			reg = <0x02050000 0x20>;
+			interrupts = <GIC_SPI 106 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&hosc>, <&rtc CLK_OSC32K>;
+			clock-names = "hosc", "losc";
+		};
+
 		uart0: serial@2500000 {
 			compatible = "allwinner,sun60i-a733-uart",
 				     "snps,dw-apb-uart";

base-commit: 2f8e02bf2c902f1cd995dbd770c6c13ee8e65349
-- 
2.54.1

