Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237751;
	b=WcQrtHRmHfzzHalJGcokwDFsckTNP6yX3bzjrX2mUA4esCRUYcYpApj6OKbVgptQQiqJ
	 +QFHJMBO0TO5Kfrp/L/wFWCIZJsVLW19FnIGZHFrMvhoZxYdDRvQPemEZ36MChBB+k7FL
	 2ziPjiU4Ul1Q/h3/rXPTQ+A0iJ1BWjxX1pqGaPgCQdrkENu41oGXD/6zsVJUUrKvN4IbH
	 WLZQlTK00N5as2NL35umQbc0AMqz2VSbq0+aoeHnbdAZAfCFB9/ypt1w8zRECLj7r9KSk
	 yRdiUfJ7roLuVTbPhVLZpHDLywomknvoWwL+gT+HrlIi3ZdQ/jJfH2tI02RgfL8DRbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
	b=s31YTrWuJTt8hU0aUtHs7dGKs/LVewAgjAhsjB0RxUcToIvPHB70JyMKqNqwcAHs+D18
	 W+cX/tUu6t1Z3VkRSOooPehAjNYl6dXHH53W67q5gEPm8jNWZEzYtWzQ6qPelIprQLGkK
	 Ts55cXP/W3binrkc3SWHmpj5D0ro3Ll2B+xs0aWHvWqMLQTDKBb0repk7VFg3/afG/wOF
	 nYuykPFxqiQaeeWwgOcm0L8er1DhC31JDDJkYIh4ifxI24lkotVBbI3l2YJEB+gYU4Vqi
	 hAmDkFri3EKuPC5+P2rBWhJ4CwcSLoLZoM568m78ZzYSyxeMDzskA8jiwVaPe1dD8HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hN/4+1Wb";
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFE9606A6BA
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFE9606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hN/4+1Wb
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8629fc8ad64so1836468a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237750; x=1797842550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
        b=hN/4+1Wb0jBsnG+oGU+5qXUzrhOD62ExE3TcBX7zmL6UF+X1OQrXNeOy4NHaSj1fct
         N0WT/9FtxlXvUA+T4n7tIBuDub0fwGwmPWNj6nwvGluPl4avXwB3wR912Ki2h4+3mwuM
         t0efueztrVEUsQYm7rmgsb4PWPk+zr04fhcXAQcFZAfC4ODTml+7VTGel7ZzdJbqfmDo
         Cr+WEg/idELQy49lypH3oPpZA0efeFHLI8oi8t6VxLlRyoXgj7zQ+79DVtCCktQu5dMG
         H+LGYNloW+bG+31ztBN5d3KTZnDvSL12yz8teM9gK/hB3ZRB+9ZSjgwkDvlx90eKA8a+
         mIdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237750; x=1797842550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
        b=PAAT40S8Lyfi2z+9tRawcGJ31TElqJ/KfxbRc2i9AD5NXQOPM7nly+JvF3qXW037Cp
         a3BKfv+jDb8nFqshE/y1TdQKY+CYrL8KMAnJ7RXrz8FJFdDSZvO4pD9obWoUsNsx1Vbn
         7EYOtCuW4DBUEY/Yw0lEsixs9lORUUlIL/UTCHnSoIJYHRNveAKZgKs1e3ieSW9QrqHq
         D5i6mprHNYd7comcf530uDVlXcHH34T4Bf8s9jk3XjsZf8toJdD+Xz3+Thb++cezz1lV
         zmi9c9cBTg3fL1QGDnCKmpGanJuJf8i5B7h/qrMg5JGalTXmkkG38ON/iCzdPxQ07tGB
         lfYA==
X-Gm-Message-State: APuU4Z/th/DqBFCg6eRZdaTbyZ7+4F4XqUTYmuvg+oKDclz4E2IrD2Bi
	IkHDh5NQXiC3K7KJemJCYuD/Ry6UwvhGItc5sz5K0xFhMEUdyNtOeSPn
X-Gm-Gg: AZFdTZccPQMnwM+N8FO9IG7ExphXl2QqOsdZKRp0e55nI7+IxGvZVAV/vL852CmU65Y
	uQzwOCP1McEjDnxRMMXRxJsR7C0IjKrr2zMG0phL5vWsyvW6Ljb+aOHsrKBsxc1b/t3NLdstpSQ
	m3DedaVpJ5X++p1ro7tE5nvGVDooWv2Fx+WjVJoPYz0iDCv7kODwX3cl99YXfhcFQAy6LI3UfTw
	BxIjocF6RjxQmkthQmCrZDeYDRCR/zspl49FqZc6snvBLZ7grr+x0RXa4vMVjowVVHgRQuaMjuW
	s9WrUqxWN8dwWNQ9OpCR4bkLJ1D5nzYKtPwKJCLXPUsMlpdssfCyBEf5ELCwJ8Got1k+bM+34Hn
	4IWNU2IidjT3lPi+mLHdlJ/kei0P4/nMZo5XG1xLtAdGfvUd9qy4Xv2bVOJAc8LBPle8ES9a22U
	HcnLGQ0eJppwCEwVfqem+6Do99tBE4rRwp60tSbGE/j2m7D35njS55c1l0VCUWVmH4e+7hbTJys
	/R6eBVptHwQs0ojs3vEyRKxELmVG7DrEBPMpl7OP+JF++q04rp7PdeYFM95/JRcGAj/knfxNM4T
	Aqf5EUbJV+jpaNI+ibDoC/iU2ioxsHf3sybgvJg0P1ijnF9KhZVZ8hiY3Y4YTSKx1DYjWuyqUUc
	w8xa4dyEnD/pIE3UV2uksXTiF99jGD58/Uf3cN9taHu1hB49Md9L0H1uSBTQ7+o/cXehr/uZEaD
	VIbivu+StU2fI/wrCB15uOeh6qIumlpsh9oA18a9O45W8F2R40jGghX2N3lrzfBh4M+SL28L4tV
	0zm
X-Received: by 2002:a05:6820:290f:b0:71b:817f:63cd with SMTP id 006d021491bc7-71c623f1cd9mr6125976eaf.56.1797237749953;
        Mon, 14 Dec 2026 00:42:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:20 -0700
Subject: [PATCH v13 05/12] serial: 8250: share the RX trigger conversion
 helper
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-5-e5ffcdff34d8@gmail.com>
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

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 39e86b3d6eb2..9aefdd227251 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,17 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (!conf_type->rxtrig_bytes[i] ||
-		    bytes < conf_type->rxtrig_bytes[i])
+		if (!rxtrig_bytes[i] || bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3002,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

