Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391753;
	b=07n8IojvBcn4jS3Qg4ucPSMdtlfzWmyG4SUiOxXgPt1Y8TJH2ZFcuhzKpbJyOu1m31nR
	 rsa2KKkApOzAoN2JC5Ps/QzhrZlw/eQrVjabDlb2JmEWv3jtiGupsBfcF+aVib+Nlp9lv
	 SBfuzVWz7QPqvwZgO84Gr0IZmmw1h4T7cir7P0v3OtlGdLMCMjojAIAqbOvRIeAUnZYQz
	 +xWmrz9uEvh9IdsbnF55sDoPHdR1hYMecHTh4HHErNKA9AzUnzl9+r6Ewn54rtjOPofH1
	 ahxYV49ESy+KEfSIOSV6O2SyNJ+52gLArjaL9JzsO9Ru2G+AzKhWdgzb1rQCFhjaPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
	b=UfxdapQ95HBm8ayLXwLNiprggNNxImpsospBZQaJOsxFP7/Pmkx0EQLyZxWfDx7lRmUK
	 D0qd4CgIjFhMNNRmbuHWEMAG72+JZZpTudVicT0swUWiBgGCNg/hgHMAahvAFbknDN2ro
	 tAQ7DyhbXz3MLoiNDb3OeqcUQtG3RVFD53029HTQxr9a50bHbSQh0Fu2kIyNnEUT7T6tK
	 Y4Q8VecVc6TEULvsRMF/hYuNSM43ZsIPZaQXhCCwSyBzLqHZfSrWix58SvEWzS0dCxlls
	 hM/u5VJUamWYu8zulaTWn99pDpyMLmggT9afw3Ba7GorIfqimdEDmwmvNK2obdCE8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs348Dct;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8360D606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8360D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs348Dct
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86443cedf93so747278a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391751; x=1797996551; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
        b=rs348DctS5o4dIVkVoO6o0Ns/nn9hg1Z1muWM2D340ojH/l25J3YPs+iPtYJaC4bnr
         w1qPXt4JB9RwZDmmpwACodixO0AcoWGnW/yQXfQqOdJIlkkV45AqmvKVfLWr3b+UPeGr
         v/1Pl1vQeV49S9THyGv9IUtN0OuaGZAYv4AlDpJLXCu0aod796qQfm61fr0N3dAHewXT
         6PSJi7nR/zlG3AJQCp1SXjERIeFOok5TUfddjDUm9W2yL1gJdMLCUvznxMVXLHo0c5RO
         9FIQLpJVt7r2fXsK2Ui6S+IrTXbMSAAyTEaxnARw4sNivN8ZkFlS4o7ObElqs+tM7XiM
         VK6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391751; x=1797996551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WpaVeqh7lAhV1oZS1dJ5BnRfOC6ZYfMVXBIOfuC6mM=;
        b=VDLSWG8zQCZBp9H+0IaFcw+07oYhFOqvGZpvU+Mh9IiVxd/tQHMxc/3v5Jro2Yhl9R
         nBVNymg4iV94mOKxK93+J9BZJFrzahUoYm8VgbcSKw9DujesqDS/dlXJRaKuqpwx4Y0m
         l3DYl3+wH7yiToD8PFZTsHQwolOyyqHcuO3kjYGnAUDonQqQFCZASJOsRjd2q5GvsCql
         NZFlLQEaNPRlseBmdYVCdBvV2SfOA+hzgwmFLLECYNiNlwMCi85EWadMm3KUlhjG2PMG
         FeWPmgngcMgvJ+BpEWsSibCTHQeVe1y7qOfR5Kg8Fkz/DpfHQPmeHfF8xGz0WZn+bkKa
         JQQw==
