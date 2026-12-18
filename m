Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582738;
	b=lvMCrAuXRJBfIMbny46tAqEeo8xmLBzpj6SIRhFQ/VLP0OyoAsdrzawRod9XMHN7vED+
	 +Ww5fae+S4UzaGevD0YN4aU6YUShe22ybVpCQmCUAR7Xv0eF/S72tshmw9Wq+uBlIRB0S
	 RHkFp1EhY7LIGF4kG4cBqjN9XSznibTfREfQKcgmmPMxPGSKCAoUB1SJycgNI4zARLzS1
	 ZmJcbg7HGjH5jZ41ROTV5nwV9D2dchyHHdaSWwhG6yd99EUC1UntkyUK2cuJoVNh2tr5g
	 N8RDTdk9xBWJDG3hTBO8F6YrayGqTdaxgenph3gjwCrO+uo2TOx+TFfc7wi8r2KOPXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
	b=Pro1E+JnvZBbtLdA+VGCSryTMvV4Vw6K8jcwqqeSlJJ26Y6mqHVPCZ0u3rZC6bNj8Xr8
	 iIbYOe6eXgMCaEecWr+L5jfseI2+4+bYojUjywM+Ay2gKdCv5d0OGwKQnCM49aQSpcwXc
	 wsEWM7Sco2TGNfI4uT50WmIuuksB/fQx5iiU3lDpLvr7p+FOoq9Ei8q/tgrQsNvzSb9j2
	 TSVPZHTtE2Dyxjb2NkBk+PeQB8zbqtl5y+rTOPWy8QSi7C5BaMDjJLQ07tnzbT4ERD1St
	 VGzNzdSEXGRWQDq8F7Stbtxi9USWjJeWrGW3pMDQZzxx93/6l3TrF/cf45h4oXKU4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUUo6F0k;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CA8606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CA8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUUo6F0k
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so235677f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582736; x=1798187536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
        b=aUUo6F0kAzNICEtea4YIDgMFVlXf9/yHaQcLiHSwKXWR6YBcZLiC/Hl+7xmfsPD+x7
         Qqn7VrapKVgZIZSPwIN9Blx4zRr68WLBxxvyLV3eM+fGV7uwKwsfwNksOyPHoKZ5pphH
         Y6rMrqLgccfK5kUyAw2WPdS9Jafp0bljri2wQM31punQXAX0Lf/cB/FQjKu13S9j5j/u
         Dy9zX6d0O6vz3HwfoXXnmrbL+vF4Kixp0rR926tXia+8MQZtqT2jOz+Ct1Orjd0EvEI1
         +HXICSBmrsmxaml/Goi6Zvh56G+vB9QoT6QBgHTJCRQNe/JzD503DI7GRA6+gtNyETX4
         LOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582736; x=1798187536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngJApmRQA7b/aDRmRYXxuz1ohzNdlT2NsOZW1rpCX/0=;
        b=eSIlOr2/Ds5QWQrq+ZenSNqsfhw8ZgM/NFirGTdQAwbDj0jT8WKWlHDChKmB1/jI6c
         +JLN4oTxeC9TxXNCj7KZ2NTdPbbuyCTzT8vbIh82x0Z6jUYj8CnOv0thMal1eFLv/PWP
         Sqfj5dpqVcJ9EMk6KCkaDmDH+qZp+LN7j5m4Jg/r9CoZB7Qu3Srye2fuGVeC2BKPe9Uw
         wKgoBSeQKXdjGNI3C4jFmEL/S/+mKGuaefGJrky04tOky7eQdQnmjRMe5FJ+0OVRIrYP
         Nvph6r9xcy7xHyCi853M4w6kpwLb0bHRAuP4oX01ASUh5Y+S2Zr6S2Roa2Ib6e9WtjZQ
         naQw==
X-Forwarded-Encrypted: i=1; AL+hErFjvYUz5EiO2yND+GiyT1RJyMRHqjsRjFWtiZDFR6bQYLo9d7RFv3zS/gNMEOqoWW8RHQBvXxGmuVFQ8OM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRifI7tpn+qMgEzg28RxVPYUcUwAbRf9wCjBc3RWgsABCwNwe3
	TlXwpiwTfgsby5TQ3RpBk1RfRCQsKvzyhYMg2bmDrF1KJ9KxMZOE1vBO
X-Gm-Gg: AZFdTZdwzT1IwuZy8aQ2zaZtcgdxxdFhkc76sjdaDqo0MwWgUKd4xyxG+jwqpdI1aMn
	dpP7wgbnRQ0+VwJLdZhmVcQCdqJUr2wAVSgOv3KaJC14M76icvggLHxuP/8nRw2JldNDX0xVBF8
	mHb6WxA8Fu3rLZ8lD9yASZSC4Nebsrj2H6fpgY9TvnOjAhxeI4JLTjObjW+spDGMy0Z+1ZZZXTR
	hhIyNItfTBOqCxy9LMaGT4KNnWsm20tuPjq+kXw9cZV43HB6GrxHLW0uKNc3i9hAuLl+wPhvXLg
	4A4qETnF3Yc/riiIx+5i+W9z11FpCrNIyQZ7hvtdR1I4HUioTrLLRsXrOsk6i1HdJHCsZGSWKFb
	BNIysbXAE5r9sdsZPm2Cst0dz/57Zcb/eMhFSPTCNUI79LbaIo80seRXLCddmxQJAdKc/odTcn/
	W7ZyD5baD6goxL0qR3LKskh3IG4qJOblLFaGEYCGWSNPMVz9HEVbM04AwNE3UdSJznIZcMT0umt
	1lro32s0VDk+PwzL/WRgE/pxZ3oWLJlv0Nvvjv604NivGLnVeQ7EUHYlzvltCQa9pQViNe4d4cy
	6OcE/w2sD+qEXTstY6x2P3SY8s83byc7gWXnvcXSBqUHgvKgGWxh/PvisPowwO7KsuO/m4Ev
X-Received: by 2002:a05:6000:2dc9:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4ec1d0dd3a7mr8511347f8f.4.1797582736228;
        Fri, 18 Dec 2026 00:32:16 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm19556541f8f.14.2026.12.18.00.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:15 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Fri, 18 Dec 2026 09:32:13 +0100
Message-ID: <20261218083213.1748415-1-angelo.compagnucci@gmail.com>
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

Add the "allwinner,sun20i-d1-uart" compatible to the six UARTs, with
"snps,dw-apb-uart" as the fallback. 8250_dw then reads the FIFO depth
of each UART from its FIFO Clock Control register: 64 bytes on UART0,
256 bytes on the others.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
The compatible is documented in tty-testing by commit 1a0defaa83220
("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1"). The
driver change is commit 031a3d6de3fb2 ("serial: 8250_dw: configure the
Allwinner D1 UARTs"). With that binding, dtbs_check of the T113 and D1
boards is clean.

Changes in v3:
- Sent alone, for the sunxi tree [Krzysztof Kozlowski].
- The binding and the driver change now come from James Hilliard's
  series, so patches 1 and 2 of v2 are dropped.
- Link to v2: https://lore.kernel.org/r/20261217100130.2445917-4-angelo.compagnucci@gmail.com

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

base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0

