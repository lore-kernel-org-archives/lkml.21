Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501699;
	b=chK96fz4sBiHrULAOagiwl9Z4ch4CM+6S2vpI2G8qLnLcphKaW/iMSjtWjjcWnFFI+yz
	 q2TlR66wz4IZuKhqW8xb5nun9Uj8IPKJ2eHqn6t2HVXltndXWz3cCh7iLNSd88AfQOfWC
	 2wSzybroCBRrEoB1MAB9gVpjd0WN6DLIu4IpQn2UZZZAXLqPXxYx0cE5pMMTDiu/h8vpa
	 aLOnLvcmyZubUynkL1ql4qHF5Oixx6i0Xq9ZMX2cgasBzYwrVsJmY/mMik3d6CTlcNOAG
	 4FCUkivdApa286yVD7B7D8/VBGRqSBMBO1vA1uh3qHhe5tf9hoj8ftdmTjb8PTM+93A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
	b=P2wvSiklIGj3F+ouE+bbnge1GycOn8ic3MXTgm4MmHka062+jT3T56a5zFpshvaOOXZt
	 iBOUFVDbTdvmpicJWjQeIVkbYgq0b8UyXEJF0u5EqvtFB8zTCbDUawcnC3RJUYEOQi/Wf
	 A9oa1q0v+gapRtBXcrl2StBcrKMRCwI5/igb4Z5zuwfFllSJZ71e+CJQ2/ZMiVw13I2Ik
	 ozRI+WqkZAe+VImcrjSn2+2nftALh3VH0HegLuZH3K7noo0o1yuIP9pcoEM0bMo46n7vJ
	 7tDmOlh5khrn/9GcpmLRKjzQ3hRw9ahsXOj94c4HvgEQ/kTZXi0wJ7OoKD3/uhqRySA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nOVN/FcW";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E741606A695
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E741606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOVN/FcW
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so4602125e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501698; x=1798106498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=nOVN/FcWsp+A10cLnc5/uRdHAsyxyG9Uj3rm6wwOP5QOip/xKVztfJ7AKNesy/2hPF
         IXxwgbQKV/gqSI2uRL2thuaNC05u7k94UPAuv5rwDXws4bW8NV3YLYukH/jhp/rdnYnt
         kOc41qM9R/EhzC/o6SnkzgGOQCkBMEHEtQPL/jt3KlBGQ3mM78e5/jNQqrnM4JnqIXYA
         uUgg2t3Q3ZmjedcO3FF0UAo06kTaX30EjSA7lVElqCSHRiVEdG3rRSwiKjSOGi1BUUeF
         J9oQ/RrmgN60/LhKKWdptvuEFJvro9YfmRDayudQg2j3Z10S3XjiR0K/zp5gGGaoVzcd
         12VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501698; x=1798106498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=C5Z4XnTqeER3DuBVYDMIUJvxtdkwUf7NnQzE2UxXrUehwlrkQwVKK5XbdAzpEm29eS
         5JT85LB+S7J+mRMTadaXxjwLCzoLCX8/6EzD98Z2ygrcSnB6VR5iBe58RgCf2Aicfuwi
         Tvf2XQtVkZFvnT7/gbX2XRPrDg72/a8ZzjHO094rFyhl1FEGwbgfNnQmIdtLfuDNuIWv
         VIS0NkuGIjrD0E8X7LgxzS/+aF65qj/CNHgw8tfApKDQR4VlVMOteROXIm8uJOoTs95a
         HCR0tjKatbON9kHX4CCZmHcG1iNBJJkav4mhVUKuMyWCpycAxTX14pfTyxHb8cd/LmUj
         Rlxw==
X-Forwarded-Encrypted: i=1; AL+hErH/ZdtqoDa7ownjr/fQreqejAzjp6CIsNz+ppf41eIV8UNDlL7R3jWOt/PL+knoW3pFR/IdpS9Poh5KLRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOVGFxUTwtWlmM+826YxSBYmaSYHh9E3LYI41VKxRElNowBP6w
	X11sx6jLLJoIIAu5u7iDpOILo5D+XGJdxC5x1kL/gVw3BhOSqpZe6VRC
X-Gm-Gg: AZFdTZfF41ekck6ugTWJ02h6DTkKb8AZ/eP3hCD37IlN925wUUFKpv/AT1Dzvo5O3f2
	kpZfQOo7psGp4vWB8J5QGGAoYe7Z6B7Jvq9JDMEYrz4M4ZhcudZ7JPIErRbwZonLAEayNapLc90
	TYORB+PNGNZVktry5EO6apcAPz8sIOMhYoYrt2zAhB96FLcymfg6c8i9D6Nk7LMaCAh3m1F/eWi
	BChfK73i8qeAzTSPzHQsEqS3lJMAOGVwa8i721/z2Sy+cWf/galRzcR1g2QDgIiLIPmuHKR6z6g
	du0kyWas6ALBPvDmUreA5pwPlndYmEyivV6Enwotsl2ZywLU0jd3+ycLR3aeihMfsdAqoVwe7k6
	XrszL3K1PZZxnj2/mc3qgSjHxrTyGJx27KOXTL4KU+1+dg6rSgbn+2hIxmNaefO1WCxQ2TLo8kP
	aSK2Kf+g5myn5zmgm1N7MGKUucb5IWVYcTz4OB2WwUlJkSzo8MJKJ7p12zq9znA6/YU+ajYZe8g
	03PJZWMq/rA0z2hcM2loXctIvv8IhAfNGXvc0M3gxKS/2cWvC/1VDO0AoQDIQ9diphdbt/wmhGL
	VkZxJMWV1rcfwTj1clGM9DXr+BHheQWfG5JzW/pvbxjPsELJ8ejL460QpAUiT1Qe66AgN7sg
X-Received: by 2002:a05:600c:4e13:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bda1a5d669mr6088465e9.21.1797501697625;
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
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
Subject: [PATCH v2 2/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:29 +0100
Message-ID: <20261217100130.2445917-3-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register: it reads 0. The port type is then not fixed, so
autoconfig() runs and detects a 16550A with a 16 byte FIFO.

Like on the A523, each UART reports its FIFO depth in bits 31:8 of the
FIFO Clock Control register at 0xf0. On a T113-S3 it reads 64 on UART0
and 256 on UART1 to UART5. This matches the T113-S3 manual, and the
TX FIFO level reached when filling the FIFO in loopback mode.

Use the A523 setup for the D1 compatible. The ports get their real
FIFO depth and the RX trigger thresholds that go with it. Like on the
H616 and A523, they stay in PIO: v1 turned on DMA, which hits open
issues in the sun6i DMA driver.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 1c953b7520aa0..61661dc3f4e86 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1102,6 +1102,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_a523_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
-- 
2.53.0

