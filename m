Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391762;
	b=JACAvP6QIsiMZEqFF+ie/KE2M4dfrtP7W26P85vsi/XfmD2p/lD58tRE85qr+nHCPil6
	 CBbjnZynHrWbMZNb/kqS25v0XGatmscBINcfy+WP2HRa0KM7/fMuby/ZLGo0Bqg2ohkjg
	 faARMAepD3PDITYn/9Nr1vMaoq6j4phrufJBgm3Lzzb5Pi1fDtZPq6lrluqyF5Q1lVoBM
	 FBu3L0sDap6f4N46DzUDz3l+beiF//MD5n6JAMLiJdWctOZgu3RLy8ewMG+17XkpRntS3
	 kwFAqdykUrfB5QzNDaOHB3eEEL34uqFEVQvzmkCwfccioiAFC6gGR8V8vAsqv6YMCPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
	b=2TU9V45QbAaupNVGab6UxDV7sb/Sw+8FCFSKQvdbsuUpyK2v3eZ5X/t68iZJt21ebY9i
	 w6L3UbXQDyWDo0GlGkMhjkQxYIOZKGpeDj+/6H3JFRBPancSKdE11R07OiEkJ+/eiQQcX
	 lProWIXk1w6oVrkBeFtBRSfR8YgcdOrdqwJhVJqQHm1rQrULKjZ9cSY1+tD6rYBDO3eY8
	 Z+REM3NQXpWrNJA5+jtoeUA030EaM/yvONfvk8WxCr7CgngiKFeUPQWtS1rVvTc/1UsUY
	 epMjfxq5BYHAUPsxPVENmS6I9nD4MstXx6ilCJJZeTuRrXisS9g5OzPi2j5n4Kn2JtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQf0n9Ml;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B416E606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B416E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQf0n9Ml
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86443cedf93so747334a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391761; x=1797996561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
        b=XQf0n9MlXSd8OvN0xM4YOzeoGVCYSYYEUIFT/BxSYeQQhnWIaCMvYe/ZaM6WhoG+dw
         L5PVwh+IS3ajcrRhqfKIVl6kmhNuui8b6hux7rRxtHbtpGvqxFSBiA+bsbGwmH9kwmKn
         cftJ9DygaRI2VYWoNc14aWXTt6TY+utrMSH8fqtjZiZlrMwOPGLSv+f1qem96QuM1/KV
         QNtYO8S5r89Jt/0nTh0ZBvxuKhOH48n6R5jRBSslFBQ6keOJy9MVqxFpAfQ+WQnwqv4z
         9o3rBai+mW6GSuqh5s3T1B8gSXdV5j7KSt2w3dtbsqmlZrp18m3b+9SLuwKL0nfa1Usu
         bq8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391761; x=1797996561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLmD1K3+SoE2hKu7T+wUNqNAteHlGqTd7eNQZLX22b8=;
        b=fd0tj2Fe0r5smiO5dgE7yWCa7M0amxnQLpLHd4a+GHQ7i43pgKhmyrpRJBma3tQCXJ
         C/4ypLdiR6uLHLdibZ3s04VoX2H1lhT+OeOUl7LDqTab/eZZ0UFxOfbQuPI0DLWYNGq8
         VPLHKoooChz6Ra0dcLHMOXW7OV6TvlpECTdxzGJK/SUwPLxweSuN+rslANHtw1dI8H4Z
         UPjBBb01Q5cszERDFgvvP27WU8yRE0R+uAKBbCw5JT5OjVhM0UXrJ8oZH3teFfvud0+3
         cgtQ+lYRRQs7Hrt8wuAhI1pIIjzhHXoQ1y39qnjQNEn3wZwgyB1Q9qSpOVAgToU1h7q8
         iAWw==
