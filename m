Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012843;
	b=4I/w3qtxoFos5jmVfOnOZLREjv9h3NJByeytixrDqy5mgnNr4XJMyLFHRLNIFqj/J6MD
	 SB9vOOjj53IbOv7hYSR3vp4edFVE3KFCWNSt2WvsdREOdihUdI95eL/3bLOPSlhfu1Uvn
	 fRwaWQ/TMmnRjcUvH425dbKmaUNdQraLip7ZqTqth1Nprt7/8YuDFEYAFRn++Ley+Ynow
	 /nH0/ntwCtzoXSkPgZsq2Y8H1IRlsPLem4UO0P/rb6dCrHoQIkDwbxP3IaylvcSdtnXD3
	 zLC19S6QuIgkUUKJgxaX+CyTVlO0tl9GBoXGiy/aCmYd0zElEk4nuqT5muGkdckHpFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=AZh2Pd5CWhFgU7+v1Yx5FrZsWmlE/B9hvHRmYJjgT+p8TH2V/4vtUpHoiEjtmnqkurrb
	 IfnZiKPVkRNfJ/D00vQmr3UxtFCyn+rJW/PtgiI+c1EWYzwd4a4icyr6vQHmhKFa35UXw
	 Bvv4VMDfN1dfaXK6kCSDxq4PiPpYaDQGlCtilV5vOBhkH19qc268o6LykWgE48/FOeI41
	 +vgJiRHbXZLJRbCgHfPhZvHLPv13hz4F0POExL9p5iWf5Ndx3V2dXG10vY89QJt/LVfDf
	 lwFV/xDZFw+M8iPRAzbdbUPO+hPkmr9tGqx+/RGHvGgz1EMdiuM9j5+bZ38hAxCZtDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtjcUhsK;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ECD606A686
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ECD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtjcUhsK
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-70b875f6f1fso1635333eaf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012842; x=1797617642; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=jtjcUhsKmw3H3RXmM1vBOgWEn+t6puxcbGewKmaNxhE4kBDzl7OBPoCXtgxBseOdMZ
         75at2UGlEzv24iNM+eLximWkIbgURPnXCTIJ4kZaDiityD/3LpmPWU2Caqd1BNjZpg3X
         pW2qAxmGMBh5lpUN1oeweCKfy+g8GtLMIxKkiFdGozBx4cOLWmIjjHEoGR8rIh/7rLzp
         TAQQCTSN7wgpYFMK7G/RM2bvgsxwaMixEASu2f8pdDo6YqozjFgXQldys/W5YNkXN7q0
         k9eFVhvJiSt3l5ahZbP5MX8GVO4GiNY16BzOQW3n4pQHndJSnjUntZjtNQ/Fux8bkG5T
         StkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012842; x=1797617642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=cke40FF3kiP7coXg2HeWk7eHgxje8VIZz3oqXtdLU6nAJIBZW+KyphKbD3+aX1n7kw
         VOi8Goc0fVMWDc15XbuQDrwoCdWDDZs+K1LXkmsr6wEhshuDUIxl2SFMezLCSWZlBH01
         lfUakEycBJbGBHhhdfXs7ID1a7a6Yc9x/M7L3WMPzkkRrhuJR+032+XoaTXRU0Q+ytrR
         FFxzdoVZLJp4UDKend1ckYrD//FSQPepBhQcVk96/eAV72n4chWKaJ9gCez57kdqC5mw
         RxOHfkvCgHp/HQN/3hMxve7l0VrUGeXa75x/V7SpmA7iGjTRejkDA+dhazpb526ETOmD
         Vkug==
X-Gm-Message-State: APuU4Z8hnXyFBxDG+4XD3o965BbfhPGcy225JvkDkUX6KSutSWO/nmWH
	ol7CeJQ+Bd5vYAgeqx5v8CGOyrgiZXVM3YAKdhWHxhhQy9Do7tKtLLBc
X-Gm-Gg: AZFdTZfy60DwdhxEiis+G0nWKa/A6yHH8PO9thkPQlKLpPAKrR3au1/Ib/h6SpzEZkt
	qTsy5ojpobqqatXi4y2h1B37kReTZtfPQB8+1Qv07Ux8zh5L6itbIr8ecst4hgT7FFAcl9nfofI
	iXWlQ8tGMtiX58bd3gtPx6rZEaoG63WZGr95EbRKbu7JSI3aU43wySMUg6d4yIMwAaA/WuTmmT/
	EU6mN7hAw3W3GLYStNlAh5JYzW8VDcNAAnkxhN1FK/haZfvOL0PtZTMYou4/Wrt7sybMrpxR54K
	2VCci4/Rsba04PnRvJuHYMvf52OqdovvNaBIQgcfCo9Urhd4sWvjMcq9/l4fYPCk1d4hpZuukqi
	IMsblOArh17BMEBML9UoTPasI3I8fw0g1LfrTi91uA7yptxY9Fr/VrC2W6q1sbiBeFRK/Y9Ey1l
	GdDR4pKBGfk66jfN/FbUyFIoh6LusAzG5jmGmokR9ngTvFW+2ioem5/rKb0Zv3K0+d6vmlsX+UU
	6EJ+6wMAk59hsdUST7mH9fMWWEj4OBWN4juos2M3Xd/9rtC4cpDT02zqrf3G+FLLvQBfhdJga43
	Y43IA5UlstRui+AbTtDk4xI77kEdM02/+19sQXg4PumBLpBDLQO0V6A7V8hOO6XA/PhBEfdCfMw
	67t5BHa/1ekWgy6+l2RNqSe7WlI8HgpM729QVeUFtR+4jHRigO942IyxQUP3LZqwNuXIhO8bxf8
	dXluUmEDxjE7Fw/+oo4EC/mFLDrbJ0aR7V2r416oLHnCTt9siB0cyv4fjNwrrjfVew70BOkQYl+
	uM=
X-Received: by 2002:a05:6820:610:b0:6da:29e4:35a6 with SMTP id 006d021491bc7-71c4cf77949mr3067994eaf.52.1797012841668;
        Fri, 11 Dec 2026 10:14:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:53 -0700
Subject: [PATCH v12 02/11] serial: 8250_dw: select port setup through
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-2-baf5da5c300f@gmail.com>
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

