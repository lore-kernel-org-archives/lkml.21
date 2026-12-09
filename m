Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803596;
	b=dgRnmjZv2SbzyJsAIlNqhBtp3+5EVDsIt6O+k9RrRimg5P62RVbMIcIBDfoUATJhKuew
	 ekiTUu2Ia9ZbPP16PUghkPPCm54oRugfkWGXWg63uN8pmt4S41uZXg79k6T51OcqOcvrW
	 i2cdU8fuMYNJdy2yxuW71LB5GxOc4CcXVdafSe7RECepTRSkycW7k/Aa+Afk5/38vl+Mz
	 HtB3z3aVeBej35JRRAoQlMuYrOFB73O62E6/nm2b8w05AUFK9cn7qdZjRVKWn0F0aWEPq
	 HVfgjOpbvjXlEPqX8LeZfSgi/qmm43ujfbX82Wxtr2TusplbI821KS7C1QKlCnql+jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
	b=b/Rrw7BpC/UR4OmwoWT6ubuLQtuEqLMc5PKUPDDBA3fCo/VesKkPsofpD/wVt/CWryKm
	 9q8TBnxY7cR/ZwmH5O2nAWc5yqiWaK/qlhKx56F3Wd35Pdsr2dyCFasusS9+8e7cIqkPc
	 PkQ+j3Q+u6An/1OWC8vsOzO+jZsiYEjXRwKJ91S2m4XaBml/6eW4kWC17WCq+HXm31HZl
	 Rx9I35PGZHL5I4F32aCnBo8nbXyXcqLU949OYGhyJjg6kJ2ISVbNq4vXcASB+LXmazXk4
	 yX898g/v8G/5XlI80OOl1c8zmwVk7rno6pnYi4BT7B6YexVQeYsYBnLjc8CdR2LimIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWOXMhHS;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B564B606A688
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B564B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWOXMhHS
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c553eed3da8so63310766b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803594; x=1797408394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
        b=bWOXMhHSJX6fV7XYq+4jpKMKf9SPQx2dtuWAxVSceRR4WtIK63ZgUheBJ0JM4cbqF3
         wqXopP5+ib07B5cQhd4ie7vdTjXSqP5Ikbhw9BHz96Yn4vHNJ7rn8WXy7jxNg0bZ3hny
         IdqRnaV/PuhlF+lWcxKGrLqWpwx60pIuIm9KA/PrD/nPrwcH3ap6lfv/jjDvhsElAB2D
         1Qbf6BGMdT6fSIgQ4d5jxV3AskCiJRYnHciobxKUbZW3NrCiKAAImb/nAVuoe/DgEVAq
         n8ZDYvEcqiYWrheGpwunO492jBSRmU443HxHrgXRtWE8I6PmkRlLdauJQA/PiHcZwR0a
         KvfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803594; x=1797408394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/VTBh3wFt2yREcrFuIauHRsmwO/27SnWhlMMd5dIxk=;
        b=qXDaBCxgJFO9XtR4WxWZTZ5lrx9A1JkU7CCSFZv3WQSmjuuyFAftP4UmgK5i5OFqWR
         Nu/7hy/HgQG9Yu5mxqmyunnjj1Iyh6Mbc5NCRaR+E63X8YFsVInu8FXL8ffBdk4oHrJb
         Kfnbtrf4ZIHONd+OpylJrJTTiG+/Imwz5/xl6Ij4fB4sRNTWbwD0qE/WjzEiLMBvngyc
         bFUftX936FmKoas+ri0Jv+j1pNiifybI4AGvt/04cm3hrWia8pbWEo3vD+9aXGFet3GD
         EFrG8D82UmB65/w7MKFHE8Xp3wTyaHFziFWZNcBbQIABcZD7V7AQviEkMNjmoBofrt/H
         5gbg==
X-Forwarded-Encrypted: i=1; AL+hErGxzJRh6zCVijeQFYlHFbjvP87VQwK3iERe8wHSekbpj8HVIEMUpe2HYSSaE45LHahxy/RJpwqfjoK5+nA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vyAv0RW6Mj9lE9P/JbCcxjzgaISYnCWkRQNawDZWX9xmn2Ghv
	rRZrJKdJUqi5fT+/HKYV/2Cl9lRqoe1MRXBU6OeFoB3sYIUYoyNJ/XF9
X-Gm-Gg: AZFdTZdRv6moKZfWGHrhJlSr9wSQDrusWRAFNPvm1TXc6tObouGEC7gNqPSkwXEQRGf
	6umnQketMSjTZn1fQPiC0zlA8v0+zTqHvNqeb6oxTTScAFr3JExwO/O9UWLetIy+KdtSYkAQnWL
	Tn3ZfA5+9v3l0QJmsOAQNp9CnSZ9/dmDZKpzFTbP1FFI5c06OB3tQQsi8O03b4kobTksAwS8mNe
	Ibi/+AnyXEVsr4Nd8G1SoV+Rd5/5i0XPOiwOZ05K50q3P2qvQsqAK7Btcp8biBXYT8RW2yIQHMr
	e+Fsc3+mlDUgFZOWo+oih2LXc/5gEBv/k7GQ8RlbnfgZN86ZYDwq3ACn5x1qPBGZJap+U77k3sa
	1XJHiqESJ4NICou0myqQgzbIXEnDNfJEBxcwF4lCKHw0A6BDOGOQ3dT631EU9Db40F8Hv+adKEY
	4BTGYCCG1U8gUTqIIvIkdnN7Thuy3h9zJc3FJwWRC1gt1vSETelmnL8z37paHAxJhKCa6uxeKI5
	Okc4DWLUQg2P7jOJjfds2NvsdX19Rq8Gx/uJvbo491GOwDm1FU6ZNfmrWKp2BG+vwlRgxk9jKTr
	DItDjHu1PJybW9UTDbg31IH89bCLbsJj7KqHUoTGBf+t/N12
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id a640c23a62f3a-c5596706b9bmr151076666b.49.1796803593982;
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm56693766b.22.2026.12.09.00.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
Date: Wed,  9 Dec 2026 09:06:27 +0100
Message-ID: <20261209080629.24676-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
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

Add the timer/watchdog block and the MDIO controller. Reboot is done
by the watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..4da8466af3de 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,19 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		twd: timer-mfd@400 {
+			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
+			reg = <0x400 0x100>;
+			ranges = <0x0 0x400 0x100>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			watchdog@80 {
+				compatible = "brcm,bcm6345-wdt";
+				reg = <0x80 0xc>;
+			};
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

