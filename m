Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894644;
	b=ctttO4CBoIw7PvKxfhtt4IvjJCDF5rTgHik3Fr5BXiwV2hahBCboSF8rFZmHJuAwAdc2
	 z1/coTjk5GWVFoH3SDYNISWQHbZdWuODwcBL4WwYCqCuDkFqGYx/yEMZ0wOurPQS5SWLr
	 Z50VygUgWWJgzoh9IbUzpXn0hv0UIx4g8wuyIy6WvuD6Ar+fjoF+V5MR03KQ7qC+4U3Hy
	 kdaLpwzlhfO8n+mk/ettQKDmIM66Wyg2zovySVl2LCxbkKBApnAyzPksXkmeb6oOLBUgE
	 oqrsdk8ulk3EcrFZZrEz2UQ8OlYbhzXrlTw+8dcVoTm4B5iBRL0zuv6EtVFquKtT84Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
	b=ULnYi1yLfMSFI7kE1r82SkKBVmhWbFVwXavfDFSPcFvXjeF8icdlAAdX8tX2zU30h//D
	 xMazGNgk2nkT1lddp1BN5SceF95jQIbQ26WYUm3Xq77TQCKCgxlUJngRXXWjhtR6PCMap
	 VPDFYFcgE2922sVOaqgnU5Fca0XNP7myOqY37jGyKqRcNaS+ZyiA5YnA/C2L0MEBCKnXs
	 +NMrmCy8v9MKT0an1449U8vHXPz/5RZywvNvByzd7UIeByzUWbVcbYnyKRiJf5MeIbt/U
	 cGoM1rGQmaJglxafihGSsM+x3tQgdmBN0TEyIiak5G0X2EDifatGPhjYQ29eWwCKujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfsUOeUX;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1FC60A2620
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1FC60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfsUOeUX
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86103aaac12so458431a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894643; x=1797499443; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=DfsUOeUXpuGQ07BSTexQ1QNXQZkSfAHL4CuUwktTw5il3528F/HZFvXt22LFpKoEGm
         JG2yrJ4k5QspDZ2mUl5tXnMt6GTCvRAFfXcb/o+inqTLR8q+6Jz2d7luuNneXV8EJBFN
         0dIGqJ/aPmkMyJUqPKJP45+ZgCZ9+iuHRN8uHPNphMm7td3kbY3pYlxxTTXx3himlCN9
         eP3TlwOuUD3WvYK5f3IGmgUXMDYbLUyggGU6or1KqOooSW/eANL4H0RfQ/m7MtHy0Ak7
         45R6BHt/rf2EhS2v5E82YNlUA1zHas9O46iPHZI+k1I0gsTYJokIDA7rivJR7MBGw4jp
         wZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894643; x=1797499443;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1TIi9jdSzywzC4VmQHRcjtDofUQ111V/4Iweh122Txc=;
        b=JZzBWKOu1iP3+MFvE6L7ZWjsDJoIc0fexbx8OiQZVJEVmki3S57hJhbG5o7fWgDS6z
         FVJdpwxMNXzvcg7UjnTz5Pw/KyMTZwR7XomDEbjNmh8P0IdCo7Caq+xpKjgDSC0bI+vP
         3DQuJQJqhuPkfci2Rkc4SYzdMowQvyX0jxQV62W4IOuuJlH4w0oMhe+Y+WiMgnQTYK33
         CzBEatyAZArrlwSNqXkZ009N/dKpDdZ1pMnj80QThT++LkxyMbC1LhqcWVJ2X61q/RQd
         s9+03re7JntYcrT/0G7Z9pxAPmCztCWNyb+sdzGT3oD0FsL8Qza+A0j6XfW7nQtKOSvX
         6nUw==
X-Gm-Message-State: APuU4Z8Dcd//u6jpWUvScYfgn0BMlBCEVzH3Og2aQoi9ybaw+RXlDLFB
	EvA1mSoq2TPNqZtGpckR2S+n+g4LAMJqu1Hwlxty5qM2bZQPA3MLJHR2
X-Gm-Gg: AZFdTZeMrXn63eRvARYBHT4Mtf+bCGcYsbm1fZ6miihc59tJg5scumml7G7EPwP5HC7
	GoWGRENCenSm7YoKqiHjtCwolhn3Yr6x+FFNYs/H5Kbh2ecsYYXc6GonqUrJ+STuBAH0uMEzAf6
	VEEKpVgfDPYw27bwhv7Y0Th2OkqG0liu4kIPlIV+Qe1EsLnaXWeXcqOObIi9BvnBjCbE5zHl0gA
	wI9fbWhHc356j49oaszxcjt6sFlXeW6fUP8gpch/XMhNCmgTkewZaIvSt3mrWJwD793v0S+3QuO
	nTMQMIPfOiwVIxZh/fBDpoL/u8MXnmvJFw372Rg6DnmyKcueKRXGAQYKBZepBxRSC6JhaaRMMIr
	9u0x7Vguvh7Lgf4R9RZtZfaDuAmW7x8NuylN2uMAYNbqaeAhpkSYLS1MHQ+xP0+tKgnlYQlYGDU
	l89Aj5jd36fXdxNle98hlama08G7XVbp2dq1Gp1Y+TUrU+7sh9FywjHlX/ByGIFIRokzcmcKHG3
	Y0zjmEp1EXgeGnN9HlPmmbsCJdAIbLcoX9O8xIxPboCBSQtRM04uhzTD5bjjPjSpH1TSy2mDK2I
	VGZXFv9632bAMEv0AVDiTj9J+Xam2eRU/TLYRy6FWB4nyuCrLxbDDmMHaRFlWQLitW+KGOGluch
	2qCbKe06A0RCpSEtjZ0ncHFY4w4+LInjPDNoYL3sOQLEXawoDoPZQPzxS+5Q9kDLty/x+6P7Yan
	Y9wnKSRl0gMIvnVfgVzZoOugQ7TqDCmVpNlmG5VozYTwG5/eICWw+7ChmjYp94DtJOk/R9yK5R4
	/Q=
X-Received: by 2002:a05:6830:6410:b0:864:4fd3:9cc4 with SMTP id 46e09a7af769-8644fd39f75mr880729a34.24.1796894642882;
        Thu, 10 Dec 2026 01:24:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:09 -0700
Subject: [PATCH v11 10/11] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-10-fe3dc3b3570c@gmail.com>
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
index 48f783651581..cbaf712afab8 100644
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
 
@@ -915,6 +928,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -967,6 +986,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0

