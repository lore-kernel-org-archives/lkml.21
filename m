Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712363;
	b=d5IX9qOR2zjWWRxaiFJsq/KYJN9ML6lmhYdAcJ7tPYhQYMHRhzbolVvHMXhXkcJ4ZeGm
	 wf3l21z3LRVdh61uPmOzWL1YDT75ZD5cUiVGaFt5w8cWrrL1yHGyYMNGa3FlDaLf6rpzm
	 Sz+xQwzDOBvaBcpVjCevjDu8LD22rMU4I4YN1qYrFQTyXo74MFbpG0rEi4lba0Ne2rI9P
	 dlY45ItQ0cSuM6FNXPHwICxoffRqH6uI4JdyFgwNYL1m+JDjD12BvSdRgifv+7yKroCPD
	 Tsi/yuBQbg9ZTnF2yF0hac/GB7f0rcj4Phe+6P7i3LoiReImyCmU6tbNnt1J9YoQyFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
	b=BqGtMPoNhy3M5IGe459i68NKAsYusEonrMNjd1EFW7BGOiY6W4oIRC5pI/YRVABuKcL+
	 j9nI34v0zHSsDJFRYT1hceHwWszzD59gZNmr8WNXMpTBN9zjkIQ1Y61wLpRTXRwFPZIX3
	 dBig7L/mw91anrT8sNAlDdEsF6BHute0cW3j4zo96ZZfLk6DZbkBOxJLR5Q7reHwIZwfY
	 KGh9RHd3R0SJ23kHdHbrh46+hIqzLrhny1tj3jgUAjIqkneaXVXIMa+RTETA3OBlQWaCK
	 suIFcPU5RW4trPvmK9BBf7sGJlcnukOstdcPFR+DeAGKtnzl74Itx3/Uxp45OIlftjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhImXaNH;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F556606A339
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F556606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhImXaNH
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so28101385e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712362; x=1798317162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
        b=OhImXaNHxBSpWafQfVAtu/azwrhNhuvTudea3iokRfhjwnlR4WBRzo+0sNK/QVxNh7
         Rys7zrz3GnCgmEq4aDUEJ/v/qLIu7il/Nx24fO4Z1lkXOjuZJeINCRVTr/QptIbbGId6
         MyVmSpMSE9JnESRQ+4Hc97YPPI+9vxwUIXTPpif5OZW7dKcDPEVxG3EG/9mFEP1YUaSq
         JdDBU4hZcFjKTJlwkSyqfp0i7daAXcFu5wcTDyo7ttgcgoQOY5h4Sd+3xq5XOWws0wAk
         P8ab9QsBFQcZw92WVh6v/yt/joM5Ys/1tELIt+Bw+Qmo9EyGlxi9e2zOkxZd9hRupCOP
         qEbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712362; x=1798317162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
        b=PQu0ZIQKI+JFUQO/6F3L7emMk8LwnEbBllreIJYcuby9Ge4lr+u70jXU4DZpyz8YPI
         xdQRoaUy3jfZoRxXFH6VK1dhM2stoM/avw96SqYkzKXLlIg+cqItFkpF49hfogHx97uZ
         JLF6AW7rH8J7JR+NzU1GDi23MmocdMatX6Ry+CrCzmSmkLmVlDWXf6ikfV4gdMEOdmI9
         sdd+WsRQCgI3Vd39gZgzGnA4VC1GGYX8yFXk/LX3D+jcfXCas56+NcobqwlgKh+9PROu
         yIcIKha+ESYncKZQiiobUvl3+KtBUGnonIu70nIh5RHxkspgrlQ2IfmN45FjIdJ6xP+3
         NXoQ==
X-Forwarded-Encrypted: i=1; AL+hErGf454G+tcIOIGLVhzdB/iDZcMKWs6zk8X0LTEbe163RYisgswuelONVEEyHNuiWurnNjQ3bcjraE0pZvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRpgvFAFobj1zz1IWeRXWiher0W1zvNKiC4/MZYBhZE5I5lmAz
	9G6CbVQP9Ib3+zwgIgsGEAkBlgThrLDWONAvG6qNTWyOO9D8guF83+3k
