Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894641;
	b=FuOtvKyBd0DDp0q3Y3rfwvnbtw3LpehADfDNszre0bVg4OAAfqcfn+CxaWYOPikXH2GH
	 mupfS3U8oTapK4wKU7Mnikb+OSdqP60m60mMMADL/HsWZJmfwxjU2UsbZREDRvQvgx8ng
	 SevOG3DuinsGM0rOPpbf6MYfc35cBRkV+tiPwcuSFWpM4EQg08cRwOFyK8IUmmkELDkJ2
	 ixEuhOw1w86ACimRgeRO6VA0daCoQIViXQQSTl3gl66CibOuoQd+U/X/E5OQ36PslR6lg
	 EiMWLc1x5Dh1TAlPfKIx8BT3Gmv1UFYaPLcJxFjXuTsvFUeMnb047/Nbff+o4eJfeJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
	b=U1f2Hb6g7hgP8+IGQ+954uRZyqL2fDPpLTkCUAiL840fSeteBveihxIvpPuVTKcVf6Nc
	 gV9ojUZ6wjE0lML/sxFdPk2UBsbZ+gYgsv7H2Vsc+QAGKw16QHiUVX3rf1zQW73xiwSdN
	 fo7h3ceMVYq5clXUdMbyv1gJxk82O1EqCfGRvPcsir07yNK4WOyC4VV9EIfJQw3j+lErd
	 BXWbw0t27bCHUT0Zl2+gG//Md5auVF8Px/XDx0JMadfZCcgsWssTjN8ARRE+Lad3kdN/a
	 8WkM8kYXeDzNNnOQHu1psRkwdvBtRpIspqcgoaD0UFsclXmBjYKX0tq0Q0adiNB8KTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFtEz63w;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2E1606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2E1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFtEz63w
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-70059e4dab6so1054316eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894640; x=1797499440; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=XFtEz63wuJX4d8LfIpq/gKqSMmZO/eC8HHTgSDrxVVP1h1rl/X/SOKgoRk7iNzXPZi
         e8ee/qUeWIDDJ26Bx2A/Cvfos7kCzobPS+gtUNHPMDugV1X0dc3TfvgFcGyb9+50kFT/
         jMCdetvlOoQfEprWdkXPAy2jyCCcfH0fzV4NaJJQtixaP4NHL7+SJQUQHRG1/i7Wf6Gm
         JX/Xlqb9p6XOGgvtO5iLwih54foIEd5RkG5cOpr4j9MmcgfTYdaxkl3VmU0r3gcfgYMr
         k861K0ZEgELWtamzeThbYZuppgHBos7kLF/OIAds+MWh6+0NNmYfINH/t6f+rQM2Jq37
         VoZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894640; x=1797499440;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KS5P83ZgdQsVAaVFXmRziBT+TmdFknVjEO7M1PMXhc=;
        b=T/Q9B/1p0gRWsrCZqUGwiJjeJb+3XrGEb79cEAKfOIHMsnc01tncvDWmrKwtHBx1Ak
         t37l8Dc/OmJ4pAOeKOUAW2L13OchIv88yT+ihKyHXiJK/pe47IcJsBVPgXogXF5jrDSc
         9RvTd6HVvGiFfdomWUY3/hHCLWD56vu44XApQV9+stTro6j3BFrrPv30tmw5KrQTAFGS
         4AijtprQxjPuevpNPNELSdBkbTA9Y3emi/F6CsQN98NE3ljecHaBTZ+TUIKv+UWrzFBf
         T773jZZ+ibSe2IlYO4Z9hA9y1pV34ybK6OyI6Ce6ZyJbxUcJ5zeAXp5qTquSx29xlx+Y
         389w==
X-Gm-Message-State: APuU4Z+8yKQ0TvagMKIkCeaV79Znvzz36CkIEvQogKB2nzIXjjSoY0iR
	tD3yvMy4eBveUdIJgybyqSeBA52WYSpi8aqe8QIZFS/aASkVPayf9mQV
X-Gm-Gg: AZFdTZdK+DYpcBkjlSZPfeE4A08/LkufQmZgdPbzwS1G/BLXjupApy/ilIOQGrj94fL
	Bcygqb7ds7AUlDZpzGp3MAcu+GY+815JkPxRra+QVGhXAE9VqhcblEe1HIQL0p1hWv6IrSpp0O0
	3zLqmTwevpKliThphxDSO6I7QDnGHKMcKVOLONJbrRfmKMJYSLX3p76riMTyE7NbjFyudOqjkVn
	JRkjmoPPtQNvdBOPxneTc92rtjiWL/KVBIjUEfPRp9zMZTQ3akF5ug9PUK+IARxlyCy02P2os0S
	grW44f9jsdHZb6gimLJtwsYcdpyyvgeLMngfBVQM4/Ftjrl6V+du8A+Bpktn4kiK4c4uLwEvOLz
	jaDRxvYcWTWG0XDQv6t/KP39p9JDNoCKcoBSm40KlGPr2Ehcb0lY6tDXLLBQ3IyOVdM6NobJpXm
	2qM4Y1hJyDHEd0WcU20JIYn5rq2gGW8RVGdrY4Bnn+AqcSK965vf8GzrTGxoZYLcXiytPEBKilM
	aCwAQ5lvxnq9Tu3VITigHCyMJeyVQljwC8nEiebETfPA0CP4G3bz7M244DLm2e4mkmSw8AmN+dP
	PrZk9CYj+jkctv/nOCAaG5q+4Giynwzg2LgruktYrlNGOY8J9hAWG5bFemRbt62/VCI2J0My9Z1
	SDNPhsATcap7hxB/tdG+jqI5bTt0cB0CNA3hlT9RNm4Fks5jbYSt9P7Zpi5Z0Ms7Pszz5mN8tmj
	6yilIrq6Dd4GpowrChaDz37KlEdSO4CYVx2AdU4ZJvh0In3m8UiT176tJgV9xUMud0ht3JaaQzl
	xM=
X-Received: by 2002:a05:6820:f02e:b0:715:21d1:b70 with SMTP id 006d021491bc7-71c2954d6eemr4578872eaf.4.1796894640204;
        Thu, 10 Dec 2026 01:24:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:07 -0700
Subject: [PATCH v11 08/11] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-8-fe3dc3b3570c@gmail.com>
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

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
The 8250 core derives the transmit load from that depth. Use the shared
DesignWare receive-trigger setup to describe the 1, 64, 128 and 254-byte
thresholds, with the normal half-full FCR setting selecting 128 bytes.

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
 drivers/tty/serial/8250/8250_dw.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 8ff10063c7ca..48f783651581 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -63,6 +63,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -657,6 +658,31 @@ static int dw8250_setup(struct uart_port *p)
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
+		return ret;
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
@@ -882,6 +908,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -933,6 +966,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

