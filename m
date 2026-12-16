Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451773;
	b=f4IajYt4bxPSS3x8KEb846BZbWCWTaY3QloB6uOG4CcktSaAVb/NL18GX1u1lHNLgKKF
	 q5eCB/0BIHHGNOAa5DlQNV/SfVmmyZyHSa3UbHNvKf3JmyH7NFjLUBZf/1Wa1n4zCkLyR
	 Kus/G7CfrrcgP8PDA0wuII3uoSVPdYNIEyvAnzdN+YpMS5b7POhbOQnp7f9H3XoVOE80e
	 4K0QMkItIdAdYSmC+XRnZ/sL8VJ9UaYF/nbO13kHklfy++Zlkv9JLQFiZTkDEddfhsFg/
	 qlkZHrOSAVxVVpSgk5wVOq0+1eoz4VtUVeqwpqHDlso9gWClhkjVMpLkEo+FhKy/S0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4fbnlzcqpMtj1YNxW5hZse6ACxwvKedDOvzETyHXVGA=;
	b=l8fFNZPykxxDimtopYNrqFzWQjTNARvz/pj1Q10Wl8uoOufkTK0SdVSpBifs3+WLjLjl
	 8Y7YGIDpM7aE8POSXiCc/qxlugvuiuNjsR+DF9fVeDTma0qEPoE00W0NRAcNR1kVSCydy
	 PSJCgqxaQNr4naztYsxmFBusTgTOhp/q+KGCq18E/18sFJ1LtoxtRLSdHMftFOz8vzfcO
	 gzpA5xA7CmWcflYbwB7PovN66Ux29Y2RMJti/oVZ9DkvKTqgO4r2aeRyUGYdm2scjvOSf
	 Y0ERKQ9pbHrPKQUt4x3ToxWoWNr5amJ+6ti2DeS0s32I3KLWW1B3kuSROAL79y//CIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7ZCuU0p;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE0E606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE0E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7ZCuU0p
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so411015e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451770; x=1798056570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4fbnlzcqpMtj1YNxW5hZse6ACxwvKedDOvzETyHXVGA=;
        b=Q7ZCuU0pAvMfYF7yy2eAle0H8GNUb0QpfkpeMXQDGzBkt4nemzC8BZ2EVoyTmaV3+i
         k9blFUuliNc5ROLGoGlsr+eQpW9nxO31D4Wh0gm3U5cDuT+P/d3yOWd3Q70nVShF53QI
         o8d6hgYuVPYnENDG4na91/gEIq+1QE8FhdWlG1HxE3GedgbItbyl+N9Ce+BrCQdWgrw7
         Fm3Ee/y8SHzv0a1B/auc42KSmNptPryk3weT1L05E/fqrTHX3tpJus5ZLsXjG7F3tuYD
         b+yF27S1FVBCKk+uXKCNkpYiiLuW5ajW1pJHx+5nicnKBHD/zyXrxzJ/IrjkFQ8eHWmI
         7f6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451770; x=1798056570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4fbnlzcqpMtj1YNxW5hZse6ACxwvKedDOvzETyHXVGA=;
        b=bqNJR19yIvEmlxY2DlJa6dR4Bihenb5kEgWzpRGQmDyzH5GQWrCdNKF3/INlzTZL3Q
         2gsNIvJr/DCr9XJLPeKTQOTnGksmWCI9GcMIk70N9BeZw2tjclOEwJaeGTUA1zUcvyKL
         lO+0LnWOTCD8PVLZhtGnJgsbIPxysnSvz4k9m+dymFdjTnUkRU6UiBzZ/L/AdwVR0syW
         xKves5aa+UhECRwxAeOjnB4UJ+d+PrQ4W2e/vcv5TT86VZAyoUo0cBvw3tPCkScxX3Yc
         e6b8lcXYAFFyclz4QnqQc6lTcpixkrBdA1rRkxjwsNjOIIws6QOlxMK6wTCjLVpNVNX5
         0CMQ==
