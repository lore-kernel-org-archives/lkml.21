Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237748;
	b=UEX7MWmZ1H9F0vgm0a1E/LpwiFBv6eSKB55lYa3GRodchnPuF5czFvJ4bfqHC+MjuREo
	 kVQYR/4vAHkI280Y5ZOq0H8gkYRjW4v3q+L1BpugA/0+xHu5wxJTInk2yqrlKEmI+FadX
	 aXnHwcrIOC/c9T0Gn2k2ohk5iaU+VpgfcqqX8TEL8qS8giyI9rYm9HrbKxng6kxGGXnoU
	 52KhGDAlx0KGpXP1pgtbsDiU29jyoGFlZiA62P3QiqbFwdKrAWDCdvfkWJ330HJNxsY8y
	 znQuVla/3eAODUsck0t2hWvE3ePMeizRI/c9T8ZGc7lQMirE26YZcKhfVm4kccG0QtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=moM8B4wYOQjvvClqIg2zLeRgJDQZsg8KCwwOuG1MbLIO92OSqoMtQRa/59RtQZ7TxhCb
	 WDZ+fDDJTtEETUFEmqtA1aXmsROuPM1lolcxEJnYG32KP9U3sLeOvIYyr7Q9Vm7RWgLsD
	 mT2Bpi+L/KVNQJzACXEPhui5sg2E+cscLytjKKZHV0n0fIrHdemkgPEo0aakdv/M1r/OL
	 4IGWSAehq4d3DeDxIoK4oUH3WP+ruAKZeFSepAvI/Wa49jF83ium2AHUZGUtG25Sv345b
	 Q3p7vjA3iUVthIew6kTUmBnG+xOzYXOpof8U/kNNdHi8tKRSkCXeXbpRYtl5wIVAtuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myVetdJu;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910DF606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910DF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myVetdJu
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4a85c656c58so1566894fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237747; x=1797842547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=myVetdJuX3m6tKo79qCTGwjkA7zGyRHau5471Degdg4VKCcb/eVPxGgteGgteiY35H
         ZQS6jNL7nKSzZkpzhNE+t8kGqrKIGJY15w+8cylRqCIH6GaHroxbh8/Gi1rTbgacwOXk
         uHRIKuzHqbJmpA5O45U1q5eNgJFC6LKwUB79GD5Ifv0yXD4WwJzW043LRru6Hr15+9EW
         9QMCvwLRX2TjagP6dJY6l1oRXwDVAhBSsijX0DegZoDKGBWb7AE8IqwkV0bYDqm1IjT6
         1xnWod43m1q8XlZuAcyO2Gn7kt1WHeVwBy2zq2XKjlHtqdqQUAxaPRI12yd7j+G7BnjE
         LuLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237747; x=1797842547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=xkD3BMGKEc2aSGuDQdc38rRk437Lb+YZEm3xUMfPNmS2U3T3miE5Xmc1Y8jw1C+5kB
         f9MK7dRhIoCi4OdSGf1TS8NkKcYvJeEMqLeSuTa/jx2ppl3OKIYpaA5zGALmdolROQ+g
         sAaevD63PdThJCotB24gKiAjD1IYuOuYF7UgvNvdr7f3RgEnrou/BQWMMwEYBFS+obYn
         FMf0npUy3HKz2g4dBEIMVIH2h0XaoAOgsa2wxNoKOTM9mIeazPrFVbJvdo4TrhZvwyoV
         Lv/WT5H6rKcD507herjUKbpI8RNS4lwlWFRAoL+yDJ015qp3s56NYYebr5c9j14txiOr
         xTsQ==
X-Gm-Message-State: APuU4Z8WKDScjalyu8hakt2VcR2YP7wZmz69/ds/qCzXJbUTPoNurkUT
	conZQX5xIHmI9feFu1VcK0QGVFpln1eK6kEHdSXHdTvhpdpfCI9ACDnL
