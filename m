Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533930;
	b=OCatP4wVuZDuUqjB8CXxEUxdXoWUBXw796x6TLWUs8ZRLCA8unhbbU3MwPjIpOg21Nbv
	 XFLVD2ZCWtXPFDbkSiB4V8zfjaX9h9fnNfttrsgfiQzHpfQUPrTEZq2/0A131s6JD79C/
	 Zspao99JSB/3fw/9TwE9Di5Zn7K2VOQkMs8XKS2VODEStXVzE3snWKVgZfGXt496eycIl
	 Pg65cvzyuDBLN4sN9nZUQUGtIAq5fkEYz0X/iGIrVCKVqSnenrk0YBXXXna29+jxyao/O
	 Mq0eTBPz96/yrGzt1F9d/csFc58im96BnpSeTAnwjf2bqEk2kTcny25pFldOasbp0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
	b=bRFnetgCiDuAY4t4koRGNfwAt/99cqDy59ss4hVPyYYDqY3zyR7yy6oRvg/rn/t3ieid
	 ssp9mVJkXFIrx7URsbmEwS/Ocv80YMlG0xBV+9zWkhzg93JQNVrIQwqRoMRDGkHT/EOl6
	 aRSLd62X+9ivtOhFB5dCCyP7gwQEg8wsx1x8QFSYdIhwp5BkVUp3zC+1uFeH3JY9Eruv3
	 XBBw8SyyjW1OisbvgqYfd45BcW6zIeDDPKYtVD9oARMaPYFm7plIWALrfpAkrxzy4pFOx
	 92h89JR10jNDNJfIArxHHOJYLGwaN6UV/a9omoZSBUWWPD1NafFrZFJn4qocedOCV+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yg2QEnyx;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1080860A261B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1080860A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yg2QEnyx
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-866154e7ca4so497957a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533928; x=1798138728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
        b=yg2QEnyxGzrEI8SJZyNOcQXgQeOxxCypK5dBjiM/XRrmrvwusL0LmM5iPIZd72D67f
         JqJHMbKkSuP+lMA0HeJTGo7INwTOhNWxKZsvYcnzf2M5ugIS3u53atTjOMb8SYsbI4Mt
         gmg444oK6IYJqHFIuGfNqNi20eCxiD3oOZy3SJgW3qJbjpdw/I0Qn1y0/iRWD0THaSIZ
         YytDFiz1sn9qVn4NQMyG0YY0P0JqhBGTWi6bX/WIlC+uvLb+28KRvPYN+WXk/TZkFFum
         a+IMUJ1hjsvfgXzVVm46r6axi6ry5a1L6iN5PP/RNxpYBGf3aIKTY4iNqmfb8ir0/rev
         t2Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533928; x=1798138728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EznLC4BIfPlloA4sqZKmjx6IGxkcTPaZHBMKNjmMQZ0=;
        b=0zVBqNsN4X6nvd+2I6RLTy33FZlOEeun+JNCDi5I6SazDvJ1BdnsAj8o/EcLhkhL57
         7uRXnTdHzLDIaRE2xIBwicPRXfrp7IVfhcGKbDeSQniGWFG8XjigBbnHH6BrdE3BbVze
         F3BCi/MKjxYiPMaKJpuM6JJWfY8/+wZ2yNbtNWE5apATPH/JPdSnHU+PZEg0evEW8jaj
         6exPp+hV0N3fdvbw1NvMgjhdjoAq8WtoFgmo96a8ZV042YKeDaBTzA8XOuoh1dTbz1B/
         VezcWvxoHKCY6nU5n0soyw0DjYJSjnp/O8O4VS0INHb0vtu/fND674cVwOW7ldU474Qr
         iErg==
X-Forwarded-Encrypted: i=1; AL+hErF1MF65p67Xc25pnsmOf5A2DI/kAelwMG2wQ4ILq5pH+ahwSc0SMrHywrNZTF2rBEzad3fbJL28VlYtKVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA3Rxstedhacq19waF373QYZVeRk6Fg5nXT2mnBKORy0BMt/eV
	jKM7+TB3KZW1UNbMGR4I7xUThEPEt/qyqHHMnku9i17aQLDTz1Ei/2hQ
