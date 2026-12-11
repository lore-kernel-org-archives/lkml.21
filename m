Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012851;
	b=b+gKPcMuWYt+C2Vrr3XAK9tS91Oqtumy38CPmTzXfbpRoNJocHA24BQ/G8j5RERx31G6
	 0njeccd0s+8eYTCzvr/BO/3xM9BA09DqAnn+INxPQCSNV8fYlbkc5Lxu94SMYJSBFfc6d
	 SmMmCzzEfsL5cmmSEHMgAF3USXKxNYbgsbJwt7Yeli36UJHj1lipnbEFICvkqM8x67bwO
	 2O2cjOYxMw2Mld8IbQo0ZIDBbrVoKFAIdQjN28rID1fA/l84/eAv0Fq9Ovf3kVkSqOz/W
	 xunH3uHY2rWxImyufTYG38pjKy8aqI3d3HjvahXL/rbgrp7Qu/ijkOHbKkNhJbOSJCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
	b=oBzCj8ebYPHa2qz4p88CI7rm/p8D34/Y999cTphkEjtRkIuJeYfX3vp2LsyGySoBXdta
	 QDIURrc7hqKcJ9YXC9BtsPShnRpfYBd/kTe21a/BzP/4dRf1ZV/pLAY47SkbO1NNCb5dt
	 SWfiRYULy8iptclfK40nKB45y3iTffXdCJD3GDny3gY92v0m0ckgr+wFdgfuZh1Ut5qoI
	 l7rkwX2AiYnyPgTUi1nqh/q4iweCK3xvNh43T3A5V7v1XmwWDOmzASXJzJXTN5UcNBCaP
	 kOoGHwlNUB9bHjEp2/6eZ/cTlf9as/PX3nbc7qRbyp2BlcEX1P24Kyx61F/YnqS/KRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnTYq84u;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1E060A3811
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1E060A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnTYq84u
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8633b750a19so713353a34.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012849; x=1797617649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=AnTYq84ujoC5xnQ4KA261SLpodqIQDkfw/3+qWSVrfhL11WH6bCwYfHOhXx0s23PHR
         DDORhzwsrMHAm/O8bQzq9ZQP0lVhWhQRH9xMPHyOq/eCU3Gb54hflJA9ln2rXGOGdmlt
         /w10rEatCetJ1dkGKwFr3S2OFFbuPxs5peWpFc0fgSild+tgavoEtDJ9PYXUBM65BkYY
         rob8Ja3GKQANpEBchUldb6INGPGa/U9V/uACPf+QW33r9DJ5RzoeDz/Rwbo4+r9bxg+8
         Joon3vGviNBrOAVB5eQiQjcS3StB2NttaNwUxKAxPXPkyS4MUiJNMi8wRrJkj25aU/os
         n5Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012849; x=1797617649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=b1Y1Ddpk8Be4gfk6Ye8rfcbwWyZWfroi64xfQhrrutIy2hVRri/aJeAT7bxngU2XNC
         r24cWFwpP1ldOB0t6KWdGclkisaUdHqpAWNirguQYbTw1TAmkNfhWywbHdWkfI0CdvN/
         NlEt0U6JvVNbcrOMwrjKCMeFc9C5pO9QXiYLSz50KCuzvgX7rUgM7KlK64qNEGqjgfHy
         ft/EOVHOSjk2ObFQ0UhIMcDQXI0IMmfqHaN4DuqZ0qLxv3/g+benh9j4vUdz5gqnqmRK
         H2uJmR0eWw/AiYGDj4sN9CKM13aCvLrSYHl1jbD4O2SW1EbBQf6IGm1BdxoV+eYP/gka
         YS1w==
X-Gm-Message-State: APuU4Z/aiuNuJKL4gJQ/IOqs+f3AZL8Wz+M9aw9D7EJicFr6Hyvps8Gr
	TmiObd/hf1cCXF2vvAISdlQhqhEPFX1NaEIaO3G5qLrPMvwFJ8Ktxmqn
