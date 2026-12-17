Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501702;
	b=PxYMKIiKWJXkBDO3JJfo2q0xC8oMthB3G0IxKQv1Z4Ul5f/9s/40zOiqvMmQaq4mgk8n
	 tSx4H8QEstAAEpQe5wKfepAiUaOMr5lMtMMVRXFmGN88G3cE8cCK6KTT7oBG8Wlk1TGjT
	 6mhmOIAvl+Lgo9eS1kQVra8r5xKJC7lecJbGcPzab85cQ7xTP7J+/h+/8kzKaM6ON8umf
	 dN87Nyr2TEu4w9ToHmODW+F/mJjc6urLqtmrBUG+GhoR0gk93sSwCX58d7F9wza9Skh8C
	 lyYyEJDHUqTkuXD9Nf+84lMaqok6F7cIWgTWMFbFqxQdh3m3Nefk8xKnKq6YU04T0fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
	b=r4pg5mkb4SPDnAzbTylDvHWMmMaYkNZFii0MaldJeGKa/jXdx/0Kr6RpARvdxZwL0+00
	 8/uxLHuzK/xzK6TX3AHmYh3tyoXPZzRUozxYreW/5/QKBPjqfq2RaBW80PZuNnCzSN/Zj
	 IdwNAy/6Mbq7xuJCRw5yCSc5txpiZNaGmDvmrk0ms+SIhLVV9PYCVB1Twq6d2xSv1xO/C
	 imu9yNe89Ch3E/kkN7CIDzqzAroxQBlq474HehtBQACCxQHInCbHgo2r5s2Hs9So5XYo6
	 SPxaXtO13L6+kTC2xX1dwfDh2whl6RiGWvvJjHdkEZtb3e3wO8lEInOd6ifQWSkUrmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K677VASo;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018E2606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 018E2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K677VASo
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5037755e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501700; x=1798106500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=K677VASoKWhscQFKV5P4nXPovnACm6YIwZJblzIceW3XJMggsSIR8F5E6qRSAKuuaK
         OnC35Y+p5k4Rh5r/XHqHWn2GdLemeDkPa64xwDX77wsMspiHyrh58epijQKbXjwK+Ynq
         Rl5NBaLF7T+rzxgsjAt+JhPBtPDNREyXwSZEPmzICq2GyaaCbXa/JF58VS4qRI4g8pjB
         +cQuWMHcJq47e04XKFCabeE2A24nhqA3xOnReIv/zBeYUElUzp35k7jRysEhqCFxep6D
         pte0mzA0i6ZcWCyMTYE+5SmVM3d0zaea7oKXo6nvrwPAT3U6+9YVEcQ7Ds5PWWNgXDhn
         RQjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501700; x=1798106500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=sr9Rn8KGupidznRLRj1FS6XgWT+hPefq7NYtKiHirkX3CCMo/EBJA5llmy6cBdDB4D
         QUnF5NQF9wTgnKcIPA9ZM6bJLU6bfam/22zlknyKQVt0Dycah1Zus/RULst2yYhgubSR
         8i05Uo7yhv4/k7e9bjlbIwxij3d1abABiDPTcI4S3D3Rj07f5x7D92dxjQKtItsW5D84
         8uvFx+byxzpNHxQoaO9lYu8f0XsDLIpW23u8HPayvYs9k7WCeim2KU5atnZoTiWDkl/O
         4DOmriRpLR7kVBdI8FxyGfdMrGZAY5ygM/XTbdS+JrIItHCfLXXw3WfYBneuk3Aww5Yi
         cvhA==
X-Forwarded-Encrypted: i=1; AL+hErErpWxM15YXWKlHi2xddnMfCEDdKa1364kK5/lyj2AZ8NRdK/Z6uHSWXtDiwVxS570KRYt7B4RvHUDwxFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uETij40pn81laKBqiTSmOVFnGXAmr0TGhGJ9CZ1nvcwBCSchWsy
	0xsgy04A16/+jUKmIrMHut21Oj+0Rq0bA6u1+hbzvT1emR9nOSFr0OxS
X-Gm-Gg: AZFdTZdomcdRArW9+Bw1qWxJSiLhsGQh/Vq/s813BgYJypAL+KDLz9dFj3egDDX0LD8
	p+S7XQF4mqsXlY+8EpuDvfHxJZNvRWONtTMOBK2fC4yjsLIewo/4mn0rwDunnUGSL6Y3//sCFAk
	+vCSHArDeZcOcIavhNChhsNlmG6wrtjQrG/Ryfv1MJ5V1CPapOhA/Nwg5oHUb9c+i7eeIcRFZXF
	ugiXmu58kSmUyDMfUcIdu+NNMqSHVNWOKybmfoqUTwzgSgsaWzNFH9qK6aBaIJAbZkz50MUeMaO
	M9Y5dykU3PbGnpr06ogRU31VBhQ8PlujIKdbtrLly6Mfqh3daZwuu9EU4GUASQr9dnt2rZmuzRe
	bwK84F9ooMcwh8RTL2lHXe5q3NcDKAY+gD0vKE9Lo8AsYjMlGGTc9w9KfJFrk0ht29lo9geDbea
	egQGj1Dl9j9ckOpnfwmUx74kJdYj1GfnJuGh6Xu+gTDePVNwdWA91rGTDuQT7O2ALcD/7vKhTMW
	XBtZTkNLwL+tSpHQxP0dsq2Xmbs5Kd7Og4HGt3bOS2MqBEnQJEObpZa0jbnpiG1FeJNkIRt7t1d
	0PTwP1QOG/gNuZRXVTCnkKMNHfX2yq7BpA/Se2I9QNMyrKzDBwCh55b0kOpZz5p9Xg3FMcW2
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr23181715e9.6.1797501700418;
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 11:01:30 +0100
Message-ID: <20261217100130.2445917-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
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

Add the "allwinner,sun20i-d1-uart" compatible to the six UARTs, with
"snps,dw-apb-uart" as the fallback. 8250_dw then reads the FIFO depth
of each UART from its FIFO Clock Control register: 64 bytes on UART0,
256 bytes on the others.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
index 13b1e57166040..ab023fd1b26f8 100644
--- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
+++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
@@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
 		};
 
 		uart0: serial@2500000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -334,7 +334,7 @@ uart0: serial@2500000 {
 		};
 
 		uart1: serial@2500400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -347,7 +347,7 @@ uart1: serial@2500400 {
 		};
 
 		uart2: serial@2500800 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500800 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -360,7 +360,7 @@ uart2: serial@2500800 {
 		};
 
 		uart3: serial@2500c00 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500c00 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -373,7 +373,7 @@ uart3: serial@2500c00 {
 		};
 
 		uart4: serial@2501000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -386,7 +386,7 @@ uart4: serial@2501000 {
 		};
 
 		uart5: serial@2501400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
-- 
2.53.0

