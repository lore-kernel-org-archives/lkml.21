Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533925;
	b=K475bttbBRR5w16DImkd/eHdzGFIpj03jY4DALWXtyPvKipBqAH2dhdH1467W75WOVTj
	 X7rx9x2ZEiqGOicaM/p+wGD7RYCi3VPVeWMVKrEHFuGHBWgha7th1ZQ64enR1TW56sicq
	 0f1o2ohaS3Pq7kBauOuOUZWXHKAxQ0YbEizqL6rZO9+cVUIJebaUwFcQwZdkNF9Kz7fKy
	 1XUNWyOA4jHoJNust1FHgvUIi0nAMhbrDkUsEy1V3uraN0GqCc8RfGDKpcKzddFOIVjsD
	 cBmREp4bfjlyKUMnJs2LgsOJb0pp+7Kub2mjw14q5hmgSfvYvrbOd4lPPZIJdUlYkuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
	b=ulfxt12vYlxKVklDb+cQOwrgZdnKqO3A2kadugJdmcz0Beq/n6gPtLkQY0PpBWVtlV3p
	 vyhaty8Y9mZDgWnLr9NtMDHx8U0dg8sdexR46c0UP9WHX3dU1Js/L3bJtn7EFI8Iv+q3Y
	 KYBxMlDkBCnUoJ62tls98s8LnOCpkuHt85W9WcnrX7Ssd+RmOnuI8VHaSKnnEad30TOPU
	 xB0/9JBJzGJB1kietEveQVVGfm65yIUuULbLko36LjHJu5OfyKXqCEqe3hPUaFh4UsOZc
	 B9UVXz5Ngd5DtzevvOtQwdyEuT/nKzwKDh0Iq1qgbLH3awlh0h6MPixYQMAbZPbMrfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWaJSKBe;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B31606A69F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B31606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWaJSKBe
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86621a2b50bso661635a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533923; x=1798138723; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
        b=PWaJSKBeTXmo0lQLXdNVaQoSDsXRXRmd+6Dhc4TuEMGX3aOo0CGtWjT7rMxMHjt0im
         +e4FbeCG0UCbqouAhXilPmMLwLR3v9X/nwG/ETndtcrS297WKRfDkxmx1+b9WnyGTVOl
         SMgUHKkLtXwvfEBDs/iN9qEhlViZNxAnekudWc8T9sDTqLXXD6Pc72ITQrdgdGEeU5EJ
         NcEPTJjvdG0JoAtDd0qK9902yR9X1k93WHX0Rjd/MS/YwCtXuBBFi3ehQrB7x4XfbVMr
         aufh5IGyp56Hx4vdomrQ7/igjfUFaynZ6nQTBLfYSlqLf3uIkpK8kWU2zUY0OY6CEiGl
         L4Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533923; x=1798138723;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i6K3aSxkXy7SgKGN+2lKz5LJgHKmIrqHicw3Nm4krWo=;
        b=U+WeMo68se17MVu/xcntSy4pL+TUpV9h0pkIRRda5E2MH+OlDknZwh5gZeyRqhA1Zu
         kcFNa0ZYpYUJ1mj6BAwAY6zLjCZvcg6Mah1sINZoK+T681i8ywJZQ6CG1g6uRyXdHdfm
         yVxiKJqtWBusr4Up8HHoAEonUy38MYJW85Edg2poH2mbK0UNgwUj0ZxFVhUL1ZduCyJQ
         fe34XBhxujBhSOpW4b38KcEG8AOoDUqyyIOQ+es3nZ7vEIDbsl8bdizAVsiNb6Btt5gK
         fOlppAg4LhNVVdXYHjS4pZIHIQ82hckGuBKmRzsyQ0c3cyshUOZwnlbaoUqjNwiAZ34b
         A2yA==
X-Forwarded-Encrypted: i=1; AL+hErGr6oGmXt+laNV6KTBf5jnhsAW2c7yq1/5Uc0//F0NbtkLP4m9kTKTaVaMCF5PlXE73hVpBPG4PB3QPKR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0IBHJ0BDg/i2I9ZThqcaxwpQxDUN7wa6s8DcpaHU2KlaYE0/I
	CdOTJBE30s6f9GDoHO9nwQuM0GX78JiED7oipZobVBok7UdA4hXUde/l
X-Gm-Gg: AZFdTZfdV+Gt2D9pJh9E+dBR1v46Ui0ZoN+ISN30Hsv7nyQNS4oTNC4UbWx8On4zi1a
	a7OWwBnGtVjnpXlNsNMldFPiBV0SwT4n4RD9L4c9RDPM6om5TOi9R7xlybm108zBAWxOyIG1mE5
	cYjsgPD2D2F050iTZ50vHfua3erWzs4/NB5iJuOrAB6qvW2AcqxdKy6zVJ6kSafoL2JKIdN+gbL
	xVD00zL65HFHmNdq0oMZXzENDEe98wjNKBisLpXcpALDQgdqOIXUdgU1Ibj99G8cW8ljYNamXEh
	+Fw36K644Mgseq5kPXYXEQGuHb8p1bmasok1x6QLgAEdsFPzWoIzvwlgVBoZXkttakZ9JZpZus8
	XZ/fzmLMvFkL0Zx4oOoX4GbPZ+SM/R6e05/jzn0A4VBXWMo5ZvD6p6HUcnU2NPKigVa9OZEk5tB
	qbIVkM/GRwcWz7PzisaByCvbMCxxCFxcywlukpVbFuyw4DDEJh2eWsfM9FbR5fRoigBH7rQkVmf
	IIiM/MyhQJ6LPEOzJ09d4ceK+C0oz4LlHA8Ad2faKSKDz85SGQ1vYJoGYfLtrYeSRd7TuQ1QYe/
	2WOWv9PUjzKJXoGnfKmNmIVyQMJVOi52J/ZrJyPlVgSV1t+vKu2z/NBC8Y9G93kj8fUeoqQmn7j
	nwEe0dgHdX50XJMdLVUkntuXPmGYZsmRQg4AAASU4XOEgL0xrvrXslQL9WX8CgaloKGAY+cuwLE
	oEGWXRcxEjEZMN6uSys4P/1Q0+Y0SKonMx6IEk6KyIq71t5lxYFhqygiC+Gvvfcr3yIb6O9HkDF
	bE=
X-Received: by 2002:a05:6830:4408:b0:866:14ff:2603 with SMTP id 46e09a7af769-866304b6025mr2420982a34.22.1797533923629;
        Thu, 17 Dec 2026 10:58:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:34 -0700
Subject: [PATCH v15 03/12] serial: 8250: share the RX trigger conversion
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-3-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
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
index 92710e1ae7b2..791100b3001c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3000,17 +3000,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
@@ -3018,6 +3016,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_serial8250_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