X-Gm-Gg: AZFdTZf9pzh3y11DF1NyBGIsRK9IytNMQmOWyk3rKl89U4j9hkbj8KoCY7jr8q/W2Zl
	f9ndlAj949m/zNt51ozU3mX+XPbc6a/1vO+lioqAB4gSPPXRF12ZNEikLa4h49fiU1gUXp33DnX
	REmiOIDbF7Qnl6UdOLCwVpIC0yjgTCWP9RgANHhw7vEZI5sOQj8x1Yfgy6J/YsF0V4yWavCf4RV
	Ltv8MfE2bUn3+TxcV4xlaS4510VU3oL1bNxdYCHTCXXOTcj1myCFKV2TPxVyuK7qPKd5UZj8wb0
	3ufVnn6mJ1Z3i3R9ONW6IFDAunHL7MbnJ7xOsd1zj0EB0wlIBQfi/Gj7YbYYV5OTF2vFYAWlCco
	AOSzXBkf3qapUOl355vaDZ0QvweE74mXgHr14CygT0gG5NB3eDe9Ck9iXVc6mjl2iHyM6F2vfc6
	PAsNz1trWoYbV0mKTrY86d4jriSYce5WUEfrkBbg3iQL3MSXooXTYnxqgUJzPy8TPe0KSj2aLm5
	0Z6Inf4XtG4r5rPYzwjaTGj+rLbXbuVU/Zs68o0R4Yg4mUFP9CJiYjyToXZ+rIPUmy6LpZB0nkU
	iZqr+qkscPCPvI4bI0wRroEZ5L/7kf433KLMiULf6yMq4rODfFKvtoX5kv6EZ3dCB3d4EX0HqkF
	htrrVVIdWSNpXY0t/WQU2ACzq5gmUZHWYd55SRD/JsrSOs2dE33m/ZefMu6qeHEZzHAb14WNHJp
	VFp8J/fx/yq0bQdv56oHsvrFpL26rplPW2+ALani/p3pGf4AhICoMIRcSZBzohjGDwIDgcowLft
	es=
X-Received: by 2002:a05:6830:916:b0:862:9deb:85c1 with SMTP id 46e09a7af769-8645bf4cd66mr4431846a34.14.1797012849524;
        Fri, 11 Dec 2026 10:14:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:01 -0700
Subject: [PATCH v12 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
 depths through FCC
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-10-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The A523 UART integration, also used by A527 and T527, has 64-byte FIFOs
on UART0 and 128-byte FIFOs on UART1 through UART7. Each controller reports
its TX/RX FIFO depth in bits 31:8 of the FIFO Clock Control register at
offset 0xf0. The field holds a byte count, not a logarithmic encoding.

Read this field in the sunxi setup callback when platform data does not
provide a fixed FIFO size. A fixed size takes precedence, so H616 retains
its 256-byte configuration without accessing FCC. The probe has already
enabled the clocks and deasserted reset before invoking the callback.
Leave the FIFO clock-control bits untouched.

Use the shared DesignWare trigger setup to validate the depth and build
the FIFO-relative threshold table. Invalid depths fail probe before
registration instead of producing zero or truncated thresholds. The 8250
core derives the transmit load from the discovered depth.

Select this setup for the A523 compatible. Like H616, this integration
has Allwinner-specific debug-divisor and RS485 registers overlapping the
generic DesignWare feature probes. Use the common sunxi PIO setup,
BUSY-safe integer divisor programming and software RS485 handling. Keep
the APB clock gate enabled during termios updates with SKIP_SET_RATE.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 48f783651581..cbaf712afab8 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -44,6 +44,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -63,6 +67,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -666,7 +671,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
 	p->type = PORT_16550A;
 	p->flags |= UPF_FIXED_TYPE;
-	p->fifosize = data->pdata->fifo_size;
+
+	/* Apply given FIFO size or try to autodetect it */
+	if (data->pdata->fifo_size) {
+		p->fifosize = data->pdata->fifo_size;
+	} else {
+		u32 fcc = dw8250_readl_ext(p, SUNXI_UART_FCC);
+
+		p->fifosize = FIELD_GET(SUNXI_UART_FCC_FIFO_DEPTH, fcc);
+	}
 
 	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
 
@@ -915,6 +928,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_a523_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -967,6 +986,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

