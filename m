Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206251;
	b=Zx6CQcaHKeSmvhZpIZmQFpJZcohH/cZqL+oCvCz27jExcXfGo1mLoM7qhbA2SNySFObx
	 r69VO3VR/Y9sxRmPg/wV3eA7VD9YeRFu7dnBrO2dfVglsH+EAl04UgxUJCpBiMjP8EgU8
	 r2OOPAK3zShVJcWZrQhxAWo8I/sloSBeuzG8QSg6y9mdrJx+tOw7vHFtMd+7wSBxc1wwb
	 CWxnTCh4eZ0BiYIuMo3Uy8uG1dAAMLGqe3tXef8inPqZCEzkG/o0uRl+wlA/SMFil+68z
	 G6kjyY+2LoGx7j9zk6P9wx1bbd5lvv72FpG+hxwbo80FmU+z0snzYVm+WrwHpKkzpDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
	b=rvqVjIAEdTx8DhndS2wTzYJntF23heELjlzQq/z2/ihhUUiXPfJJbHptEe6Qqb4Vc/ra
	 oAqJxyu9h3JxGzgBDG92E67+7K8k8nlrPMgadO5bT72LZoERg6tfPaMEPRalQxDxlZrNn
	 3iWQBGDWtaxJ+VbY8jvQSvjXqmT+EnCMnS0UyyM9Y0XRS/G4ayenHMY6hDLheTRtPzUWl
	 9+0nGc6hvb8BtcvNDMB8es1gbSDDIt+9MIhQ6gWMH/Tpx3W5EMHs4XTcpUrHy3xO9WFYj
	 L4KJ7vz4se8C2inoQrUa66jESceOLmNwpGOOIf4GWWXIMQ9EMLsIcJCZ5I1c3U9KOQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiAxtevR;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E828606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E828606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiAxtevR
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso99760655e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206250; x=1796811050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
        b=NiAxtevRh2inW3ty+snErn38eDpvEdYiOaNHzaFIwsicBYzfXupvL4Ed45pdBYVy0w
         g/HdA4pV2hRL6yKj//VJ+4CwjjGwBUP3IKzm6do4kIUjAUeGlCo2TSCo/TGss/KiJa9r
         TMCse35mdNel9EUV0tjT7hb/C0CCHxI+lQgd/Z3nfPOLUZ2tVMEGPZrvF20mUzH50jiM
         s7BgCbxlQiEPiEwH/OPEuxJb1gDAv/32L/IKeFQUWfEenhARMruUo73BOh4eCdndqnEL
         wO8pV9WPDHZrYgtAOpTEtB8onXaJ6dxEtq9ebWO7fZyqTX5Qol/D8E357dizud+XKzcE
         Nc4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206250; x=1796811050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
        b=jhAz/Hu6tPUM8XxT/9DIDhn+8i/0+4HrOMi8qAA8X61J/5CGV9Oy8RESdrccSAKwV7
         UFOpAuz7dtOIAqwqJL8lwgIluJQms90P4vkPUSlxx8HtxnMnxk9XQWGs64x+gwUn60/D
         0b965/e6NMP70qkVzomL6vJ8x0IOjmxF1chRI+ZFZm3uXhrBoegtfwRiORFMavl5n9qw
         dLfcs7LFKFyWCVmMbNsjHmBtKdV+X/RXfZK8GLyXMZfMlQfI52bRBg0f6k0U4Ms0Gh05
         DuUf9m6+IoZwB+1x/sgvQI7wQBS0zKRuNEdeCqYk4nX4rLT86ofSLXS07VfO4kAyO9h2
         Frjg==
X-Forwarded-Encrypted: i=1; AL+hErG0IRH5a+dpvob38pL7OefocoaBeisecZzmvGU3P5IOfzVZnv5Nttl0Hy5YFS+5Tbihn+PPv/PdwQji9mQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IrxkwShgiuiB+dpqP9ilTW9OYdZtBAEVIEtsfAE3B8O3PRzDs
	dPF6PZwA1+AGSgiSuQT0YaCLfU/+1ch3MPB+VXoVwW4DtYPf8SohoIez
X-Gm-Gg: AZFdTZfNK2F9PqYOef4OLtIkVCrHP30ezB3Oz4pht53naYrlFq/j5Wa68KFPVbh/vnM
	a0Ao2aOGk5SUi2qqIla0MVJfEMwVQtAmG/7VaBc5CHvqlXtTlK9illQ/AhH4Ob88rNdJfu4dNZX
	Zozq8m96rSiII/uK5OUhs3AcOZN0HGlbYyTy3fjGym2o+Tmstst4DH6yGzMNf0guiMY7Fq7bmkX
	tjIlgY1jLC0A7j9SsvK3zGSNJrVETxQZVBOHfcRarsMcPhTqBgvI26u7fJYoRGXZqxTzIqC5LnG
	fernhQG8K0WJZFm1oAsA/6i7lJgXFMtvLRWp1OpN05fiovZvECgHMqTCF450vPkY2/Ev3y5RQux
	QWHX5qSY52w7KL7pfWgZG40cYg8GaIem5M0h/TOc04EtYo7M07V7Jyc9o+bSSXfRLtsHsQ0fw8x
	VrUnI2LM/sauFvqobDLpkH4fWb2dIMG8e1uQqYZ3TG51Yr6jTa+ni6LfdcyI8xHRc4CF0pM1coR
	VbMToj341Jw6tiRsGhajpJ//MAR2QNOnZ1aMshdwqd0HCKJiJdNXiKAn1l4JLN0cNYE+VFFXLK+
	OebLt8Y0AEMFs3zyIbdm8oBxp5nD5HHWPXn8KZAiivgyMQ==
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr952199365e9.5.1796206249826;
        Wed, 02 Dec 2026 02:10:49 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:48 -0800 (PST)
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
Subject: [PATCH v15 24/35] arm64: dts: amlogic: g12: add crypto node
Date: Wed,  2 Dec 2026 11:10:25 +0100
Message-ID: <20261202101036.116145-4-jnieto.alaber@gmail.com>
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

This patch adds a crypto node declaration for Amlogic G12-series.
With the Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 3135566df880..df1383f86366 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -1742,6 +1742,13 @@ internal_ephy: ethernet-phy@8 {
 					};
 				};
 			};
+
+			crypto: crypto@3e000 {
+				compatible = "amlogic,g12a-crypto";
+				reg = <0x0 0x3e000 0x0 0x48>;
+				interrupts = <GIC_SPI 180 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clkc CLKID_CLK81>;
+			};
 		};
 
 		aobus: bus@ff800000 {
-- 
2.47.3

