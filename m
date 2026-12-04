Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380161;
	b=OW1WJsb9mr0vYVJX/pXCxYwTmWaTHV4MV19GgN9PLpgLSufNar6ZC+1h+70Ak/8RHQhG
	 Crb8I80avdCS8pj6fOYbvNaVT8DXQ9cyrb5urCiIV+BSJMFBHbr88t7dHCCD0sFyw3Kbc
	 eQBxPvxqPZ+vpm5Ky9dvDuiU8pnk1z/JOLnJv1j1bBVcjGvOl1tdvDeDOX3LkDo4TFUKR
	 AD0ByD0udy3iBEt52KAv0FJJJoCFamdDJTIYdZpsbCrdY7l0TrwYuV4xVqxVBJQJLDwHp
	 Mnx/8cEp2YoMJzg/nkvrhnjDzcalm+0QEK6uz2lWBmNPTJzJ0RSdE6MXh4sHpGwffTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
	b=sGRsRIJ13hYkSAEOkdSxW+ZylG3DKJW9qwjvgs9SY1dNKSYth+RWMDoS4leqduSvX+3N
	 zsfegz+XcMwzJWZgqtiOMiE0SDXHhuxLIzO62mCkh48XLAz1plXvZ71t7GnnGvsHIeZsk
	 jSPh2W9rA0+od5mixTWbGR1UBzRJFLNL4/fGNXa57CfR1YVC3QjCZUqZk/dfRm1po1ZJf
	 +YCyqmk52D39qix9uucZXzKU620ImNhQH0Ykl+AVlrlNtF8QoRLd4VVLiON3PrvAukbNA
	 usfDJgJRRfo4pJa6VsCE7YtQYgPjpzXDoG+TmSIInRvsl2fhie882+0b4go3DoaxsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5INXJk7;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F9260A2629
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F9260A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5INXJk7
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862b090e3c3so413811a34.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380160; x=1796984960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
        b=V5INXJk7kD7+byQ2KsFi+OA9eFS0EUNdw6+JsIs5pFXxSvgl2jZ6DmySluXi7ko6Lx
         i87ji4xuYKSMt9fPlKrWbE7wlMicQMHzga9XQLuTVMHTy3RCAZ30+jQXPWSLNqIMH8Bz
         eDTjmT4AesLkQkVhEI/OOcjrqR3RmLQr9JtfndxPOz+FDbvJ7Q4WXYc9h4F8bHLYlcDI
         tiwpqU57RayQHbv7u8TzT0Pg1t3Ug4qsw9qTHfdNZvx+L5aaQYk+hfGIph+F/HEOrZxL
         m1IN8cnP51+aWBvav4PhqZ+AQaIupSM3/Fx/PcdDLkhVfdC7DYyLF31sgC4DxH9IlpGi
         zc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380160; x=1796984960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WZIK9zawaVS2o9Z/EC18SJtV+ZsgLSc+Mapqf8sjMkA=;
        b=maraXt2TM5XUs7vBsSiKcJLBKi8xvoPo0A9MEwoDQFiTug7+9aLMc5GsJNmfI7QhMl
         9eqnBa4aWrSfZhXbwrd6iDhsOlJ4b3Jecks3KH9zSqxSE0rY3/Lvo+jxXhIg5r5cHkh9
         oVgHS85TdkuheQhcenDjWxcHeRohefCylYNgSvvdFtCt2gXYyyBl46CWYmcPwo5qvDNz
         UMj3jCpOeTTl+FtJkSoqScoBHOrtQaWXLCVttzZCbsUxnbKhRipWDzgMp+90gug7dXPU
         r5GjOvKseUahky0+FD/Tg8ShOt6IaPAmu9Ohw1V9SEx/M5HYxyD5p/xfmQIc/V/SNCTr
         AHuQ==
X-Gm-Message-State: APuU4Z8prp3bcwrl+XOfL46ZzVNLKeb69YdNO5ggtgQ2/bdFOzBlAcAC
	gL0j3ZUAN3chuY55azVChXQMg1J4AZZOQuhMc1tmj0Vt8d2KOnirguVQ
X-Gm-Gg: AZFdTZemNLvhKLV+5GF3o5CzaqegWZh/vG7thp8sGJvey6jGy12TxVub7PkZ6yvpE7u
	eo33kRzXD2M1A8h9tQENV+pFAWCrxb+68Rz2MKaiXncnW6CxL7tblGi3pbwS2LwrR1xDgM4vJdK
	9Gky6WLvWho8XSAGno0yWFW8ZlZ2lLST7GFVyU+yQKkD7j3CEF6E02Z5itZNlOayqgLywyzwCFZ
	b70y/fdp/85oJ8gwGTJGaIn+IUnmqTNGOGg2qLGktoECXDxwJm97xtAd0IKwXdsJRFKt1/AeW4m
	meTu+MzviBzh0lpJzf6k7KPk0OgqCpLaaMDTIXDkpYKQeEUDe07froSO2/JRaB+QOQubad1zsQy
	ON32xi04JZr2V6RwmEi6GE4Wp0oZbkO9csa5uwxtzHatCr+t1usxmnXVs+f7wAwtV83x77R5AlL
	anucmvFq/UWoTxn+m/ss669y5wyn+qUMictVlJnxFMMYFF6kvIbYUCqWODFCWNB12OUc6l3c9pk
	U3xfP8QXd5E80fV1mq3++xF34Z/D70SwG9R7Uy58LKxB6g75cJoX7T8jASlW540oqiCXECp5vLR
	5fZEC11zIZPSnYE9B65d5PGmcU3L21vWaJrCm4hX8bJKDyMxkR6uqXqsvuRYfH9dhf1KoQiXtJh
	4D13W3wrm+5ARhKSKR7K1Dj6dIB7/+TjBiaGwbRlLW38z0SOh12TREz5xv46FctpwdgyAcenVbg
	4TjQq2W6qS3pFi8DAGUmqsu4qYtO0e2vy8jUEOhQJr4/C3rikiGWHH6w==
X-Received: by 2002:a05:6830:91d:b0:862:9ff6:53b6 with SMTP id 46e09a7af769-863f89c973dmr1740624a34.23.1796380160087;
        Fri, 04 Dec 2026 02:29:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:55 -0700
Subject: [PATCH v10 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-10-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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
registration instead of producing zero or truncated thresholds. The 8250
core derives the transmit load from the discovered depth.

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
index 7695755666bc..466fafa0bddb 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -44,6 +44,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Quirks */
 #define DW_UART_QUIRK_OCTEON		BIT(0)
 #define DW_UART_QUIRK_ARMADA_38X	BIT(1)
@@ -63,6 +67,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -666,7 +671,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -913,6 +926,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -965,6 +984,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

