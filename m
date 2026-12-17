Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538375;
	b=PWl/EO1uj2qP7+/Nor/fFBEthR0cmzvYSrErjtEWJD8W1TQrKLydcjnzUMUnebDvlmWs
	 IQo9s92gNi8rZmoD2pusLo4Fbeo4zStCB0Lo0wUGc+BwD1r+hSEh/opg+USn2b3CpnUpC
	 VfpD2PWYlOmVrYkiyacueBjRMVNQGVsWsrqyLXDDqUKW1LLTk4tNTFKsAGGJzqhI8W2/b
	 6lxWApUfN8gmub+dfoGRACocNlgMcyKb6/2pbZ+2AbGCDdJBZvN3HiJlEKbx5ZgosQ0Yc
	 Ro7hPkhtYOawrhYggnyFQCdOj9NJPwtdG4EhhxFsrcGo2ds8bx034GMUFB8LQkK1ZNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
	b=QVtIlGFSgO2H3gHvgQ5ZSX9L+/8+IYiRr3EWopzYFzvjRoQc0TCG4uoz5bsU5SMFi3en
	 N3AA1KtziiJWsgJCGoeK4oG12j7+AFKP9kSDHRPrU/ebxkbmR1YOR/dwFvVKPNxVh8MJm
	 9IJmS/97GSDownW5UY1u/+EG/B6yXNCYTGdaPv1RNqirWFafTdw3Y6mQF3mDtsJ37SoOB
	 JtYQt4Qb/fek2gPw18OuauYV05FF89T5lQIAXerzhHKmbgBc/ZPixVaRsrDw/QA2dyWCT
	 jtSys5CCuB+nbnKUo3KnYFO1I3EQjLqhNfIl1ByUl7L/Iztdf6GqhSAumrfc2Sea9zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="MO/0g5MB";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30831606A6AA
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30831606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MO/0g5MB
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so12113845e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538374; x=1798143174; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
        b=MO/0g5MBdWW+2mHZGylTuEk+b2Vp1NMUOiKSFjv5jUV8oVBUaL07LQWhoxUX8Ik8cI
         0J+PupTmkV7PbicTqGZYR/v3/vuy+btKEiRQ7E4RSmMBQjbLfr+vQqn7HpY0vWVIa/6K
         XK6J5sIROOjZGlTH32qyBJ4S5QN9EMsU63tfbY8TVJEbTsuqTXprQMUm8otxSttwNI3+
         +CX6mgdJTl0MKg3HMIuoNtzM19Q3KqAZnuLbfsn3Ii+B56pQrByDz9VuoogO4eV/cs9/
         rb9xxpleN8YbjC3BhXmKD+r8ssO5NPYIdWqa2+AzjdSsqp/ihZGYch2o1dwV7I9ggsGT
         5b5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538374; x=1798143174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
        b=S+Jhz56TZf+ROynKxTpgHDBF2ZWBsPSgyWTjAXZKBzh1sqjM+Yh5OnsukHa5avUBG8
         TYWZ5FLWcXdtHmceUh2qllkpqcPtAJmvblcWZAtCgSxPgoKPS4D5CxsemP57GgE32Q/r
         sGgr5D6ngHuxY3n6DQkRe4rImpKM7hNEl5fJ287zRCL8rHov5VUicICpu7Nc71CVIowe
         Knpd4+UQvgs/UTBE14MKJrjpXKQOh4GoQpubCK5+Nq51TQmfptn9jtvX+3vwXT6IGQOk
         qa8yMP4KV23BCq0G5FmLygacAy8eYdNXI8ogj0iHz3nqtq3AN81IN3E8ZPdqEQ0IcBvU
         V2LA==
X-Forwarded-Encrypted: i=1; AL+hErHdJQGssrN9b1ZtSH1nCjzcGkb5eOCNLEzJ80cbuoM742AWknEeIAWcsa7KjvuQwxdKE8ntGw2n27OtA2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/vWCN4POq8NAggaRiFmtzxnr8mZAe9WLa665og+GHLGS6iA+u
	nThyW4qiKQXjio54HyqgqRQeoBd0cxn7ymtTfejSWZYcvKtu2GTj9FUvlJI+kfsGN0s=
X-Gm-Gg: AZFdTZdyIeHqibSHEeIm4xlyi0JUbjqxaUaMBUNh1aEdNp2AYn0bzIaHGAISvQi/lb0
	NL6DLxHMr24DG2THG/jRiGsE44bYs17hOBVxAtbGJ2Zoj2MqjUau+GF+KGn9nz6Ub/VhXeCYb5W
	k87PwVEd1DRysBk4faTnkTkZf5Gs8KNYowL3+8yFUuKDMLijMPVxM++KiXirk6KS3lu/g2vkrN0
	rtg10PS3fDoO1Yz+ajZpIYLylXClKVq+pzP0DyZcQfCuZwZN5TEoDTv6Qf1dauWhHs3sVBcDNeC
	Fq8LQh8AV5FsvVTVirQF8kjvhva0LJ7cq2jbcXWZW+j9fcCJ1SPcctZbMbiVdCZdF9yj0lILlha
	gc3TiTauZ0Yw5p/vR2S3nEY3Wgv0JJa68F4HSrYethL65nS/pXveL2C8QrQW/GdRjsqB4Vv9NrT
	+rrBxkHlahR2OtVlCW3qGICPThu7MLxwLyIJ1J2q2Ct0+TaMWAaTQuy7wYrjB1inHl/La+0EyW5
	GTrm3UfR10g4N4/ms3rgjH9uUZbD4d7tx172UUzsPWAvlhAL+MynTGhxIhY/wYGwSovYQwhiRT0
	CpwGpNcpttIahtzwQE0RrD+ojeovantrYObQfFmH0HeSfWRCGiiOcdql934YI/e/nj+v1w==
X-Received: by 2002:a05:600c:37c8:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bd9e0cee8dmr61810835e9.24.1797538373761;
        Thu, 17 Dec 2026 12:12:53 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm10575225e9.2.2026.12.17.12.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:52 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 21:12:44 +0100
Subject: [PATCH 3/3] arm64: dts: allwinner: cubie a7a: add SPI-NOR support
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-a733-dma-spi-v1-3-6c4db198b44e@baylibre.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=NODlL5H3bBuwkwyBn7qDOE7U4irrVbIPdwgUFQCAt+E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTva3fl5ieegoLOkR+KH5O+edmdPncj3RjEs7LX1zT
 qDkZ8bWjlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEzE4hDDP8U3DPlagQX1x5sY
 Vt/wym2eNnEx944UplbHe1ev7D7zdSbD/8IQ5eW9M3fYLZVr+P6oX+aFgMBnD62qVE3leX9F6g9
 f5QUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

spi0 is wired to a nor flash on the PC pins.

Enable the bus and describe the flash.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index d3f2709d6de2..4584146f313e 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -372,6 +372,21 @@ &rtc {
 	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
 };
 
+&spi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&spi0_pins>, <&spi0_cs0_pins>;
+	status = "okay";
+
+	flash@0 {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <40000000>;
+		vcc-supply = <&reg_cldo5>;
+	};
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;

-- 
2.53.0

