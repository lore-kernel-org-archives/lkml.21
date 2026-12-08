Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752585;
	b=TbJNyucyAhaq6VqkK/FN6E0yLk8/6zQgvmOwpdw/mhYNj9+hxZdI6s6h5306vOfcoo1f
	 nQQqyYJtrfwbv9mOSdQIhxZgdnH5Bkr3YqxGyUXUovgEm91VfRJGSNEzDw+85eNDnFr6s
	 QOH+at15ljaJaWln6jCfy1YjnI+vSe9aNcfVS5O+0mB4XJ8nDdzjPliTUudnvrvas6WfO
	 o0hTm9vbQirivvhjJijPeWoDhUL2XaB7EyJVFMLCJ11Cn+9bR0ZIXjE3q6E+2hsVurFR5
	 MVyw+Rp/QOdDVBjGCqNjirDYkkpiXDewpX+6yKS5/p+LjwFrb1yopp1ZdDtYK3PYplA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
	b=anGkuc7P+mea2aa7rfmiylHW3qZF+/oyiFHEtlY6fIAJJovayKRDBPW5xkvbt2J0mBO1
	 s3fTCKlb+t1iImf9FWjiaaQP5SvuUUknVZBKOUNu2nNZuBQLBxP/NzBSKBlZqrs2dfNcZ
	 50SRmBN52u+J0xFenJf4MtsyT04JRhf+CI5XD6lR1DJ9WSyNptladF9q9xt+6CEbYxvay
	 akmS1c9Te5glXEZyGKBaKiHkOT30bAHZyJTIaJpggIFX2iEGmmomV++XJxfEmgjHNSaz/
	 nXNdFsPYoYEMI7DAgkL7VRDv8tOmv6PPCUwpmekHpIBKeRfd1CtNWlUgZsDg2qqL+xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h904UESc;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F907606A6B1
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F907606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h904UESc
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6df5e315bd1so5029632eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752584; x=1797357384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
        b=h904UEScOZQSPBWVGoEx48WcSNlNeICiBKgGFsTtNqiaO6MJXRDEu6ZTYoRxd34AhX
         uogkfQedDyBpnIu+7jSosJ3aXRLDj3BU8Z/sf7VClrjnrCgDdsMzT00OZgThAVV6e7lR
         9I/lfuuYayLwguRhgrb5jyehrMGuMDg+cvdzFC3yJUpotbQZiDY+kZo8989Vso/73Hq9
         GYGrBb10PezuNJXioX9ShCAGrR4f2jRGTMgtBARyHQXKbTNYjRyYfM8a6j4DyVUiio+a
         Pf5MMoH9vlo0I8Sm1qmAPxVQi3LcFt0O82JWIP3+PaLt6D3v51BM/fwaT4F8a4EKllBZ
         q9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752584; x=1797357384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
        b=Sjzd3APphM/N/4kwinNuNpCrJ2PZ2tngOkl5Cn7axjXNtRTug830sWvGmqNgHIToMI
         kAGLLc9S8WKg7JH9lW3CIvHWiahRgN6HmgI5cnDxey83ptOPEChSrYD1i5nqryvvOPwf
         Y7LDI1sHuBOe1qv1CZ6Leg4zAkyrWx37VDbPzwF1Ysp8n2ZsaX7GOag+qAqau1qdGUgC
         KCUdbFwShfSqC/gXRjuyOvmk9Vy8B0WeFLk5qCU/bmsFo0/VXvvdTYNqZ2vDzTv0+kNj
         XH820V9FXnZ7Sa0KhIzD0+Zx3QvRs9SuQj5eOtj8RmyvRzRCSbGgaCGw7n9PGLk9ZInf
         Rd/g==
X-Forwarded-Encrypted: i=1; AL+hErE9xG/XO/+swg3hYNSrlGXYYFd5hfZUXYUUwGktR2OavUR9WNVAnS+A760PfkNjb/7ARpHQGQ0Ds2/HAOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9S2uSRB9Gjm7004U1EGrg1KKa9UcSMCM0/beE7yvtWTvP6yYj4
	4M1NhEKXQEmhjmRVoTQr1wCUBVGCwGAVvyNCCzbfKqIlELLc1aiVnEfC
