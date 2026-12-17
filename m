Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533922;
	b=Lt7uhIRWlip1KFhM5/X5RZUh9+A9PuFb8RP6H3xXoXpLSbdKWCMG5SA2hFiWaXK8I7lM
	 n7t/HGdMunrr0LID+0CCTBoap6n1JmmiH6Bdi1PJ/52aUbvQYHh4QC+aYRgwn+kUwX5/o
	 SRwnxBucbDE7N46t39DfqLXVg8EZfGzPuUNl1JdGO9LnucSbRJSaebCIg0GoUaF+hHLcR
	 qM5QqZWpi4ulyOSSY+E13pmCOSGnE47MfboAxG93TvIowMYUWVW5p+NnCxVkN3SGmaELw
	 N911tB2iYgFMBegv9LCiaqi9gSjU/gUecOVnZxJflhv2gjMYkwcQKNcmNryR2mmcziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
	b=2guWZS+PZs4b7liN19GStyQPXiKrzavTlOvsHjM88C6G459kJXbxKvK51ycG1W/dgCML
	 oyQy/Vqock2JatYl24Zqeez4hU16ifjD/bipnZ7TYBPvMfow1K7aF2yIYgvm7hWQRj80E
	 sLAflM3dWKb0PbXRYmYp46MPkE1rYL6Vx6ks65ygvAqgi85PF8g1xdksFMi3feFwrqLIZ
	 npLAnVhQcb8PpY7+xd0fY5FDw1H0IHKvxDe5oXSr3KC7c6blR9gmpIc5WuNZmoWQzivD0
	 FgpepDVCLm0LKHcAF7zSCQ6zLya6vGjJ7hzn38s+SYaOOtt67R7l/b6gUihQ0C0BFIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/dWu7mH";
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCD3606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCD3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/dWu7mH
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso694520eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533921; x=1798138721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
        b=Q/dWu7mHp1asUgVYJ1CjoG1N63qsoiA7aBfs7J3bir4dT0sECA5H7KQV4gey9jWNRb
         cDY8UQ2PU6+rZA6m+An2jgYMnqZIm8rKmgPdwBLELLXfAnmx9BPeZivuBaYd1bcgV8HZ
         tOOy/m3DAtEBgUj5Ety6JQV/quYXG/Ul9WXbK0TOCxnAE5yFKpzVJ8vpYIjg57lCwgZh
         aI+nMsBW659Vvng6zz8GMQ3HC/ahSGKxmqDQ4pUR6YK3HEQYnQbVKp+cSgLlNfx3InoV
         3I8/mg/YZN9ML/kGe8Gol6QL7z3OmzKzXD4HD+UFlV6kcBIV6rF1u/ygqDFE0L9MMF7O
         W40Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533921; x=1798138721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9jRB07ojFA+UVoDWxdGJgB0vHQ2aQX9wH1bYT/5UxEo=;
        b=zDngeZQJPFFnZNXoifpsK2YZHOhHmH75O5l6PSYA2SNm9DS4NeE+Ucj7uLDDthHb85
         3TG1ta5wiOHSBRpp/HAuBI7hw6kt/dkmmncrXupOxcZbBl2wW8NQLEj36s5lxH4f4sf0
         SCPmoKwWNeq+Wxby7xnfLR1lUEICxwmfk4F5tqo0fgGnRHgwdq8MmAUIyPFVNnZQb8d7
         aC5L/kEra3mzWxk1mQpwPXh+wTzp1W3R7SgLV2VvSoGuDqnH4pg34MmEg/78gtVxQWGE
         q0CRveRjG8DpPQui5GE1H6DBaq+zfPziLPPOsXkzEvkVMGhlolhJahiyPTkdZnMrHwqa
         EDEw==
X-Forwarded-Encrypted: i=1; AL+hErGjLKifJqb4ERfW8m7Z1Hc3Md84MRGY3xVCmZqdbHoU8x73P/zHBds1b3F/fvuTeCAgvwb4NtIfi3ZWNsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzx4uln/yRs0JPLGpexo8UPXy60m9+HkQG78ZUK2xNjlBbx+zu
	EyrGqEfXxFpmv9y9Vrz4c21PgFVMZzBi1JxCzNY0IRRfCzu0lkBJwgwc