X-Forwarded-Encrypted: i=1; AL+hErFpppQdZqS8uS3Mjj9GCXxegEYCTShQAiMlQbLcVNEQ3NfAXKVK8WrVJDGhY3lVTcuA14ZX74XzLrx5XzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uELfmsOE8IQGPlAL6N+KnRCwzsoygdEUBcB9Lr1FmsCSH/c+0EX
	befzwar8x7+6fhC1DZEfKGe5lY8C0Qpy8WayvqB2Is6eZ+vlOMGkG+kg
X-Gm-Gg: AZFdTZfBRlb2dcJj3K3KHfDPhOFej0hrgnTayum2sPgbzX7tjZm3W2IE7T2vWXZZHrI
	+l51PvyEbPnr4ODnjxvvCzqQnHrAozoFtWO56EcgWxDQnxpA/hwrR8oOHNEO177UJynllQB10Vi
	2QBPefKQ3MWbXv6lMO6MiDd1/rJOU/5xJqymCFFy0tTpiITGXB6bHiEwewqOWUoF8N47gghTrsU
	tqCks4ok0oPxL2k8wyf2Y1SC6IF17f1MyRiRiZxNuiHgZd6g0/D0CiwLgYR3+KUYYMYwGphy8q8
	HBFgZb4x/OOpoGV5Kw29CCHVzhZBN4/Dpzld6bgeNIkRjIxmn7aWxrjPas+SyAR5fJOtl6sgmGI
	mzpIinN0gh9vwtXxKZgXmgVOQMAw0jmaexTB8z17K0nZ4k4tzkHVfT6QkRnPVuUb7ldyyMhNK2G
	HWrrFEebEjgDJpgd+g6S0ET5jVovI/4C3pFH1JSQC6tKqO21pKAi/DJgL1tQ1cw7Sj1gaJDPS2L
	NFjFYNoiSfJoiQPQ5414PVmQ0gNBtu1Igsa0cDGLSTTs4ZwJ9+Esyv0z90dr2HwEnnxTzD3X9N4
	tIpk9wGhJjl3wh1DOvCpQ2ILkQMo99ayIdt9NZlpqfy4uKgfMUeu28kPcwnRYlH9L91qDfZ1sqt
	yLB6uqYvto/Tm2BDMzyxOwmxiSKSSFc7lX+yiP/4Qk1dcXX9KEIY2+HEFCMpcwrJWZoPjSkLjWq
	ogFYpDQPlgYBFehRmP+cs4l3xpcsl0sxpdfc6YyuZSpKwLnQz9LCa442WDfBAHkRC3efLjcaIlO
	Dgk
X-Received: by 2002:a05:6830:3496:b0:863:161f:266b with SMTP id 46e09a7af769-866196a3a47mr1698409a34.6.1797391751501;
        Tue, 15 Dec 2026 19:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:01 -0700
Subject: [PATCH v14 04/13] serial: 8250_dw: select port setup through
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-4-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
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
 drivers/tty/serial/8250/8250_dw.c | 48 ++++++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 06cb9dec0db6..581643698c89 100644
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
 
@@ -655,7 +655,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -666,7 +665,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->type = PORT_16550A;
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = 32;
-		data->skip_autocfg = true;
 	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
@@ -699,6 +697,34 @@ static void dw8250_shutdown(struct uart_port *port)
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
+	data->data.dma.pause_for_dlab = true;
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
@@ -833,22 +859,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
-		err = dw8250_setup_port(p);
+	if (data->pdata && data->pdata->setup)
+		err = data->pdata->setup(p);
+	else
+		err = dw8250_setup(p);
 	if (err)
 		return err;
 
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
 	p->set_divisor = dw8250_set_divisor;
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
-		data->data.dma.pause_for_dlab = true;
-		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
-		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
-		up->dma = &data->data.dma;
-	}
-
 	data->data.uport = serial8250_register_8250_port(up);
 	if (IS_ERR(data->data.uport))
 		return PTR_ERR(data->data.uport);
@@ -931,6 +951,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
@@ -942,6 +963,7 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
 	.usr_reg = MSC313_UART_USR,
 	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {

-- 
2.53.0

