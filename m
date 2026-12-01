Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136173;
	b=v74LaYSJzSIpKTLPM+tOQZ941UCFV0DmNQb7rRCllrphng8Db0KbQNi/4pPXGC4Ok6F5
	 yWdLVsa3EfbPXKjzepuGSsPvcEhIzJm1+AdRn3JbUctA7AxvgaqrZPpeucc2K+BrEBAdn
	 SLl5TZZTZ8eeG8Ac0/GEShsisWg4Bs5/Q1/AsXjNRhNWLQskUIwF+6R0MHXmLgNn470Tj
	 dypGVd95WB/QclYelrAaI5S4Sxzv//2fkMVxpCvI0kcpssrGPPh7iZcMe4EVw3xmjes98
	 TqjdJojxzKQkBFBcuPiZGFVQQpgOE82Lh4eiQNggk/4ZbYIw85k3MCMT5hxrBkxI1ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
	b=jBp9rZGrZuvfSYPemH/QeBEbxPQ3Xepbut22s8XrQMuLPZZIvFy95ITLldV7chYGPadp
	 sICC3T0iYRre1BZsmTmLyKSfOugkRK8rTL8IYXibeQ/BJLMo34gkS3FNJmNeun+aG4xhH
	 AlGoOki3HOIEXda6dRCgGn6nljg0U61engtO7nLZdtOJ9TQW192Ql56IzswzJhPcIyljL
	 sgkgw++9jhrmtl2bJ6oy+iy3lB3akDzXMhjD9+9wM4tDkEl76jX+DnI8Ky3Cwfm3UIaBX
	 xZ6gmp/X+euib/aHaIk6pSbHapotWCO2ioZIyB0a9L8D9wDIZfLEEDZLUVIDhQ/JFDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JKWCwITD;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D96606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JKWCwITD
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7d2c8141dc6so6199013137.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136172; x=1796740972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
        b=JKWCwITD4gCMuaNSe4ndlePvPGpIiFVnIT7UDXC72Vv0SvGlPLY39SPDA1VAbZCGJr
         afgjdTpFYxunlt0D8ZQTLtqGhRYD6dRGPuVdE1NIDerTQcSQfQbzR++NUsFnVh8PSE/J
         M3LEbGQvS44cviGc1mtTNTqn0+Jn8e7gwe5sRRioZC8goLwC22qgU4OOAJ+qGAs0ZmwR
         O7JJuHeqaMvcthblLeIdNYD7jbtmKTeO/VnuAWqbPb27me6Rsu1bTlCPodzLz3Lqas6L
         /wKSm3Rxsm01kPeOOhstjxq2CSzUdks2q96b4oNyPaHd9BwS2wznqmwtwGK1RggrsRBf
         HXPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136172; x=1796740972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
        b=e1O5an4B+jfPDMD+mixQ5Gs7ofIZOREklJG8fnJ4MA5PbLw1XKiwyyIAkL3gxwDRJ/
         i6lLbwnhqj8gLY7FuImC6LR8wj/De/OxahgfRte1m3vcu8W1gtmEaNYS54+DEhMG8mlH
         r3iPI3+ow8YTmtbDUx2ypcCZ40fCNoWWEGiy20PJHVl3ueGZi5jsFs2xl+/DXZbHNkLm
         d+XuMaFr3+vxmVxi09eO5qRLvmeGjBkTiA5ceiX0lLkm7KAkOWxjv/Avi7GrEocMF8k0
         Rwlf6JboKyLJtefBz7chtOy/TR2AxgpfnqNLiLifdvKxuhXyZOJKO0RUoQaISn9gd41k
         jsvQ==
X-Forwarded-Encrypted: i=1; AL+hErH3M3Vk8r/axN0bRVGW3eF1WSh2shNrbPdCg+6bdWKjD3IxOqSKAkBVG/15bNbdIeJKr1igfbRP6pt15ak=@vger.kernel.org
X-Gm-Message-State: APuU4Z/deQMlAolUa4T34LQHvKI/rBKXe0T7PXGbafkK+nfNFY0WqVPN
	+JTOdCaRbs57giH8WljHQ8eYPR/eMCPndQOCgJwBWGRnpftSfyE9noYACNOWE13m8MM=
X-Gm-Gg: AZFdTZfDVXe9DVuGXRpKepl9zL6qUaP0+IKtgLGoXdbaoJAgAyKn4+jYyzqrnPbwkQh
	uTlp0zqPyBjvNKbhn+GWy6gYvWEyj+11iTfi7fjbS3OdAF34j1E0gEo+DaszlKRQUWUvhOARUUG
	NaVr+uYYPPqRapRM8KTWbzmjkBjCZEhUOmEZn4H3DUjMe7elS8TgDKpJ4aRrvswUTSUbY9X2rRO
	GiS/IoDvxFMSLRAVFmp4KtJNh5g+zuB1V+v25/57EHixmVtx8uSS5VnJyvec59Ap9xgmJJiSHZq
	NoNxH3J0LRUfxpVBHUE48zJYymb0PpXn9V9d/zJ6wVvhYn3X5VSrwKrr8RKoSa7Melk4z51BhrC
	AGbLWD2FDScCXByQAMAn76ar3jfeW58oXNEvr1B6avHQpoJYyN72C/Oc6fGXJHud4jsVgG09MB8
	f/nPyhqME+F7XXg8mrDkCSevzgltB0w7owMXpnDR8U7zt2LXjD0QgN8rHfDOcb6fu8XQxzKX8D0
	ZcOlgYkLNKoDx3fuq8IWpm/J87wA7lZMGd4gXLDB27DPbJAPp1pVJmqW5sS5rGu9VCOZMTK2o+R
	cKb9EnTwKbYFJd5yHSEqBmWFBpbw/lTErUbCxDsu4yt0kM64kE0bQHebHprWxD3tT178y9KdHCu
	0OURqGbp69g==
X-Received: by 2002:a05:6102:54aa:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7d72b340e02mr25484974137.2.1796136172084;
        Tue, 01 Dec 2026 06:42:52 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:51 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:41:42 -0300
Subject: [PATCH v2 3/3] riscv: dts: sophgo: cv180x: add PWM controller
 nodes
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
Message-Id: <20261201-milkv-duo-pwm-v2-3-8878b93f0db9@baylibre.com>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
In-Reply-To: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.2

The CV180x/CV181x/SG200x SoCs provide four PWM controller instances at
0x03060000, 0x03061000, 0x03062000 and 0x03063000.

Add the corresponding nodes to the shared cv180x.dtsi, so that they are
available to every SoC including it, and keep them disabled by default
since the boards still need to describe how the outputs are wired.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Reviewed-by: Chen Wang <chen.wang@linux.dev>
---
 arch/riscv/boot/dts/sophgo/cv180x.dtsi | 40 ++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
index d2ec70fd515e4dde0bead6dea1a2e521613942e8..c478e7eb549f1f204b1fba7a85b80bd99fe55285 100644
--- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
@@ -160,6 +160,46 @@ portd: gpio-controller@0 {
 			};
 		};
 
+		pwm0: pwm@3060000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3060000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM0>;
+			status = "disabled";
+		};
+
+		pwm1: pwm@3061000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3061000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM1>;
+			status = "disabled";
+		};
+
+		pwm2: pwm@3062000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3062000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM2>;
+			status = "disabled";
+		};
+
+		pwm3: pwm@3063000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3063000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM3>;
+			status = "disabled";
+		};
+
 		saradc: adc@30f0000 {
 			compatible = "sophgo,cv1800b-saradc";
 			reg = <0x030f0000 0x1000>;

-- 
2.47.3

