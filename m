Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237759;
	b=REDDaSnaQ8vX88OXHgXnpowb1M3N6IdLBV1Rc8wDq5+CdWxd0FuzXnbWGDkkuKLG2FQs
	 P9ofBbJqYZ2SHVqCTRg8L0OYtH/SyQNk12aJECXxSjUXS6WNa3uepAOL9C1TyB3QpKhS6
	 H0aNhg36S52vGwxoUfhJ91vzWVaRbDlmwY0Gu3/ck4qjeQIwdS1ntgiNu5qZBTAcp+Ox2
	 NLlyA2i3yz3vrsYyhP1dNsenPVTrwzldhJlaBPoJ6I7HS7UYUTRAgF1TijfSWD0u/3P6x
	 UDopdyOXM9oj1rT5SEsb6WhFSKUGURkQ38oX3YYSBb7agFiIrX5skTouDhJVBzWkTcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
	b=uGP7qfOUEc4XSzFCv8hrioWgkKxzuzBwHUeIQPs3RFkb/H1sfJwqHAT/iuDlvUNaryf4
	 F0cnD0+Dm8NsfpFDgCYNQI/Ld3QLtA4TCqgat3Kix9ms7+KQlzwL+tEsW+auHvFPIdDfl
	 PezNF1sJ7GNS6fX/xLeErzP2zARjxvzT4N1offrOPxMhg8YxHw0W8+293vwphqidnLw13
	 Q8Kk66TqP6GA7fldhqZIT8Td1o60ustpqeKWRreORZKFGIwxcEcNMCrGcD8DRcDHC5rI3
	 FiwMG9TU+O495ydIgUKsWsr70/ohsuuHT5Iub/2ZWZ4rqY9V0f9r7bxc7CPnLIP9oAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzhvVZSn;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AF6606A6A0
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35AF6606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzhvVZSn
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-70b875f6f13so3684141eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237758; x=1797842558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
        b=dzhvVZSnGJ/DOge5AJ993rE4NbUZV/EG9LBmSl0qE78nCG1+aQ+Xq206U6D68RTHFW
         n4uEjg0RghO8vvTH/K+OfHMe6yv/WNONl8m4LrbZCfCPmG8V8IWPHphAcRurP+8ysTqg
         Ob8scTCtZDtFj/oRRP1t4Hde9sTYo1efS891yza6vgteMiPXAXGgSHHc+MNuvsr+KLNS
         R8PSAS7k7uliOOuUuglCjDycQDZ6uDCZ2DJnW0rIhZ+jHCGw2tblFVFFzdbSUA1jT2mH
         ckTAgyde1VO1KMvHaaI26w9ju91ZmNROUMH6ChB4tN6dsM+DaAz3G6kuvV2I09FiFqrB
         chHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237758; x=1797842558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWIrL0xSooO4Jsx9c7+lipnZu4br4cokeu7xeAa6PLw=;
        b=kUZFOD1eZopKj59py2QE7ECt4b+MTjnmpl69sPtnjhIkV9n+12HphkALykoohiCJxP
         xyJumQSi1FtRVcAQk2sZEwjCEZLVdWM2Q5vl+NpVZXlsePEVQqHVpSZioQfSCJpdnNsL
         1ZrdBRHYYcgw0y0athHzvMG5Tfl8VrwcPCV/2Xknt9fCF8kP/1KFYelRiG2xiyyDTjDo
         IDYFza7x7A8208TwKakYKl19rt9IvHb7KTLqIArWUsGyMcz6KBj/uqByuSwOjOnmgw0+
         GQcS6bkjEXa/mBInpWGVWtMVvlMvp337bPoQfKW+Bv/iUYTXt0h99QkonDngP3WLwV0V
         1vLg==
X-Gm-Message-State: APuU4Z84gjda7NEtnkwmzYqyA2BAkLfXu3YB+XqLiORKylRGQZoo72Nf
	fdqOZ34I6AswHToRc4eEMLMATSekzewea64xY0I+bNdVXYwu1G3DF/bZ
X-Gm-Gg: AZFdTZeraD7ji6K/52F1pE8Y4e9GgIUSC1uyxrI0WfeAs1vACUyDoLqjauxzkawyuFb
	/qirCLcBF2/ZeKZWaHMr5sP7B32RA2PLOuB49gGQ8ovrmLZ8YYxyJzZY7xufdan8Xy+h4gdH3Hy
	lRSvvoSS/eXRd45ocniNOe5xohWNAr7r0Ir2uo3QpKP+k2uiX8vlmgA/H89pdEqAeFnZezTkB+U
	b8rNiFLa8slWX/2dqWyKM4YBjxGUWkr7QZzVi2PGU/ja9guposyd9MxjaUueraXC8VJ2z3ZK/J/
	cAkQy9UMIr6bebaFVY3e93eNa/XEJx7laXZUbC9wvSUWAlAXI2LtWeATaPauEWHvS+Mhwhrwfqe
	pOpxBUzkedSC63Ypf+6S951evNKgLlfjTNsPMJYJjjoE5WvsuQTiJViyOgVgltU9Gz5AmmznNxr
	lSF/XVrXLA2P7Jv6DGbf73sZ2P2Lt0wCkUgIhHA4UG7uzNKoKGvtHEz7LIJzUmqJkxTV07dIvTz
	rPTTWMRyQfAtzW5xhja9opsv4egMsvYu9tLGmZ9dH2tIcQyHYr6LrP7E3vN8yn/NufezJCXCWF2
	tv1TdLdz+QmE2svD8b2LdMUo2RGmt/IGXXsXv8NrOs+8HGc111EJWRlCbZ4NuPS+qXOScLiroiA
	PAZ5HkjN2KCjtfGuTZOZKsOCLfXIgH++qvbbKnOc+nVLCdp3jMA9SnonrtNWOIalPiS8G12zkKj
	Stq980XFDCE6zn1s3D2MiEM+IEtFr6OlhyyMTR96A9OzXlg/PdY9Wca6IUpcFeR20LDXKXTCgV1
	HB2
X-Received: by 2002:a05:6820:1521:b0:71b:187f:21c3 with SMTP id 006d021491bc7-71c5fbc93dfmr5803648eaf.42.1797237758200;
        Mon, 14 Dec 2026 00:42:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:26 -0700
Subject: [PATCH v13 11/12] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-11-e5ffcdff34d8@gmail.com>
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
index 43d056349528..4cbcb58cda43 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -45,6 +45,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -64,6 +68,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -671,7 +676,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -927,6 +940,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -979,6 +998,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