X-Gm-Gg: AZFdTZe5I9pb3FdMKBGjMuEQXjTcoXifO8D8Yr+y1A2Vzw346ITJO87pabMiJqAIHDq
	g1PDFMgWOnuwxQd6cWy3oJxYGDZFC98bbBh1AyWx+VlvkO1owrH6yEUr1QSVqiGHORYq411g4oX
	MOP5kVm1uIHxJ9TyNbkno/YRZngsYC4UEljrh8G8sKDSg5gGRmQJ/wUZaf/tzgk9mriGxUtUBxS
	/XhOw1TKXrAZ16DW+dAkY0DwbTjwXV0VafG8hSoZEXB9mIAmZpBS/9liDSbZ8BJUw+rQr5lLSV7
	VXb2cldpWHRXeauU6QpZ8sT2EE5L0v+JGkl0guyxWqGDNjH/uXHU4FUJPux60OPABrvgYNM1Tb+
	h46VerB+nEW1pNdE9I40wB6TRHylv9B6msl4zwxxWEVzKm2QlIStOzLIIU2F01d8ceuudcBySWt
	2ade+8bk1HoXm1QenaM2hK3DgnPw/v4zCohwAEJsCVewyxD3Cp+eQyWmdKcPWwFfe4QeULGZ+0W
	4nkn6riZS16SIaaaMnCSNT7uSixAKk+4eNSwfYzVeBfmOc68dWyUZJGNkAsCjOA9ZVDMeZO/40X
	VmVYIf5MWCRMuwGO8tdioHbB3g2rketxvB+mlfFZcwUkIw6J27JhNjqcI86mKUR4oPmet62eaSi
	eakuHN2LsALWHrgk5DdgJPVRITDbIB55PqEFFRIe/R78ELPgXU+2CPw/I0vZGEJoCXEXRvY1En4
	o1FCllbM9KudiOC0ZO6BDO7DgFNUYsjNiXMPdhyvncDCQCwGuDAZclCFw=
X-Received: by 2002:a05:6820:a788:b0:709:fa95:9929 with SMTP id 006d021491bc7-71c29b6c493mr224091eaf.62.1796752584530;
        Tue, 08 Dec 2026 09:56:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:10 -0700
Subject: [PATCH 4/7] serial: 8250_dw: enable framed transmit on standard
 ports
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-4-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Standard, unquirked DesignWare APB UARTs use normal 8250 THRE/TEMT status
and have a known transmit FIFO depth, discovered through the component
parameter register or supplied by firmware.

Advertise framed transmit for those ports. Limit the FIFO/PIO path to the
smaller of the FIFO depth, transmit load size, and 256 bytes, keeping the
interrupt-disabled load bounded. Generic 8250 DMA may raise the runtime
frame limit after DMA starts successfully.

At this point 8250 registration has not yet initialized an unset
transmit load size from the FIFO depth. Use that depth as the default
while retaining an explicit smaller load limit. CPR-only ports can then
opt in independently of firmware properties.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..a98654392837 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -637,6 +639,7 @@ static int dw8250_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct dw8250_data *data;
 	struct resource *regs;
+	unsigned int tx_loadsz;
 	int err;
 
 	regs = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -767,6 +770,14 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
+	tx_loadsz = up->tx_loadsz ?: p->fifosize;
+	if (data->pdata && !data->pdata->quirks &&
+	    up->capabilities & UART_CAP_FIFO &&
+	    !(up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
+				  UART_CAP_RPM)) &&
+	    !(up->bugs & UART_BUG_TXRACE) && p->fifosize && tx_loadsz)
+		p->framed_tx_max = min3(p->fifosize, tx_loadsz,
+					DW_UART_FRAMED_TX_MAX);
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

