Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237749;
	b=dWmHfxqHLbw4tyivj4JJi32/Sg4nUkrW3RngF8Kr9z13TdsM9m0BRFxkMEx2hJoBIoMt
	 8P4FkNjS88NnZb8ln/4U+cKynI/auCGqlIkp4nd3YrbsXZun72OMhQ24vAaK0A9VcNfEx
	 fSZXkeBwUPCGrf+u0nLDPPcLs5or6hm1sKdaaPZfL8Xbbb2JLhv1uXZrwdDJoYUYGj9N/
	 SbzySNmcUSXU3xUOV3f4e9YcUYSRWp7WmnkyyteIGZ2rIJJISco4woIDvClw96Lt3vOPH
	 gcU82z/fNVeKTD1chRG3DACyk4xVNXkFTnZzKZ67emSkKuNErxTwuynhgZAULDkwj4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
	b=kTU5ZzYQc8cZVITGT7T0QHwAOYdLAwXim3qc/Yt9K2JRLDY/JDnjmkPeCwS8EBP0zoPz
	 yCpjBiHaZnLvFnMjBdacfeFNQyi24BiqsWl7lZW98maROJHEs9t74xm4h7U3eG5694Grm
	 8RimVEd9ivZ1VxjaggrEVKZ51CXc0RSanJNdjSiWHS07y+8IKgbWH+kl8agV6cKNIIbwt
	 SJczYVuYg/j6kL+k8Hwp+7daYjo5t6DTSEMH8NFwsHHyXBeWhhSzfGluzkgQ5ZynSA8fu
	 nY+yZXac/mVaIFhVxsHE+i0EvViOuFCb28QQB2mx3Oxh6pcxK+MAhqd3CeaeguGY/mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2QumhGK;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75152606A6AA
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75152606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2QumhGK
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8629fc8ad64so1836448a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237748; x=1797842548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
        b=v2QumhGKTLxqeFWtgqntRX9mvobs0nmG8wfDnjPcre6FM3+Rq8JL328POnOMF7PTJ2
         84tDFduyt+StjILKEGkmkk+4rffjsmJY12Nv9mOXnFLZJ184EpazNy9P8E2bm9Lns23d
         F0+4IKH8y34G7+pE9vuvzb8Jybuysdj7iq4KyjZGhqZwdX8uqtcDQ8iqdfpkPOisw1J3
         MYF2teaZI5AZce0IoqHKbP7vqVPj3OIxWTFR18P1MFTFkW0wMMUkU76IZBbj+xZyTHJT
         Gm7rzoJNz/gVBKGJLyUF0mGJJ7j2P+kiAniblZaVhdb7SEbfnO1pC0FQPA3CJfju0sOo
         3a9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237748; x=1797842548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
        b=rU4ZVotMuCCs5T+dMcjfFlbI+9sSZqVmXy2ubuKwcVazb8vgQcKeS6YsB7EfEWf2JU
         k1YMOdMLtyL/xFfh80fTXWg8caUC0FMz1givoq9vVquchuutErCnI0Tyf9x6RlQsNu4b
         qWeNFjdbApbtESSSqd3urp0hPU0j8n53LuqBESbh0reRBlWYHzXFwvBZrgFM13vDvZCB
         4kGRBY6QtPcau+3NyU4pWAxaGa+6b6Av2eGQosxtQDAcSQzSGWxyahqHFvVI1WJmwqsB
         Yf30HRacVNydm+rGn3GBbDd0qT75seQqQ3VqJTpQfIrZgtao0ayAJRqa+1BG6eITV+t6
         Oy4g==
X-Gm-Message-State: APuU4Z9EDayHFyTPGHk/FhMmnEcjFTCLsWOYMap0ynZHrjpqP7uDD7An
	r7Nj86Olisj7lbiDsm1pzVIjDnHueYv0fiLguF2qyiWe6h3Ok9gTiJUX