X-Gm-Gg: AZFdTZc3j/Vuf1X5lQak8Km0cly2H5yW9UhXTALDbcWOWMhl8aAA4Q1XZjB4nS0UFOx
	lfzqWgiFzsUMXwz9pxg7GTBVI4LzWgyoiryO85y7YgicOJO8el7sLO5WnbwTxj1LT5sMqRM42z8
	U21K7FRNG/sYPsOqoj+m88exDca3eAflROMxRno+CSUCV0qbn8dfwq0LVgcwxaEAN5mFcRX7ijK
	FsAS/07QBWOZYal86evWr9nfCN2fDd3Y0Ceq53MrF0DyDh2NZ+MlqNXAdT/J+cm6BIFtpmq6UWf
	1Xp6BvzCXzH4KcLJTQqQlV5jsnbdOI9VS03Z/5xJxtybcOwwFKhQ8VSJ2s5jE+RB/yiAD9z1g2B
	xO4CkoWHQThPc2wvn4sfYmmv0py6ZHz2Y9XFTJOlnU/bXI3bjkc3sjw5kSiEhJcWTQoo2puGfQB
	hy5YLcYaIBz8BqS6loQlv+JOnxfL66LniFuLN02rE0zr0kDWhFaOFeTjZ5eRFiSUWJRyROyNQP/
	v+O7PaNNc5HapBm+8A3e7560nQfBYviXi+1NDcWl1Kvzve+Ok90A/7fjVBDtKNZscepU+9VKsKJ
	6C0yYvqTxNKM5b9NwLUjINGsVGhXkQnSkn0SAM3rkQ2Mw3TmGMioyX0CyqSw5LNkTavZkBiVett
	ema7ZEaqvIZZgC846illXZQwDmxhSCKDBb4C8cvzDhCyL9lqdTheQl2vH0Op6nKzZEKKibWz8kX
	ktkDoLs7utSGeBEAuFsxYoKQHKCR2Ozcco9BpaXsNHtkm1ht2ajHVt8ijO1k/+0PcmuRP/ksZM8
	RTu
X-Received: by 2002:a05:6820:1341:b0:716:c870:7eeb with SMTP id 006d021491bc7-71c5fcbf44dmr6496073eaf.82.1797237747468;
        Mon, 14 Dec 2026 00:42:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:18 -0700
Subject: [PATCH v13 03/12] serial: 8250_dw: select port setup through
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-3-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Select feature discovery and DMA attachment through a platform-data setup
callback. The generic callback probes the optional registers and attaches
DMA when a FIFO size is available. Integrations with a fixed configuration
can supply their own setup before the port is registered. Allow setup to
return an error so integrations can reject invalid configuration before
registration.

Replace skip_autocfg with the Octeon setup selection. Octeon is a 64-bit
platform and continues to skip optional-register probing while preserving
its existing conditional DMA attachment. Select the DMA setup helper
directly for this integration. Keep generic setup for devices without
matched platform data as well.

Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 44 +++++++++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 7d2920106f58..a20adb38e046 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -64,6 +64,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
 	unsigned int quirks;
+	int (*setup)(struct uart_port *p);
 };
 
 struct dw8250_data {
@@ -76,7 +77,6 @@ struct dw8250_data {
 	struct clk		*pclk;
 	struct reset_control	*rst;
 
-	unsigned int		skip_autocfg:1;
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
@@ -596,7 +596,6 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_out = dw8250_serial_outq;
 		p->flags = UPF_SKIP_TEST | UPF_SHARE_IRQ | UPF_FIXED_TYPE;
 		p->type = PORT_OCTEON;
-		data->skip_autocfg = true;
 	}
 #endif
 
@@ -631,6 +630,33 @@ static void dw8250_shutdown(struct uart_port *port)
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
@@ -765,21 +791,16 @@ static int dw8250_probe(struct platform_device *pdev)
 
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
@@ -862,6 +883,7 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
+	.setup = dw8250_setup_dma,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