X-Forwarded-Encrypted: i=1; AL+hErHW3vL63iWGYbpq2gX8edpmipLlADDtr8mU7ja93KjZK0OCEff4AirDR62d+nWEncBgoDp20DvTX8DHocc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV1IR0eWVO0xL/iL8TdRkpIIUtACX3Rj+XfPxWcibpvLkmbo0w
	cJt5NMxGGBYWiALcNZPvH7+b3/Sun1qdT2HgXTLL91abucfvyhszCHtd
X-Gm-Gg: AZFdTZfuxCwbZi0OYfnUOCiihPnxlTuxydAuUvZLWc+YdqoieO9jKeIK1hOPgRX2E3/
	F4UBXRfZFkwjHiwBFX3qi9oqOhZ4rRJX9JJWxl2Cg/2Odx0nsKvpnH4Mdgr6yrVQ7Law4QJyJ7X
	jENA+NGyysPYhRwHASnxtU3yZn9vVJuTikvp2ulActPzzXb5oMLd7tpvGj4+TdKfzrP7EwwFpow
	VjA7EdQYd7cNh6xjr7cwbGPn52uWo7MmdrEPg8JJ5gLYsdsdEiw4kpfHRCbWrPpHqzq0CHSwtpT
	mHIFS50Nb8U0Z8yhxo6OZrg6OfcToLVs4DqUE1EaXWw7uPyDGSl2QCwPaveU/MULw6j2FNvkspO
	RhkcWGb+kDrfo8TPmtn6mtWRGArHFXF3KSdn5fu5BGtNVvPfpaLB7dAPf0ikpIG7wPSOI85kDYh
	1nQAXBRMep1QSbFusPVGSP8Vd9LGhbZecs4yByrNWMSZduqzc0l8x940zsmpUbQ2Gsk3htkNEWo
	w9+5paD5Q5Hr8RqV1h9URoKHWmXYvj9ZizTKIFJ/vaI7J9Bso2oyZuz7SY19qHVgmHMMMpmDyBu
	sYjk497DEs1bUXka3zfuy5S3TOxzwhKeoRNVzhRGvRzyVcxaF0PPHGyYR+6Tw1VVhrm9dmeGwKp
	WoXb7X1Ed2+OVcP0ucw==
X-Received: by 2002:a05:600c:a44:b0:4bc:549a:d61 with SMTP id 5b1f17b1804b1-4bd936b2679mr67101245e9.12.1797451770244;
        Wed, 16 Dec 2026 12:09:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm151299855e9.5.2026.12.16.12.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:09:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] serial: 8250: Keep driver capabilities in autoconfig()
Date: Wed, 16 Dec 2026 21:09:27 +0100
Message-ID: <20261216200927.3603489-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

autoconfig() clears up->capabilities and sets only the bits of the
detected port type. This drops the bits that drivers set and that are
never probed: UART_CAP_RPM, UART_CAP_IRDA, UART_CAP_MINI and
UART_CAP_NOTEMT.

autoconfig() runs at registration when the port type is not fixed, and
on TIOCSERCONFIG for every port. For example, a DesignWare UART whose
CPR reads 0 loses UART_CAP_NOTEMT at registration. The em485 code then
waits for a TEMT interrupt that never comes and RTS stays asserted. On
the Allwinner T113-S3 the RS485 transceiver keeps driving the bus.

Clear only the probed bits in autoconfig(). In serial8250_do_startup()
and serial8250_set_defaults(), set the bits of the port type also when
only driver bits are set, as after an early return of autoconfig().

Fixes: 5ff33917faca7 ("serial: 8250_dwlib: Implement SW half duplex support")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Keep the driver bits in up->capabilities instead of saving and
  restoring them: no write outside the port lock, no time with
  UART_CAP_RPM cleared, and the bits stay on the early returns and on
  PORT_UNKNOWN. (Sashiko review)
