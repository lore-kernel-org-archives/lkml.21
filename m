Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894633;
	b=VacbrVX9kOkYfF6cplkZgRyPDLnRng+W5Op/I06UYi4Mtf6M84ar08ptC0jDgwMpb/0J
	 d9nlB4wkqL2y3ORAB2lG4tz9ThTMji3+k1O7Hzg2kov4DF2Z5m0HGe49bCDpNubv1/x4M
	 V01iMgYa4esi9rkMekauz+t43Inzrm5q9p6fUplwHBiExoL48DZXS7WNIUrHTo/Jb8bau
	 5gwTsS5bzv1/afHQmduwq+Weu3zvQj1yxsq3Up5QRkDcP0cq/p0pqig4rqxCa+wUx8xaa
	 Z0VbNQCi7vI02MTzXUq9rqOuakVLQmgUb8tYcc0kCAk2dkHqzG26v62HnMlx9dxWMrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
	b=4+pwNVmAGZy167vx90+OKgPnelmFqIp+s0ceWlIxnSUpaOZaDv9uo1LrqfLKSrlST80+
	 KbIHWgS5+dD4Il8lkG/mz4hHpC/TH/TZnwKGy3yiYv9DVTJOjtlRZWEY4gqyr0ya47bQT
	 5PGcSz1LmubbD+CN1dbctci7XgHLf4lPLB4Irhm2HD1USrXAw1nFexTKyjHN6kcYE2yHu
	 HJueCmIlAkZXD1ETEsIsUCYnQTpwFvMjzqWkckrkHlm6zyofq9fWQzS5tUnxfjeNvFd7W
	 3JmTDvmJ1qfTwTHKXCOsFGCbHzOEWQ1izv54BucXWEmKlCnq4i3eJATrpJKMztn6y4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE0qMzvP;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8C2606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8C2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pE0qMzvP
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8633b750a19so885482a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894632; x=1797499432; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=pE0qMzvPobv5Cg7cUMLSj46HH4JeMzv3eMky55Nz4sBDQ5ff6PtfsDlkebG0TuRwSa
         WZnuKaOoZTH/vo54yZ5u6PLigvWTB/vtp4AIuQh3OS1wafnXyBy3LHNwWx6z9u5OFItO
         qGzVZJOSEHKl4dIDpiU0ThPNtnBxL+5l8rbzxO/exrwjDWGs7Je9I2R2MZOKUBrx3xxo
         XbjsVj65KSVmRrIVSPENIdpLgofzDE5qea53fYab5HIYW/3mC6NuOiU6av2QzUpOn6RZ
         3MRPJG+LbHdd6sRUR+kes4f8uDYyctdF/FmAASFzfmy/D0yLQQgU1W5e6K+1C10g5ghn
         Qszw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894632; x=1797499432;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNO/YOuv99hZZbGGjMb73ilx7lS3JYUo2vTlwLxb5aM=;
        b=FTKfmnJtHwD4YGQoFAzYR/0QiDwx6XOx1fHSvT+BzCJMBreXrW0mhtxS07gIG5kLY5
         barp9WpX9GYI6HOjRbEHprTt1m2qV2RrXlEFf/A1gsvZtx9zLfR3QV/Nuo4jqg9b96jC
         ixXHQ9ApeoCxbfblRT+i3dAdcFMjnPqxleLcOKmNLPNukf53YGnMvMXZdeQ4JGatQnjI
         29ZSTgh5/BY6VtBbI6cqDXttg6ul7T6+dZJZv+Te9rsCLwV135RILtqFQ/SfwVKeGHQX
         AluPGgwUACYDVfqnz+iEZ37RdY1/YaroFL2RYN5ryjib9+MZ645Qzo/CvBeoTg1mh/oH
         DNcQ==
X-Gm-Message-State: APuU4Z8jMC8WJkWt2Va4Q+dP0n3MwCLgu2NRerKIKJiMaDdGeKACW3Rm
	mUsgMnY7mMMI3JziL0QunG5YeyU579FYVszEKtnJuDkIvLEngIsDOhjV
X-Gm-Gg: AZFdTZcvBUgzgjQO/fHC+sG1diuEjmnHGqDhO7aRretO0vNKdEPP2uY0Clp3jdNVwaQ
	0Xr9GUIhbh7VW36z/JCNF/G8EgLzItIDKrZTDXQ0saMHZPUlJ5f8gmmpHbomlFY5JmhBo84IS40
	a7LS3B380EddZblbsLXtdr4MAqPAEcowu7ugRG9WbHySAE/2mYj9A6p0CVqjFLr+1hZ4L65dpwI
	SC2zlPDQycOm8xAHKEXXRYk2/fn0+zbmtz8oXQKCOjpwtFZ6dU0y5MJokJ7gfWBcYQxCVbdc/yq
	QSJfQ1XbiN3viJf7wj4ua9e18I2YTdebp2Uxsn7cKhO4L7yDjaYzXryc7A7Pc/Z92sklu21MU8j
	3frYiMjSxxQpGed82ISKnrlLIg5DjwHSVKgrYR7wXpIVHOpOOaFXrDlezpsfJkgmJYqiFEISeS2
	wH6QGd+CZL+HE5RikYtsxB8Lmq9evYn9rbq8zG8zkdrZs6D9v+WWygztQ6GeYAKlBj61YjICMn2
	fzrTnpGwHDfyEg/MUNVKalCSpM9LkMMnnLYcyGyvchrvOVaPHYEnK1BJOQC6K8s4LuFE/D8YIdw
	EOdONBeVUh7O69FaNxbjCfrhn6WmHEv3wF7ggy+Yfi/UWH9YsIQ9BaDyzMefVLr7bgtQbfmf5Uj
	NXsg8GaT77jdz9vnfIxn5sIH730uJAYCaxSzBdeTUwolLrX+69QDsMpbXhfLCPlQEd0RTQ5S/pM
	E/jnQTmL9+h8namdiVba6o2RO8e0r53GNOpJZRvJXjksGdywQ+NsZ8JT53s5OIwrCzfO2oCvTlh
	UQ=
X-Received: by 2002:a05:6830:4127:b0:81f:8a6d:7b52 with SMTP id 46e09a7af769-8643c4aa840mr4514079a34.24.1796894631703;
        Thu, 10 Dec 2026 01:23:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:01 -0700
Subject: [PATCH v11 02/11] serial: 8250_dw: select port setup through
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-2-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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

