Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012852;
	b=olK8DLgjpopdaztc1Tq5ohQhrcuJ7JPYWrQBtdKnEBbKRnN18bV/+7Z7MvVQDuCMQrZ3
	 3yrwvWIFqq8bYN96jFkxPSaInYj1F1jDq00aX/9M+u610h9j1/Ol63Ty32SSUNKUjd85E
	 de22SrQBfkVqAH6qmlyymaWssUSSFGzunY5fmhYIpAhf7FcGjOoTCNlaxCbVG2gDJW2Z3
	 SPqc0KRYJ+sHztAcqBpjPOMtD31g24wpq3kFpGRd13WdnBI03ebwOmOUvv93DIiGOgndk
	 qPUaibJQx4WVuFQyEhOjI9uzDP4YmNZK7M1W4+Ys8q2MMpi3o45I0oBnu2XvwSbJk4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
	b=wHs4c5z7KhCS+Anbl0UxWQLPUv40w7n5eQD0VoJOBBHKKJjH8UxBV1QdPVwQl6U52kla
	 rSNndbX1wJPUZhL9JwQWPwlesFiU1IDNp9/9zpEtqqzwUmBjcUiGXZcXlgvhyLP+ioRp2
	 +sRSpt0gOdwo95PgKbcl9+fB4nDAyYUMTWvW4kOPhDczxiU4S0H1rcvdgudgfTbEtOi6d
	 WFSGMDpxTvYwkIWiyL/1mbls3tSh6fgoUVX46YFNirnelW+Qh9Axl+cn8lKtYZOMo9SYE
	 ujzeVIH9e8r9J+qP9Y1Z54+XV1bDipibLPWSLYmMwcFmPL+DuieL7MfrA9Mk9Q2Wzcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjy+n07Z;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C59960A381A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C59960A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjy+n07Z
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86103aaac12so517506a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012850; x=1797617650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=Jjy+n07ZzeR7RC1llC6cyYMwgigXmAy0iSiP5sCZq9KIZjICRhC7Np/JhOGqkpGIlK
         Qv1PHas5DBB7OMuCI/XnjwKNzxo94q3zxuEHBFek4pcnFYghFxmRWeKyCURT2fdjL4Ve
         m0N5M6xWlxbc/3lIcxh1YRhJxxPiulKs3JbAEe3qwTYPLiN9eR1602fwli/Rf9AbymA+
         GiTDAJkNnNqrcWir1BmEFZYmljGo96wZ2C62BUIdGZFJ8LU3pyyu70jXoCOw96NBUx8g
         zFxyQK6y9cCTWWdrgZKtxPmjQMi30UxQYQArV76wtly5L9J7Ci2WAqCtG0f4u9rGO62y
         ugOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012850; x=1797617650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=n/bopjWPTNO1BhPOcECV0/GKUX2XEE5v6nNL/2OgkV+jnQ5ubZds80Th7BoWJsEKK4
         0Gf15054zLTYgBx/xGVd+VKuc2Qz+InMtJDkKqvWH5Rwa3IfKEox/dxrRwwZx41QCDNj
         4RbY7rfzHUmdxDb/YcLbYz/AYIJ1J/QUGz/SOU/QGqaQoAgJhLykhyfQWz6Sny0X0Lg0
         pPDf2u49dLXO+Pkg3lgCVbg3NTGcKNPBHW7q4OvEbqXgCfm7lFsfjNjFQG9QOzoY6JH/
         nGpg8qTbNBQTGvjh0wsqL9/ntRSGJkkx448IQ6JKxc6KQsbhg7xDOtyvMLpFO8u6a2Hc
         0ZYQ==
X-Gm-Message-State: APuU4Z/cQ0YmQQFPrTAD9cKsQ2+e1DVtD1zWefRaOs/iYRVodPL5qHsf
	hjzGi6erIV/o5jLON7qxH5+rpAfzAsGtYVI9e0w1mNF+wbfndmZUzh29
X-Gm-Gg: AZFdTZe65L9gz/vM+BvyYOYZECW4ilxg0WD+4UHg8grW35c05K0ysR3cEDo4g2LfGKf
	iF7+L2KpWSEg86QrIdNEsCGuwOmagBIgjbUspQ6C4gT2uFQ0aouZ6sRhDgs0k8mb6V5S5KZ1LIA
	iPKTkFB4zUNgx4YMzwTYGdLGd3hq83SOUaFuxOm8nbMGLlgAuBOpQtv5+fexmJ6zERlqgIxsU/r
	GdiJQtgrhJAM6Tvbo34gpz5AdyMG+ctAY+L+FsO8ygIMvhCH5RRDzyscH8u4ZukuicI/eKD9YfF
	zK5i21txQmG45J5SHxJF7C7KzAKID/Krhxcg4nYUjzbZ4SWwQyVwI9p7Pr2K8/ADandh94pKCjH
	gezQLvHOL0Ognqgk0TLxOoXjkDZO82/lwbqIvp/Qlu84D1rS545iWTWry2976n5rdjpCWM8RADj
	vuL35L/DJyEntvi5J8R4uM4qvqVvdIdG0gZkAVMfdzVz81AHnUYO9WZRgCWm5l0SJWAKlF6QXl+
	S3tXrVLu2beEleMqZBE7a8zs2QfhxE3RoHfNN8BzH42JFDWzVwuht18EhRmpgUbOJhfDLMra27s
	LHVBHRZwdxLjUMDN38IbZuN5sbIMcrR4v2YgmTzMlZk1j3GAStlGIiWvk3NwXen2yHkGon08UgI
	aTkNczqh3HsjzSYykyrRTRggB/7WH2tWMwyf+WCvceD5S8zFaykr/6k3e0IYr98etPS5wH81FuU
	zpAITBQZuINF1BB9RFn2XJ14taYXBEBGSX6l2DFNPj7QE5neMZrBlJdtpU1Cuz95j8smzD5q3m8
	bQ=
X-Received: by 2002:a05:6830:25c2:b0:85f:6f:6c39 with SMTP id 46e09a7af769-8646bebf83dmr42115a34.13.1797012850412;
        Fri, 11 Dec 2026 10:14:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:02 -0700
Subject: [PATCH v12 11/11] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-11-baf5da5c300f@gmail.com>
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index cbaf712afab8..ed1471da648a 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -663,6 +663,21 @@ static int dw8250_setup(struct uart_port *p)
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
+	return dw8250_setup_rxtrig(p);
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -936,8 +951,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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

