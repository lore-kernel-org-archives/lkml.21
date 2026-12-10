Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916597;
	b=xr57LDJNnZs1/8KDaRrUuZGZSi9a0g+QOwohqJT7XmcQ9sq6cBMnQx/GhxfUAOLuZWzz
	 UC3AeNg3HW6yRy5OseWen7OKlm5yVOhNekudMgqJiWdD4kkCkNxRVlZyqEjeOsYDfMF7j
	 1kBCVY3cTvnFW5z3kXC2qSDkBr2L1VwYr4d/5eW/e+adnS+YZOIB2i3jo9mnu7Ewdr1Mv
	 yIIVZ6KAHfsr5TCsXXZ21UJwewhZfxIi8G3q8ZG4p+si6qVuDKNkFrytqBfQhlj16L8Sh
	 WvtGNCWX+EgpPhvvimmV94aW6v/6c71YbpDqYfky+j8GTYXi8GvxY3GT/Y7pRJH6Fqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
	b=1fUvFdiMmWyjHqRZS/4pnHdcfM1KE6nkmuDhrjBE4XefKYeRJrDwLCBVC7zXiFIyfcbS
	 MhdW/IWOW+qKi9FIg1IFZhDHzjCnG9c6ldNeJ3QrGvnyKg+hjg/UnZCHpyG+Zbu/whNBG
	 7cRAflgqDA2BQmu95i60ixobhX5V5fV6yWMdabm235ZTvOHIn8mPQagKeKXMnIF5i9mQS
	 RIJo9IzGGtISMfi4py1M7W5bzI9DSoPeiE/7v7DGt4f94jvUkiJG9qxa06kUFqVDfcui0
	 UW4PatoPUdOpsHujrQ06bpzfA+N++sJKiB+xIeUUW/FO7Bx742wyh89/P9CvVmQ3SrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3gpzun0;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB1C606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB1C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3gpzun0
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so17861945e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916595; x=1797521395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
        b=b3gpzun0krBfEqnlBy7+6tNkSrO0Zg5dBKNhSdrS6PmLT3UOR6Gaowxq8jfU6Pl0LG
         k3pD2CiwL2OKfnu9jTMEA5jEnDi7bZ6AbBPoltRDZTGYQDmTI8gsq8hu46DmGvoKWA57
         jscnGF9dgquHl2KfkwQUfQVYDk7S38Y3EpInOik23i+sIRsZD7cXTaMNi3rQx7AyLAg4
         XUMJAODaJ0t9GVlvxNjormc26lQrKZ4UTjsvcXW/NqEuYqCifaf0jmhPDnn4kSi3rJb8
         3Jv4tR1zj0tmmOa3sNz7QR63Xkq7jzJ5w/xw1nYcTuertuGjhYVEC7N0g/UzZnhKbHq+
         OH+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916595; x=1797521395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
        b=mtD5J3IKQVX9nOw0adxarTNe/U2nVuMvikutwZ5YCieg4zb6lx6CnsMBhFh2Wp2qe6
         pavtMsss/e6GSEld7jyiiOjUmFFkEHN0s9+dN2Za5656b00yIF7IZowFMIacFV7meNsn
         fj/Y49z9G2jyRavToS59UbkEDRxneSSpUk3il+4cSWcPbxPaB9YoA+Y5YKR2CNDkAT8V
         dq2qD2UaMf/m+IeNRROb2NFBSODa1yRxqpSeTPe/sYc/5DiDCa19iCJpFErVrv8mfUpc
         C9BOh95Qjj7HACM+PS4QZGa0/qSwe1HAC1Elt65kj6XijTPaFqpTPJXN+hm8VYhFbs/v
         cvIA==
X-Forwarded-Encrypted: i=1; AL+hErGmSIP7AxiJVxsAh6poM3X0+YY1VSnIHZjnkezI5YGVN7P8VLWatUo7pCHRQHQXxr2Jf7Ko68Yw07rMb7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZeG+ysHmmhoeBLXAOkasXcgzy5DzmawMOPAknoh9uoxIDO/xh
	DAX00cS5yhh/tEr6Tj452nsnFRDR6Q+M40DKw8UlD3SHWyMuYPmgbA+W
X-Gm-Gg: AZFdTZcMq2sO1gFyFdpmTHypTxMVzoW1M9Q3ZmqJhoa+LqJ9aAXqDmIYwbk2IyvGSxM
	yqdTUlqzervnXTwjJkgtWmWZlOCOw+CLAUoBocvxFwXOXAMOHht+Q/GrriKE9PU2TFiA97nUGJQ
	rHRdH4jS6zVdgvHYuySKPqXkyUI9wMIaqw07kEj0OauJL+E5NhD82kqzrtS6Beged3cwjAY4zBD
	6u7nX6EXKBXX16jDQZlcbloAoylO3zRCQAcnoe+ZX5jQITvPW7L1EWM+NUmyyFsPEAgNCZpSRdX
	GMr/jx0fr1s2+lWPSeVbAJBJZHs6DIb5WTRO3VKiuLtbQdyQq0cJAlrQFGxFwlTLTa6/LjPy5Zy
	bMsSpsztHFLBuY6rLQWmZiSLVULQJv7OCGdD80pRX6z/PbbWo0TY3fa4ZlJSciuLjw/GpTjMz0f
	93xJSZ3xGOWzFET9V3ToCz1dxrjn6PqKijNwVCbifFa1n/VdmqCvF5PmIYE/cS3NtGFwPotN4ib
	uSBFPzQDjNSBQ7PYHDi+x2w1VbLStjlDdQ37xfbdtde5Ds+k3vl+GEhor3M/cP9yEgQ1QIEHR+3
	oGyAlUXwYSggyJbDc1q1lgrK+uJgat2tBFV+Dj0rfv6Hn4YF1iijpw==
X-Received: by 2002:a05:600c:524f:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc0ed53394mr120446075e9.26.1796916594904;
        Thu, 10 Dec 2026 07:29:54 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:54 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu, 10 Dec 2026 15:29:26 +0000
Message-ID: <20261210152926.355111-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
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

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.1