X-Gm-Gg: AZFdTZeUr2lrMhpW579nlZ1eJd8jg6dN14H9IG0mhVXoD8rQ5Ljlwkk2OBSvC8CripP
	nc0TXLt/amCBN/rfSp/mMo23CCeHYyWIDiTSBAVozUbOjBfZZaabhSHZewrjR7TQlMR+yeZqRCz
	v6WG94ncm2LnIFFo7kh5N/+es9HNSmk2hzYjdHmEkmCsTeGsJCx8OmTJDSVj+KVbo7OeiaHwDUO
	9YRXY6mRvvSpxbboWV1FiWMPAF3r2IE9lBX44UBWN3UFiLko04fYRz1ud3ct8Mn7leK2A+4gHLo
	ENseAljGLN85b48HK4GOrV8YtQDFQ4tF2XI9oKcJY0bML8gAGh9H3rX96AYhmER5tQRtecDreYQ
	+H4xBi0Em4F1nd3Ce9kq9Qd7+luvPWapOfbjCISjkoRvVpuHg9Lgvrj8enDWE/eKd/Eg7T8a8r+
	bISYJ/9ueCnZplHSpn8gxhIC8v/82tMCcxiMrLkd5CpdUPtN83/R4Q0x6JsKrDGH+Lj/99oGWSs
	DH4NFnv65gHxPnD0PHtnrfX8mp90jmZSA7eIFrHkkypWFspvUS7mymhUBmJcs0x/NdDEJte3Lkw
	4cyQSnHt6JrP5Jlm1D4Q7juMXK6wzdO4JNcJDCaZoP9xVIDPhpwQh1buY0hj0UFdwUZca8nDI13
	GGxz00nwhUidbtbQoMZSBY/j6CIVTCKCtFHOWfY1SX58Tqr/SV9g2jReyRx1/NWSC56Eue9Xqbf
	I2K3HRgVTAkESWw73BSikw2QYqk9LQ1wNKvK/wdINf02h4uppoCU7LodvTKA3mQOLJijoJnf19T
	GVc
X-Received: by 2002:a05:6830:719e:b0:862:9bc5:5c24 with SMTP id 46e09a7af769-8663044b2a0mr2276339a34.31.1797533927935;
        Thu, 17 Dec 2026 10:58:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:38 -0700
Subject: [PATCH v15 07/12] serial: 8250_dw: configure the Allwinner H616
 UART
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-7-61903c94db4a@gmail.com>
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

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
Use the shared DesignWare receive-trigger setup to describe the 1, 64,
128 and 254-byte thresholds, with the normal half-full FCR setting
selecting 128 bytes.

An immediate termios change can drain TX with interrupts disabled before
clearing the FIFOs to deassert BUSY. A full 256-byte batch takes about
267 ms at 9600 baud with 8N1 framing. Keep the 16550A's 16-byte TX load
when BUSY handling is needed and size the PIO wait for one batch. DMA
can fill the whole FIFO, so retain the full-depth wait for DMA ports.

Advertise automatic flow control so CRTSCTS enables MCR.AFCE, matching the
DesignWare termios path for hardware CTS handling.

Select this configuration through the platform setup callback. H616
has debug-divisor and RS485 control registers overlapping the optional
DesignWare feature probes. Use the fixed configuration with BUSY-safe
integer divisor programming and software RS485 handling.

Keep the H616 UART in PIO. The generic DMA setup requests bursts of a
quarter of the FIFO, or 64 transfers on H616; its DMA controller supports
bursts of at most 16 transfers.

Keep the UART clock enabled during termios changes with SKIP_SET_RATE.
Its clock is a gate on the shared APB2 source rather than an independent
baud-rate generator.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4863aeb0298c..3f57f582e6b3 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -18,6 +18,7 @@
 #include <linux/err.h>
 #include <linux/io.h>
 #include <linux/lockdep.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -70,6 +71,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -140,6 +142,7 @@ static int dw8250_idle_enter(struct uart_port *p)
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
+	unsigned int tx_count = p->fifosize;
 	int retries;
 	u32 lsr;
 
@@ -165,7 +168,10 @@ static int dw8250_idle_enter(struct uart_port *p)
 	 *
 	 * FIXME: frame_time delay is too long with very low baudrates.
 	 */
-	serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+	/* PIO refills an empty FIFO with at most one TX batch. */
+	if (!up->dma && up->tx_loadsz)
+		tx_count = up->tx_loadsz;
+	serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 	ndelay(p->frame_time);
 
 	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
@@ -691,6 +697,38 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_sunxi_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	p->type = PORT_16550A;
+	p->flags |= UPF_FIXED_TYPE;
+	p->fifosize = data->pdata->fifo_size;
+
+	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
+
+	ret = dw8250_setup_rxtrig(p);
+	if (ret)
+		return dev_err_probe(p->dev, ret, "invalid FIFO size %u\n", p->fifosize);
+
+	/*
+	 * dw8250_idle_enter() drains TX with interrupts disabled. Keep the
+	 * 16550A batch size on ports that need the BUSY workaround.
+	 */
+	if (!data->uart_16550_compatible)
+		up->tx_loadsz = min(p->fifosize, 16U);
+
+	/* Use software RS485 with the Allwinner register layout */
+	p->rs485_config = serial8250_em485_config;
+	p->rs485_supported = serial8250_em485_supported;
+	up->rs485_start_tx = serial8250_em485_start_tx;
+	up->rs485_stop_tx = serial8250_em485_stop_tx;
+
+	return 0;
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -916,6 +954,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 	.usr_reg = DW_UART_USR,
 };
 
+static const struct dw8250_platform_data dw8250_h616_data = {
+	.usr_reg = DW_UART_USR,
+	.fifo_size = 256,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -980,6 +1025,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