X-Gm-Gg: AZFdTZcFZlslFHmHHbKr4rwj1zikO2gPgxajdN1KpgbB2+SsONY52iANfdeitCowSle
	ka3c0uGf0lOhS4QB/OacBMa2GAkRTqfvUeAbaZawyhjR5eRAofz3X60zVOPTUZAh6wcJBV/+GvO
	iilgp4vmXTcsF261U/du1trVYsELmrzz7LFpelVFg6kZxYuOeotX9wYfoZHgeiHkpLMYvPMwcW+
	4CIaBYSTZDoQmUyEL9o9LRAF8LCV0XBbZ+6Fwja5mIHeTx80JhUp0iXRvSWE4QZXgxHSUctxj04
	oLcXJTGMZNsTvVeRs5JFsNM3ofQsWENO6Gf0WdlfcFA8J5zAQSgiBgGHsGgjBKFUJMQ9uKwY4Vh
	YDpm8+Mfe+AWDhzMcbj0TvYpa5Ila/9EFjFZimYvAimfeI929811R65YXUi3Yl8dloAF1yUMzrT
	OWbKhWT3bZpGKC0DEWY3ehM0K7Q/7p20BIstxce5XytugT4zpO+QJhF8f5xKgURJd+R6qsLrwXN
	TMc3LjJ7l/znIrIgXD9C1I4v7wRAcyA0C7nCIdYE4d9UJHbvHLuhPb2l/dfubyZTTqP9ixA0svB
	mqeKskZPVbcImZ1zZA4lQoLXD0r29+/Hr6SxTiyQ0uyqdg2mJmnB/v3V20dczNyoXmCZscYUEq9
	J7gTh0w027dzREfV3bbyiAwZNAEuw4nvt/8XEDYxmwTEUToNXV37ojXKqbmevvsfXMt2vnyUh+D
	Fs7aUbuef4bXwrJ9wwjMMOW27OrsjtegC5/IJQogGK6WxpZSQZv0OhmxJi1FzzNoUd75+5qyGBb
	cs=
X-Received: by 2002:a05:6820:1393:b0:729:a3d3:96cf with SMTP id 006d021491bc7-729a3d39dbdmr3418eaf.62.1797533921187;
        Thu, 17 Dec 2026 10:58:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:32 -0700
Subject: [PATCH v15 01/12] serial: 8250_dw: select port setup through
 platform data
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-1-61903c94db4a@gmail.com>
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

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Select the DMA setup helper directly for Octeon and MStar MSC313.
Both skip optional-register probing and attach DMA only when a FIFO
size is available. Keep generic setup for devices without matched
platform data.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 46 +++++++++++++++++++++++++++++----------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e4c46d976d7c..eba531b84802 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -71,6 +71,7 @@ struct dw8250_platform_data {
 	u8 ier_mask;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -83,7 +84,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -622,7 +622,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -633,7 +632,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->type = PORT_16550A;
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = 32;
-		data->skip_autocfg = true;
 	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
@@ -666,6 +664,33 @@ static void dw8250_shutdown(struct uart_port *port)
 	d->no_int_count = 0;
 }
 
+static int dw8250_setup_dma(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+
+	/* DMA setup requires a FIFO */
+	if (!p->fifosize)
+		return 0;
+
+	data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
+	data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
+	up->dma = &data->data.dma;
+
+	return 0;
+}
+
+static int dw8250_setup(struct uart_port *p)
+{
+	int ret;
+
+	ret = dw8250_setup_port(p);
+	if (ret)
+		return ret;
+
+	return dw8250_setup_dma(p);
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -800,21 +825,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -897,6 +917,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
@@ -908,6 +929,7 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
 	.usr_reg = MSC313_UART_USR,
 	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {

-- 
2.53.0

