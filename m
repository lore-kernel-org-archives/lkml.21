Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533932;
	b=xzcT9VD29hLpZOcIX5Aq8xYESkV0CfbzBSmTvAHUOA8196mQ4dvGg0UQL2Nzjpi2l+Gq
	 sIxRL3I3OpKgzUbYz1rU4hgIyvfZsw7LFciBiC84aoyUaRbFcffwI56jGVmY5A/E+gIst
	 msja1QW6wKmNeNE96zZtenpASmQYHr86TGWfNhRTDjpq4dput2GDs19bOZMEL4Q1eb3sD
	 IRI+1ap5k3hhbrZipjAqkkefSrOEL2CA2kwLaQfSnWhTj8MEQtC1Og2Hy5es0WgJDyj+p
	 Z8V9Xl47J41mlPCyCAtXKTEMa14TFoxEvS8VOxQ5o8j0Ooxa2pas3EQJ3CG7BF1TucQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
	b=aXGZDj9xoPZFrtehivUzgB05wpGHNmy1kRmqL3NZ7enzDMIYpCnxYBqD5Bt1wBBWO8E8
	 bliJLZ4rPCRbu6faMddX+OAY82UaSEs9bfee2XV0f5RHbr/TvKcVYymFCh12+j7IrcGmM
	 nCownhNCVNMK+phPzTwVxPJ8uMtHTzX3d9CZpxCXuj1zHzjo9rtnfxtoImIOdOaIy2wuz
	 Qe7zm2eJMfEDNNbhpsxZWo+ZwkZgnBcv5tjNV37jGriA+rGBKVGhNNAF6ityFu22jn4rq
	 zKXIXq59FEGgOIUHOEaPkyEsm7rSMpN1+2Hf7cpTnTdRdtAn96tGVcJhg0agLXFgo5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAYicwGP;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A78960A263B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A78960A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAYicwGP
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6b1afdf5196so501911eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533930; x=1798138730; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
        b=cAYicwGPfsCAGXC1g4uZ+O0V2+kmEcMtE8p9/YH6+898cBSHo7rFdSGaJNtbGVpVUg
         CPc3ZlpQfXup2Pk7YCri5SelkPwHyF6rxHKm3S7PCu4ydbrMZFs7fUjg+q4Rs1iMo1jl
         wGwwFTI+HcSbWSMjJvvFqVkyGGJjSYFX5MGUsCKh7k0DKmR/ijOltF90Z6IFeiJCk5rh
         hX/OMhG1gMBaFuULDG5R2VXL+hhbTSpnB0YB2Lii822/eWfUUheFmVzIKaTzRWVlswT1
         7Qtb/a1n162IYl53X+s8PmEibini1TfhEzpTU/i0jhrNckl/dypsEMqAlBXzu8vrR+rK
         i3vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533930; x=1798138730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kKHPvVfUja8xTJcNzJUlSiY+UIlIbxkqThjQBLGJ5hg=;
        b=wHUN/BzlhRh41K2YaEcjkT+NgJJaEWAWfNJjYUI1jcm9JMAPNkeuph9nSQMLRvhFA0
         jbIqiXiUHDC5J8aXGo0zi0yzAVNOHxuf3RTpNoQ/wAxXn5/7k0hDI4dI9EL3TFW0zQnq
         Ig8dDKLpCnsBQGKmvEH7FSfiBf/JXG/zuC2/d9sDVN/eezgYHnpsc0BQf4UUFSq48RQS
         iIburtt3J4ZHLcKuMP+1k7nCR65DQa+1YDI8qNBtzEl7UUVG64TOuf4R2FWnOjOdZgsS
         rsnL99obxXIQpazdGO992tWfdQClLJ2O6BaaoTFnqHMjdRCixrhixzXSMnfavUQdje4y
         N6Lg==
X-Forwarded-Encrypted: i=1; AL+hErE2jNlY7k9QywWrJ+tNFzOI3O46L1FoAsmdsSGRUpM2Y8S3aYXEGq0WbMMRBSG3PlnG3/G5SHq76pBc7rQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjaZfyI5N3mW043IUrqcOiDm7lFpEJy2YTXFCw6r8p5imiVrfE
	q+ulmH7JZch9pr0TdXivxvAJtcAs6p/AQPlZ3s11LuHImHprI95SPUvI
X-Gm-Gg: AZFdTZdqawlalhuSs0xgecpc+a3jCtK4hozGZmwRKJrl3UL9AvG0XP9baNJ5x6VAs3y
	81203umlWuPOevEU2U0kgxn6hvJobg5rG9w8W/JirbwbHQOXKYQW/dLQHFxpx33JYNAwGyjU694
	qzPKA0V0Myik/w92UUDB5lbereAMc2Vz5F+SvU5rMDdfspXLriCGxGMvwdtTFRHvKUIHajvGQcc
	dR/EgbdVW/YyUQJnsqasa/vfEBS5ch/4Ov6JKYDVb1ZYvW6KxU6tim4KB/TMEJbRmAPu9EffbkO
	oNCI4dPantp7awRRMqAD5eJMxAY2Yc9horRFbrHPVY1lFAIcS8JhTtxI/wxvIB+JYQPkcyujYes
	nDV4AetM6f9pK6BbfrlrUsNSHzHFqYPoLO2MNUlajCmg5XFM75xLjs5zQ9PymuFKfwEPRMPC4Lq
	cgr+9wU8vOhQs77WBg0wRwdqTezfE9whwpSvlWRVt96qG1AKqtsaPGfHDKqrhx2wH0KHlQGzjsj
	j6sUzsQacly2KktmKu9enzf2vk4I8j3NP4he8FQoi9Rx+EvgnrX5SGpWQGi0Btp2sZYxlIRH8w3
	XS26VpTHNZ47RHCmIBuBI5d0g4IP1u2xLJN2MhkMHbs+dx0NOeB/avzEgSLj2ZZV7zDDMSp4mo1
	ZEkcKeaXJvFnojA2sInNHAiVv+b0PBlgRF1rgkd1K2fJpH9iPRXxxEOioFoLr4tw69OArKgBBpR
	PkSSNvf4vDkZ/tbisREdhSdeIsHL0YQKT0HHG1AI87iZBTV/KgiyszV9fQAmXw3BiiyKZ+YvLM6
	iY=
X-Received: by 2002:a05:6820:6ac1:b0:71b:50a:711e with SMTP id 006d021491bc7-725d510cd71mr2094726eaf.44.1797533930032;
        Thu, 17 Dec 2026 10:58:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:40 -0700
Subject: [PATCH v15 09/12] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-9-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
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
registration instead of producing zero or truncated thresholds. As on
H616, limit PIO transmit batches to 16 bytes when BUSY handling requires
draining TX with interrupts disabled.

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
index 3f57f582e6b3..b29a78fe7cc3 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -47,6 +47,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Ambarella IER: receive timeout interrupt enable */
 #define AMBARELLA_UART_IER_ETOI		BIT(5)
 
@@ -71,6 +75,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -705,7 +710,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -961,6 +974,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
 	.setup = dw8250_sunxi_setup,
 };
 
+static const struct dw8250_platform_data dw8250_sunxi_fcc_data = {
+	.usr_reg = DW_UART_USR,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -1026,6 +1045,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_sunxi_fcc_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