X-Forwarded-Encrypted: i=1; AL+hErGVq0IcwHSfq6QWssu1BSgxy5/ylXIZDeTuL64oTRsoDWLkpAFVutyC0mOw6TKU+JEcKqb5c4w7fpae/3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCdTNkvKJ+NRv3ezrt/+YQQ0aUZwHhYlE75B8sw68QtNY2Uwsu
	+45zPdbhjTd29uVmUNnR6nw5+Jg6zT0lmqSDb0Z8cMd8wZ3Timsu+03E
X-Gm-Gg: AZFdTZcAc7QVJqAwjeG7SuriiHubqT4faI3rJ4X7of1wmfbPGUI7/78bYHIGrvWEGOk
	a3oE1mUdJtcICC5Pac2TrLfHpJQrDW0iJMAk69qGtVPmcm3VOnnQ//33Wju1rIXs5iRDPH8Ycy1
	Q8LzDlQeqzzmmLSCYnxwjkWpPmDWsBvTsUrlOW4eA2Ey0xnkOBKvc6uy8v40PDIz/6h0SyHVSvY
	/SXGjibeQyVnWP/Xe/yOC2VtTzB0OfptXaN7HvqYCjdcmLclyBdoiH+pqdO0jFVXw6t5ivkaO4E
	WKNLfwf9EKyGjQFo7jD9V/kiZYUh4ni6ZVguoS/lW7a5jYS++DWakRrQdzgnPelEMMPwxwbYU0x
	19VL60CeGgT8/oGbbV5Oj31sd6QByQPB7KUjU6K4MFpBMp81xFvKsYFEBp/p5GPKHQT4d7nfwx5
	9h+i16l2d+1Ht4NxyFaQvgQZhalZWd4gziJo7NTr90iNO8RC/ToW0t2XR0Vi0DLXJlXDInGpo/D
	Rofi+v/R4trHd0BSCBx0mpTP7OvtH2Ixd8lcL6AtbhDQGz6XfspudyfA5K5eu1sp2WZUXUDshoW
	OnJqpfwlXu6G6Dd5LD5SDdPEKYDPnROlmy1PVbGFE9JYf79jRcprjpGHLHjPNXXA1JLWFKfyEWJ
	URkLB++LQ4AZNUbYU9g0qlbEYc0ZgEVGS4DB5D6QvMMY7dQ73uEo/LfObRWXSyo59r81Ocj3MaM
	glCMBEQRACTdqUerl1J5j2Xp6THWZtCg68EnU3Nr+aGXupg++PjsoynlzJA4MykfEcUNxlJzpKC
	T3aXIsAo1I3bIM9MhJboVP5
X-Received: by 2002:a05:6830:2709:b0:85c:4897:f2ff with SMTP id 46e09a7af769-866197140famr1560381a34.25.1797391760868;
        Tue, 15 Dec 2026 19:29:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:09 -0700
Subject: [PATCH v14 12/13] serial: 8250_dw: discover Allwinner A523 FIFO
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-12-5236b215cfdb@gmail.com>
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
index b5474bcc07de..4937b87683cd 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -47,6 +47,10 @@
 #define RZN1_UART_xDMACR_8_WORD_BURST	(2 << 1)
 #define RZN1_UART_xDMACR_BLK_SZ(x)	((x) << 3)
 
+/* Allwinner FIFO Clock Control register */
+#define SUNXI_UART_FCC			0xf0
+#define SUNXI_UART_FCC_FIFO_DEPTH		GENMASK(31, 8)
+
 /* Ambarella IER: receive timeout interrupt enable */
 #define AMBARELLA_UART_IER_ETOI		BIT(5)
 
@@ -71,6 +75,7 @@ struct dw8250_platform_data {
 	u8 usr_reg;
 	u8 ier_mask;
 	u32 cpr_value;
+	/* Fixed FIFO depth; zero selects discovery during setup */
 	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
@@ -740,7 +745,15 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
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
 
@@ -996,6 +1009,12 @@ static const struct dw8250_platform_data dw8250_h616_data = {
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
@@ -1061,6 +1080,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
+	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },

-- 
2.53.0

