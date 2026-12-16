Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391763;
	b=JAdzwrXNKJAXXKAKZ1yGAlv/6I/unrkI/cbFDu90w73MvibNckqe8+niQvWrpF1mMxiV
	 ZxcJyWpIRJob79mF1V97Ax1cRb94Im0niIuND7ombht7nbfuk0WoIuQAhUuKPn4MW8QqZ
	 WlojFpVepJtOSaIJhTy+zZePmWh05zEhvYDb9o2KFMzs+WS3yrpDZKiSvLc225YosDQZz
	 jOJADNmJX2JNuu7d7VggD1SQq6Xpm9xD2gMfuoeb0cM2L6QOc4ZqeuTM5JVXeddD3J5ZA
	 wcjytjkc1zIAWqFH0Um83CuvVdtrpfOgoq1h8ChKyODm0nYyDWlsUaZEVijQduz3t9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
	b=xVviqYlvvEDyL0KJZANGv05SRYb1g2QkUGJIzdPdM6XZT6cOFl2rxo0G5RIY+ZD6Trcb
	 RJGuaSwJqPlz63vtR0LK/KcgdLIPnwQD+8nepP7LT5nzdBrgzIMhPGmQdDFfLYb1NMcx9
	 CDqOmj/4YBvx+fYBw5gXFH6Uz8OWvrjlJe/zCqXjs7cAG1nXcMolwBc3o3YW9od7l7DcT
	 3v4bCrt4/g4P9AnxBFdSl9bduWSVeN2xXCJqhqg+nuNBJlJTW6UqWTiRVZCpHSb7xWb1Q
	 IfgfI0t6Mdb5rLI1ODKyQmmC4BRr2wOSAZEicvDA4fm4/p6c0u0y5zjuEB9BNc4HQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFXNo6Kg;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B932C606A682
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B932C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFXNo6Kg
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86288992de5so926472a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391762; x=1797996562; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
        b=iFXNo6Kgo9Ga4v8r03/lLCdkwWajFnhDXvoJhI5MbnK5wfe2GgkuLWclMkHXwv4akG
         NkegXRQE48/GIZYhFLBaKhZJP6P2curEh3xECY10Hx2JshHliIQfWOSUEJk4WnbawvAC
         k0K2SQWotOoRdlUKcYXCFQJp/fWmPVODKBokLHlmk2ghTk9dMoXYyPlCStWe5EXy+sJc
         RxwKCczLUePwDtPh2DddG7wH99L8I0BocAkEzXafivkiqzjAQvrvVGnqZnTCDeSfXBHG
         LndoveTEuTuUUKwGsxDKInIlxEQWHQ/MAjSh7IYcizfKgCwIuxFGxj8WqDLEvsmsJtao
         pGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391762; x=1797996562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
        b=mt7RC89YLZNB0HwPXaHTrYa4N9YnUL4FV8hwIYqBzi6dgLKAX6rsveheE0Fhss93JU
         LU+CxbY3cbult7zqY09qgYU0k1czjm0mBjSV96HWR2ItnbAXAQxGeo4hBHw5ycGNtWNP
         OODeQ8R/e4n7PnURMm7iFTH3L+U1B3Zwk2zKWr6ZTNzzP5LX8qT8658V86Z/4h0DmiBc
         us/d6ljAna++IJIqxOrHc7GTgWUSBgnqeRWmHmm4iDXiVqR7o/ipXF3lL4ZSgELB8rlD
         VaI15Zf0A+4UHiVLp/ndSduwpQV8JRrMjbY/1TY+DQoI9iPb3paoKOmYuDZznwTAVdcx
         knlA==
X-Forwarded-Encrypted: i=1; AL+hErH+mUlRGwQRLLNkpSuUfrdc6ifzTjTMntLPVNLSuxGMZYhQH7xQ7us2r5WRyMG61iNOo0RUsbKSH2WDyOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEziyOYYKdUBYZ7VXDQahHVfg05m4/7xIPKX4259VABQC7drVEW
	1axbezx5QYaMSJfCqcqG2Ys4y/+yrxOI/WrzPonqHSABpvxof1p6/Mk+
X-Gm-Gg: AZFdTZduWVZyVr3gCFZ3R0NFH9npO3OWOg+UqU8XCNet0oLQcwVOA5SCZ5e80MocJih
	D7EUo7pQRKkSgZ/WuZ40m75yT9V2N0gSM2h9qW41XyGz4VveKlFgYiPy8yEXs9L7PRRlwfC9ReQ
	MuzWR2YoOz1JeA0zw4j1++Lb0lw3pBkjwLDfWiq52JACXC5LAkkGFXAwSCnDydAJqcOCClE1B8+
	a5CrzjuvSvAOy+c9xI5AbgSflkJseU2iV0rS8pSgEYE++UnhXhaexxlq9cSbnkx9jAqPodFQHT5
	tkBnp/1RS8P90WI7w/ynswnmGk11J6K4mbyiTDcVCLKm0gCZwiVjUyXhqu8f3zPwB4nMot27dfF
	fdhQK9Xv98cz7k4sp4WKgoHttwSwHK9hsBzqPt0Kd/L29EDL4NqFGkHxTgHvXRWNbO4PC4vxrpq
	J7ha/0pnHdrsAK5IzWagZxYKofS/rWHY1Nh2z92gguV4oRm1/81H3gjLqhkkiyrCH0cnE/i4mVU
	f2v383gNAThpGNpaU58gYVEg2369MuL7LIB9wx2/Fuh2UoEbnxFhFT5Y5UX01lraRxM3QRxhapp
	6JBxswbo4oGjPBXELoCRW9Fd6jui9/un8Uki6u5+vZac9nvYhja2ua0OVaf5FqojEtCpv5phSBI
	YCjfTmPqyV1tlTXu8ZmFHd5UZH6DvZwpln0NZelFBanVTI/B4LkIQ+/D3LrIrkxJ9LoQauWhAnZ
	VCFQTC8Lase7XGvWG8zQ+JtwVGN+VI8pAgFwkW16noL6UYokfkH53V2QnkII4g1hUEm5/B4nzfj
	4c=
X-Received: by 2002:a05:6830:a8b:b0:866:14ff:2619 with SMTP id 46e09a7af769-8661d618b97mr465283a34.17.1797391761834;
        Tue, 15 Dec 2026 19:29:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:10 -0700
Subject: [PATCH v14 13/13] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-13-5236b215cfdb@gmail.com>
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4937b87683cd..1c953b7520aa 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -737,6 +737,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -1017,8 +1039,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