- serial8250_do_startup() and serial8250_set_defaults(): set the bits
  of the port type also when only driver bits are set.
- Not changed, on purpose:
  - UART_CAP_AFE, EFR, UUE and RTOIE stay out of the mask. autoconfig()
    and uart_config[] also set them, so keeping them would carry the
    bits of one probe over to the next.
  - TIOCSERCONFIG on UPF_FIXED_TYPE ports still resets the type,
    fifosize and tx_loadsz. That is an older, separate issue.
  - UART_CAP_NOTEMT of PORT_16550A_FSL64 can stay after the port is
    moved with TIOCSSERIAL and probed again. The only effect is an
    RS485 stop on the timer, which works on every UART.
- Capitalize the subject and add () to the function name.
- Link to v1: https://lore.kernel.org/r/20261216153555.3036905-1-angelo.compagnucci@gmail.com

 drivers/tty/serial/8250/8250.h      |  4 ++++
 drivers/tty/serial/8250/8250_port.c | 13 +++++++------
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b43..899f901de6d36 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -93,6 +93,10 @@ enum uart_port_type {
 					 */
 #define UART_CAP_NOTEMT	BIT(18)	/* UART without interrupt on TEMT available */
 
+/* Set by drivers, never probed: autoconfig() keeps them */
+#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
+				 UART_CAP_MINI | UART_CAP_NOTEMT)
+
 #define UART_BUG_QUOT	BIT(0)	/* UART has buggy quot LSB */
 #define UART_BUG_TXEN	BIT(1)	/* UART has buggy TX IIR status */
 #define UART_BUG_NOMSR	BIT(2)	/* UART has buggy MSR status bits (Au1x00) */
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90b..6b384778a4496 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1092,7 +1092,7 @@ static void autoconfig(struct uart_8250_port *up)
 	 */
 	uart_port_lock_irqsave(port, &flags);
 
-	up->capabilities = 0;
+	up->capabilities &= UART_CAP_DRIVER_MASK;
 	up->bugs = 0;
 
 	if (!(port->flags & UPF_BUGGY_UART)) {
@@ -1190,7 +1190,8 @@ static void autoconfig(struct uart_8250_port *up)
 
 	port->fifosize = uart_config[up->port.type].fifo_size;
 	old_capabilities = up->capabilities;
-	up->capabilities = uart_config[port->type].flags;
+	up->capabilities = uart_config[port->type].flags |
+			   (up->capabilities & UART_CAP_DRIVER_MASK);
 	up->tx_loadsz = uart_config[port->type].tx_loadsz;
 
 	if (port->type != PORT_UNKNOWN) {
@@ -2306,8 +2307,8 @@ int serial8250_do_startup(struct uart_port *port)
 		port->fifosize = uart_config[port->type].fifo_size;
 	if (!up->tx_loadsz)
 		up->tx_loadsz = uart_config[port->type].tx_loadsz;
-	if (!up->capabilities)
-		up->capabilities = uart_config[port->type].flags;
+	if (!(up->capabilities & ~UART_CAP_DRIVER_MASK))
+		up->capabilities |= uart_config[port->type].flags;
 	up->mcr = 0;
 
 	if (port->iotype != up->cur_iotype)
@@ -3225,8 +3226,8 @@ void serial8250_set_defaults(struct uart_8250_port *up)
 			up->port.fifosize = uart_config[type].fifo_size;
 		if (!up->tx_loadsz)
 			up->tx_loadsz = uart_config[type].tx_loadsz;
-		if (!up->capabilities)
-			up->capabilities = uart_config[type].flags;
+		if (!(up->capabilities & ~UART_CAP_DRIVER_MASK))
+			up->capabilities |= uart_config[type].flags;
 	}
 
 	set_io_from_upio(port);
-- 
2.53.0

