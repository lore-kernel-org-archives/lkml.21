Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391760;
	b=glwYkLE4sGreUkCawuK01lI7x3wQjEEEjbdLDX1u4WT4EfuibYdz8uUnwKpfjssaw1t5
	 R5BKcz4nbq7BjW68NI98cKhrUd/F63JCWyToPNHxUfc3n+E0/oSdRJgisCzAC00V6n2ZG
	 +O1Lrt2izVHPjzWm/0lpiwZb1iTXUgg0/O51MRzlgzv3KhENL+K9wiTbEdKWTvZOIg5QQ
	 0gDTNB8H8UOsaC9AQL3E+VJYJf0a6DejS62J95cIWm4qZ4iYDtB71skKvTo+I8KPUMH+8
	 mVjKQYVJs6i3wrkxlRWMCw2TP2dQuMk/ZM6trXJ+6xoXDEyqEmWecJTTBaMfb/GSL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
	b=qyXvQUxr1NnCWkJrEmPxlkj4xKhiFrgeOdLG6/DeW/ndOJcmUtXDcgq5ooVq8fivvT2b
	 n7YIEOHWmo79rTInkTb2xtXtS3uYu73lEEBQIAcut6dGim+hmwonupS9gbuVAmJiJSwpS
	 8ADtvUtQSEi28Qd4ifZOxIQ+sjTjNpL8VuP17J3dBihW0SsnGU+Xrfk5YKJFVHgLmYwIP
	 wGjl2I7FlITsf0iWPbOGwp0qzfKlDCq1MNM4E6bmTrCBX4zNV0ao7VCpzgKyB3RtUH1HS
	 1J4wwY9dYEC32eugAShg4Mbw+vGFYqQ9+KoUi3bRjdiW7CgbQFLH4dQiCC6ZShEIZiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rZe/3qXW";
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F6D60A2609
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F6D60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZe/3qXW
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-847ac7ccd85so1392079a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391758; x=1797996558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
        b=rZe/3qXWgnSfVXStxj6ekGra4mPfSxcJ/lTa0GmcukTRhuoLQPmqQitPf03cE6P+E+
         SYPlgRIvotOv5TnPsV/Cm7rr4axrxYTUiii/txmAebpb5B/dT8g1zT1DR8QKx0rZON/w
         GouLW9w46UATC8e8lDjkJLVl+fwJ62fKIUj7ozLLlQWoyE+zt27DrarkY5ZUan8g9NL6
         rt8IxmZ9iS6kBYURVlk6ECQj3UounZS6YdbLOnwTH/Klbau2y+F9kmBinWst1IjS7o6j
         rfqoRuCHm5oTT5NqmkIowbmPamdYPf+wiZnQo3EZaFhpfoq52Cm8HrkdQoe96UpEEuO/
         Vy+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391758; x=1797996558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIblKHpRnu+uclB91X6rsXzaCC3/tIKuyPRLznjvwGg=;
        b=VEjt+zC1/TYkgr+2Px0sXDN/oP0NpmRuwYlONdXWVM+p1cKuXdlq78BsxmCXvKoqHW
         copGlbl7LpJrs+SNZTSJQ1ZQESQxJRJl9j9OXM1IX6uomPjEN32+V/T5CljlSAaGXuer
         4jlv2B/aRpCLX8z83m6DdViw/tWtvXsV9NYnD/ZMJs9tSC00wEg8wCVpfRhR8F8ksh74
         rJducg0GFHxPH472A5DbEO+xyz31U9UAijLZ1GYoknBjAganbhiRWtQMl13cLwzLz5nR
         eIASs7PS8D+T9Gt9iwirId/0Q4koJpR8VtAa8VoX0y33vu2VYkxhei1W1zkiF22F6Bz2
         E+Bg==
X-Forwarded-Encrypted: i=1; AL+hErE15DyGu1IVYW61byaNpR+VNFjmbEjcMp9oj/q/aU91d/GOKAqM9GbN2zQ3mGYVB6QmCNqrDG3oPndYucg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFty5eX9vO1ubveTjcfl3Nhy16DMt+xuuXD57u/0VMC3iSzELGl
	s96ju7/mAAD5mcOvEPpPslAcT3U30pCaHCvKbbure8E4kyVGmVZHeNv+
X-Gm-Gg: AZFdTZcTbKBAc9s2fnZ4PGUCSv9ZJa7wc0i+pw12T3HA8nAaTd+vgbJ7meTL4LMMBo5
	gbycV309c3IvwtmSgbGAtGKPFWl5RJqlqlr7jCUNootqtGNhi+v5kSBIEFIukHXi0V+v8Xne+Da
	j0nD+Ioy8alFLwpIFoYefohH300a+9e0xMWCux9IQ3L2nv5xlP6LljyBdmiqWEFdtVFzLhmWl7V
	L63G+NGBuZH+kRbr21OodfWwEh1IodavbHh5GkHfCL1fnQy3JeZIlhk6bwBlsFWyxTlUODWAZjo
	irkezS1sPUl8Pi7T9Wrq3UA0jpwALfX7iGCcdc786aIxv/bdhG1lLyNXNMnI8kL2a2dEsbhoDrQ
	atJiUmY3/fGuNSq2gzIe15n3mkprIH9BtfWZCaqYPD4YkgOwD7R+nHoHnXJMRJdQfs/Vtmzb5BQ
	Y2IwSnHSS+NgKHrKIUbL2o1NIqPDeH8HRrxRbl7mSOwEEngCBWHQMJdCuLbx18/B+LP4vB7K7zW
	xd/h3dvopSu2qv7ZKLK/sb7n8GS3dcV7L9vqW12qjJYI+fgqhU6Cuheo8LtAr79fFPtLNQ1Jitu
	dENo3WL5o4u+5b4bcbksnxIFUiY0M4uIrvogDnoY/PHg+dDP+trAg1nJvvE5vFvQ1LW8ihb/w2u
	FhOHueh/TxuIBpdwZLH7tY1Wpm4wfFc8oANQi7QXCq14kcUp7HNd1mL8mHOc48FXgEIRwpj69bg
	+roGI6Kx/fiXwYPb3ZQhh/hSfD1fQYNVqUiEn6Yl8HiBzUApYph2BzbdVRRqvU8K6Wamq+6Sbc/
	UE=
X-Received: by 2002:a05:6830:2546:b0:866:13c6:1fb3 with SMTP id 46e09a7af769-86619707214mr1564323a34.17.1797391758560;
        Tue, 15 Dec 2026 19:29:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:07 -0700
Subject: [PATCH v14 10/13] serial: 8250_dw: configure the Allwinner H616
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-10-5236b215cfdb@gmail.com>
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
 drivers/tty/serial/8250/8250_dw.c | 49 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index d0106893f177..b5474bcc07de 100644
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
@@ -188,7 +190,12 @@ static int dw8250_idle_enter(struct uart_port *p)
 
 	/* Drain any outstanding TX before redirecting it to the receiver. */
 	if (!uart_lsr_tx_empty(serial_lsr_in(up))) {
-		serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
+		unsigned int tx_count = p->fifosize;
+
+		/* PIO refills an empty FIFO with at most one TX batch. */
+		if (!up->dma && up->tx_loadsz)
+			tx_count = up->tx_loadsz;
+		serial8250_fifo_wait_for_lsr_thre(up, NULL, tx_count);
 		ndelay(p->frame_time);
 	}
 
@@ -725,6 +732,38 @@ static int dw8250_setup(struct uart_port *p)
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
@@ -950,6 +989,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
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
@@ -1014,6 +1060,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