X-Gm-Gg: AZFdTZe+OWM06xrFNt12G4nnj38R4rUiIwMUwlLZ5N8SPvbf/H83iZ71l0lJnZ7Qaxi
	6u82fTorcwhxNI4Ds3+pZ92guWZia2PT5F5spR7pGJrJKkApLI7LBvElNQRiw6PLLTOPk/KDI6J
	5Jqaa66aIbkK2iDtWesTOp7Az1qxucdOVME225JFcCrM24nF/Jb9ZBFJ634KsHMj9j8YsOGRxCO
	xxJCm0R81db1UzsJVryg2QFEqgD0faa/X7mmowly+m0Fe9HV4pHvgtjkeBkmE9829o1BAwhob/Y
	WMySCvQGVs5tIoOs0/oWihGEGKD6wW6oOqqCe2PAVuszrBD3HpoN6a7q7zCuflOShLrNld6jOqS
	OU/uJ1jr0NIdKvF37X94e9VdxgDWl39qVksAIK61+9g/wDqOrgT4LAitsk50ob3Ezlgf0mntvAa
	XLnDYUA9seR7PcnjnbZKdcoX1xBJb+sJP8+2pLFU2y393KWSVHyjc0k9nEWhBfLhmUos8o+llhI
	OIzhIgt17nfSlwNtM5hliJ595EvYnt0yqH2SYGlRkc0m6oWtAODjPkbSMEHTwLnJMTkwaQduEkQ
	kDWNi29/7aLnRPAHtlY5wkeRFgtK5+vozjy5OnzxskTww6ZSlnLYV6wDpgZyVITImyVQKUqSjcK
	5imR0cK1GP7l1ackdIO2IfXGX3hlXhN8LCUaSk0mihhZ8+XlkHcbR5XIbzTaVIGtU
X-Received: by 2002:a05:600c:3f0d:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdb254e0c3mr42628115e9.13.1797712361985;
        Sat, 19 Dec 2026 12:32:41 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:40 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/6] arm64: dts: allwinner: a133: helperboard: Enable audio
Date: Sat, 19 Dec 2026 21:32:08 +0100
Message-ID: <20261219203215.343285-6-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

The core module supplies the codec AVCC from ALDO1 and CPVIN from ELDO1.

The carrier board has a headphone jack on HPOUTL/HPOUTR with the headset
microphone on MIC2 biased by HBIAS, an onboard microphone on MIC1 biased
by MBIAS, and an LPA4890 speaker amplifier driven by the line output.
The amplifier sums LINEOUTLP and LINEOUTLN at its inverting input, so
the line output must stay single-ended. Route both amplifier channels,
as unrouted pins would keep the amplifier enabled while idle.

In single-ended mode the line out volume and mute controls act on
LINEOUTLP only, while LINEOUTLN keeps carrying the unattenuated,
inverted signal. With both pins summed, the line out volume works
backwards, so the speaker volume has to be set with the DAC volume,
keeping the line output muted.

Give the sound card the board name. Jack detection through HP-DET is not
yet supported by the driver.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../sun50i-a133-helperboard-core.dtsi         |  5 +++
 .../dts/allwinner/sun50i-a133-helperboard.dts | 31 +++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
index 545972d2324a9..240a33775d331 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
@@ -19,6 +19,11 @@ aliases {
 	};
 };
 
+&codec {
+	avcc-supply = <&reg_aldo1>;
+	cpvin-supply = <&reg_eldo1>;
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc2>;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
index 694c0cacf9064..d93dcb408f4ca 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
@@ -26,6 +26,13 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	speaker_amp: audio-amplifier {
+		compatible = "simple-audio-amplifier";
+		enable-gpios = <&pio 1 7 GPIO_ACTIVE_HIGH>;	/* PB7 */
+		VCC-supply = <&reg_vdd5v>;
+		sound-name-prefix = "Speaker Amp";
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -50,6 +57,10 @@ &ehci1 {
 	status = "okay";
 };
 
+&codec {
+	status = "okay";
+};
+
 &emac0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&rgmii0_pins>;
@@ -127,6 +138,26 @@ &rgmii0_pins {
 	drive-strength = <30>;
 };
 
+&sound {
+	simple-audio-card,name = "HelperBoard A133";
+	simple-audio-card,aux-devs = <&speaker_amp>;
+	simple-audio-card,widgets = "Headphone", "Headphone Jack",
+				    "Microphone", "Headset Microphone",
+				    "Microphone", "Internal Microphone",
+				    "Speaker", "Internal Speaker";
+	simple-audio-card,routing = "Headphone Jack", "HPOUTL",
+				    "Headphone Jack", "HPOUTR",
+				    "Speaker Amp INL", "LINEOUT",
+				    "Speaker Amp INR", "LINEOUT",
+				    "Internal Speaker", "Speaker Amp OUTL",
+				    "Internal Speaker", "Speaker Amp OUTR",
+				    "Internal Microphone", "MBIAS",
+				    "MIC1", "Internal Microphone",
+				    "Headset Microphone", "HBIAS",
+				    "MIC2", "Headset Microphone";
+	status = "okay";
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.56.1