X-Gm-Gg: AZFdTZfvvbYDRLKw+z2USp5DnHa/FdCs+NU5K7Jt2EVUbF6evR0DUFG+6OfgNH+qTbW
	qVmxlxebwT+GfGmKlDxf4ZP3ePPlSt2xsRrEKUyUVW7eANCwEgqEhvbw9Pi8IdTLjWjnV2ltcR7
	VdD323szYDGIxdect8cSX3SNoCJXMfhwIk/MXLsl8/givaJV/p3Qv9Rz8MYFGGfXfUZ4v5Gaura
	82qVZ6JfZdmQ2RokOVLqQd9PD+ZsQNdAvAqi6RqOEJS5qHUJQ1I7zIQOGtvMHVYygw7i13PEWd1
	wh3zmYCr49UMFB1fyooC1qRZ6y3mbHkQD9zT6yVlUXO027CAtBe2TKj75JXRm5oydMNJswpr+Ep
	6BlOZF+w9je4HEuuPPhRsF6IYRVzS1xm1hFy5ZeACs4jKQQHscIpZ2otfvq3TecEsreaJ0InPQ1
	ko73O6er6yNr2HaYDnbAckXBnNP42hy+6RI4Y9ZA95AihuiE/Bfr4xSS7nQUJE/kiSprFQcdpoK
	mepBLJhRMJezYI0XQMbxBvKNKjvsfX36CuQibZr8kUYDclxDQEfcUJKPEPnf0TwNbl3xTpZdssF
	CMcXjPhu8T3debZnq25/WqiOF4+0R8EuGIEcrqCmYj7inEuQjmPkdEl9FQuxzeQYjd/1Ij3q1Dt
	3HjGqOf0bSWmKrdaAglD3Z/T5moa/YcZsO56Vb1WjwiIbTUJm20ai/NuHcc7jlBMQrylH9tigkC
	IHs/lIfYdybca1efKbMDSBO0DBh2C8FHjJ03hAwX7Odugmb4n5BEIj9nyYHav30E0oZ4k2oNjC5
	NIk0A==
X-Received: by 2002:a05:6820:820:b0:71b:d053:164f with SMTP id 006d021491bc7-71c624fd714mr6155360eaf.64.1797237748405;
        Mon, 14 Dec 2026 00:42:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:19 -0700
Subject: [PATCH v13 04/12] serial: 8250: widen RX trigger byte counts to 16
 bits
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-4-e5ffcdff34d8@gmail.com>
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

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection. TIOCSSERIAL can change the configured FIFO size, so check
the Moxa trigger against both that size and its physical 128-byte FIFO
before writing the byte-wide register or updating its cached value.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  5 +++--
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..1f4f66321d41 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -69,7 +69,7 @@ struct serial8250_config {
 	unsigned short	fifo_size;
 	unsigned short	tx_loadsz;
 	unsigned char	fcr;
-	unsigned char	rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
+	u16		rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	unsigned int	flags;
 };
 
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..3b2c3e7b034e 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -48,6 +48,7 @@
 /* UART */
 #define MOXA_PUART_BASE_BAUD		921600
 #define MOXA_PUART_OFFSET		0x200
+#define MOXA_PUART_FIFO_SIZE		128
 #define MOXA_PUART_TX_TRIG_DEFAULT	0
 #define MOXA_PUART_RX_TRIG_DEFAULT	96
 #define MOXA_PUART_RX_FLOW_LOW_DEFAULT	16
@@ -257,11 +258,11 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 0d7ffdedf339..39e86b3d6eb2 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2977,14 +2977,14 @@ static int serial8250_request_port(struct uart_port *port)
 static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
-	unsigned char bytes;
+	u16 bytes;
 
 	bytes = conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
 
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
@@ -3043,7 +3043,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3064,7 +3064,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3081,13 +3081,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
 	struct tty_port *port = dev_get_drvdata(dev);
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
-	unsigned char bytes;
+	u16 bytes;
 	int ret;
 
 	if (!count)
 		return -EINVAL;
 
-	ret = kstrtou8(buf, 10, &bytes);
+	ret = kstrtou16(buf, 10, &bytes);
 	if (ret < 0)
 		return ret;
 
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index ca8d009e5c36..e2cebb9e9bfa 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -460,7 +460,7 @@ struct uart_port {
 					       unsigned int quot,
 					       unsigned int quot_frac);
 	int			(*get_rxtrig)(struct uart_port *port);
-	int			(*set_rxtrig)(struct uart_port *port, unsigned char bytes);
+	int			(*set_rxtrig)(struct uart_port *port, u16 bytes);
 	int			(*startup)(struct uart_port *port);
 	void			(*shutdown)(struct uart_port *port);
 	void			(*throttle)(struct uart_port *port);

-- 
2.53.0

