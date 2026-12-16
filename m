Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388013;
	b=vh9MspDT4hAfHG2ss280XwRezfYlveU298d8ELI2GP3qoq09jEz64fi/Nuii0fa2Y7KK
	 TFNHwkD51Wmj/eq/K6jM1op2IO54ldX7C1lgZfFyeUtEeFgXjetC/tUW6zsbp6DhjuueY
	 b1XyQAfhu6go0T/X5W0EjI1hfFpi9mqAzq55OvVjUq2bR5uyUWduYPIUaeHlNSvg1U7xA
	 0WZleB/V3cI0kklTKcbtFy0GoGsJoG0LA6Hq/C4dntoUMlp/NSpmyQ32HKAke6bpXMuWW
	 hNkg+lMScRqOjvU1xrBWh2HgSbt46mcYYAXwB2qXNjvfZGtz3zArWmL2yez/XotVw5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7PlN5dxT5w7NKeKfoUzorW777Aedi9SxtWhkRhS6qiE=;
	b=v+TcQr5whIs5xR96DaowzhsKLA7HteXdh22kciag3oanhQehcOXeupDU4BrlSPWzaAy1
	 FOKotsUfwIbyGZ2lAKFIqcJkstF/ElJLMrPRR+FdfrN+t6Dcf6gC7h/Bt/f8+2kPKzbYS
	 6z4ArU3dzTvMexHFv9Jrm4pwiiUp4RmYVs/7oUadYfBxBpMNEpcakMVmD/NztsQBTOlio
	 OK+Ms2UaXtdotg8Y14X8/9V5m4/SH/9BR/nbWmBvUZcBTXUGq92AMfnoGc32ca+9SagrK
	 bZs/jINevBjew1T2DkxCiW91jUlKWJb+0JuxPXFPEbGMWMtdYewkqeqREZtBpLuye2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTXTwtBl;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA17606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA17606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTXTwtBl
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86473d9d91eso721001a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388011; x=1797992811; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7PlN5dxT5w7NKeKfoUzorW777Aedi9SxtWhkRhS6qiE=;
        b=BTXTwtBlnJOl9M27Wkwxet32EO0doQl9MDKv6BxX3KRAPjXycCHPQ3R/8ruUSwOt1c
         f8AbKDlxjW5L4qUdB2kNXJcLXFv8FDEngbe7atLn8Utawpu2Z7SkSRrWO95slI/JNELq
         kUDksLgzdxNLx/IqXGGTLdlA9P+1NLKLxQzOK3IToS9LabuukVP5zg5ZRsUQoNITG02g
         wU5fAbGE+Sm72/bIYc9IFsorXPcs01Ac205hCdjCnnQiiP9yjvSo+cfak6sq/1gxb+X2
         iqivm8QhnoL9i+Q9SAKo9J6aAHS7S2rTpUTHLdxkoixDEhp02fp1DjrRTiydzoNUzjp6
         hhLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388011; x=1797992811;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PlN5dxT5w7NKeKfoUzorW777Aedi9SxtWhkRhS6qiE=;
        b=dWRgMuEN5oiXV5pdrg2lxxq6iygfbd9j5kLHAgnxKH+Gocf1ITHyGLiMNpsZ2EM3M1
         2sHO6MKJtV/TOjjxbOxGyOhAiK6aTjsaVww+v+IhUEyKkS87cqWC5BiXy68MX3+4PU+Y
         NxbiUu+cHVORyG/jh4QwIoMxk2zwlZh/AqPTu2VgHWy94pG4w6xYFDG/rGevcvfZI8gn
         B2GnoqL9ao/mDLCWnX7MhIisDPl0Fz4iIDkVmGmNF0GYzT/wO8TjqKfC8C8+ujEOXD+T
         ThOP4l4pkN9Lw0YoBLULdmAQmpKlGHSoCJWv1+HBhNat5UFdYRlOsyVQidM4bshsZBFh
         Qujw==
X-Forwarded-Encrypted: i=1; AL+hErEEGFWA1T8Jo4e79IzEabKgI+6uihC0S4/AhMZyXDGwaLfZRzjNzpe3LW+ZlfgGzGVFu/lYeL0tPSWrsA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXs1RExvyYSH+azTQvkTKtba0AjnstsNYXdPIsVC7AM4EdfoTe
	fo5KHQkGMxSkrnXC6l6mlc4sBzeIrIIA4ke5gjez2w9PTIKorPRxBSCq
X-Gm-Gg: AZFdTZfHIw24uJ5iUhYWM/2nzOUkIlDUzJT9rw061u8J2VIuN+iL/1u1kxithRNYgN/
	h+dYPZef8TMZ5WqK2TTld1m6C6oJKe2tQw4JvrzcJLU1mk7jViBY1B68IwHf9EuglgR92tzS5pG
	ZMQXIeQcsY/p9xI97DpuVX9qNudJJtg8OpFMZc1t0b02sgdqLWptO6W9r57o9LyPdcqfTzeT1ZX
	t3MnojQw6D5ySApRnWjFWAosAuovjMwDEMlWaPhsZjvz+UwbK7KPKLlqxkCg6CaBQYqIigQ7/bY
	QVDivhtdnjT84lXJDxA2zB7jxFKrbMwrAkZiu5b9qf7A0ELkUpo7X47CTdWEREAwOI1Ky3+6J+R
	lbiUd+WCVHJGgysSm7n2urzbNRG9Xxhc4VFhfMkq5mp7N/0OiKmRNJWDPW1ufuLxBpZVXdY+wQs
	d0We5AgNE+gJ6ANF2ILIw2sWwGY+U5BGN1c5dHXgcf9s7FdD9rTXXKy068oEAcDyGWFppAOZDR+
	JnkUC0fDiamCdvXaMT8bGK2ReZaUgeQhygmV4sxWEjpmZ1MLYB3OSh31WwUvLrbvknRrfZZCdvL
	Aa1OffOiiS7AizxUm2CZNNSjaBzNJICVVlo39CZTcjKPY9rVqjUC6WafC15XbE+sUMGtwMYehUt
	HBpeM8qzpsNaZM3xbJBVeUYyjqgasfJtsgnF9ESsoRf5TcN44HwLYAOnVU0OtC7Eu+uWUi5ni+j
	aS+26E3/QXiY8lkEv0U8Qukpk+kHcH/SAj0mM1W/rNMvqYzWfMQQX34TpremVo0BQq1pXzBJsMm
	qk=
X-Received: by 2002:a05:6830:2b13:b0:862:b2c2:9abb with SMTP id 46e09a7af769-8661cc4a762mr629248a34.15.1797388011246;
        Tue, 15 Dec 2026 18:26:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:40 -0700
Subject: [PATCH v2 03/16] serial: 8250_dw: preserve BUSY-safe fractional
 divisor programming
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-3-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Leo Yu-Chi Liang <leo.liang@sifive.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

On DesignWare UARTs with a fractional divisor, changing the baud rate
while the UART is busy can write divisor bytes to TX and IER instead
of DLL and DLH if the LCR write fails to set DLAB.

dw8250_setup_port() replaces the platform divisor setter when it finds
a fractional divisor latch. Checking DLAB alone would not suffice:
incoming data can assert BUSY again before either divisor byte or
the write restoring LCR. DMA also accesses the data registers without
taking the port lock, and these alias DLL while DLAB is set.

Install the platform setter after probing DLF. Write the fractional
and integer parts together after checking DLAB and restore LCR while
still in loopback. Wait for TX only if it is active and only clear the
FIFOs if BUSY persists in loopback. Preserve the live MCR and interrupt
mask, which a console write may have changed temporarily. Avoid IER
and RX accesses if DLAB is already set.

Pause both active DMA channels before switching banks, including on
16550-compatible ports. Unwind a partial pause and leave the divisor
alone if either pause fails. Require pause and resume support when
requesting DMA for these ports so startup can fall back to PIO.

Fixes: a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted")
Cc: stable@vger.kernel.org
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Tested-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h       |  24 +------
 drivers/tty/serial/8250/8250_dma.c   |   4 +-
 drivers/tty/serial/8250/8250_dw.c    | 133 ++++++++++++++++++++++-------------
 drivers/tty/serial/8250/8250_dwlib.c |  13 +++-
 drivers/tty/serial/8250/8250_dwlib.h |   1 +
 5 files changed, 102 insertions(+), 73 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..7c337a03ef4b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -26,6 +26,7 @@ struct uart_8250_dma {
 	void			*rx_param;
 	void			*tx_param;
 
+	bool			pause_for_dlab;
 	struct dma_slave_config	rxconf;
 	struct dma_slave_config	txconf;
 
@@ -394,26 +395,6 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 
 	return dma && dma->tx_running;
 }
-
-static inline void serial8250_tx_dma_pause(struct uart_8250_port *p)
-{
-	struct uart_8250_dma *dma = p->dma;
-
-	if (!dma->tx_running)
-		return;
-
-	dmaengine_pause(dma->txchan);
-}
-
-static inline void serial8250_tx_dma_resume(struct uart_8250_port *p)
-{
-	struct uart_8250_dma *dma = p->dma;
-
-	if (!dma->tx_running)
-		return;
-
-	dmaengine_resume(dma->txchan);
-}
 #else
 static inline int serial8250_tx_dma(struct uart_8250_port *p)
 {
@@ -435,9 +416,6 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
 	return false;
 }
-
-static inline void serial8250_tx_dma_pause(struct uart_8250_port *p) { }
-static inline void serial8250_tx_dma_resume(struct uart_8250_port *p) { }
 #endif
 
 static inline int ns16550a_goto_highspeed(struct uart_8250_port *up)
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 7d42afe1ce33..783ba6d5a985 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -255,6 +255,7 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	if (ret)
 		goto release_rx;
 	if (!caps.cmd_pause || !caps.cmd_terminate ||
+	    (dma->pause_for_dlab && !caps.cmd_resume) ||
 	    caps.residue_granularity == DMA_RESIDUE_GRANULARITY_DESCRIPTOR) {
 		ret = -EINVAL;
 		goto release_rx;
@@ -275,7 +276,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	ret = dma_get_slave_caps(dma->txchan, &caps);
 	if (ret)
 		goto err;
-	if (!caps.cmd_terminate) {
+	if (!caps.cmd_terminate ||
+	    (dma->pause_for_dlab && (!caps.cmd_pause || !caps.cmd_resume))) {
 		ret = -EINVAL;
 		goto err;
 	}
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 38130521534f..5414ba6ecb36 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -87,6 +87,7 @@ struct dw8250_data {
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
 
+	u8			saved_mcr;
 	u8			no_int_count;
 };
 
@@ -108,24 +109,46 @@ static inline u32 dw8250_modify_msr(struct uart_port *p, unsigned int offset, u3
 	return value;
 }
 
-static void dw8250_idle_exit(struct uart_port *p)
+/* The port lock serializes DMA callbacks, but not accesses to RBR/THR. */
+static int dw8250_pause_dma(struct uart_8250_dma *dma)
 {
-	struct dw8250_data *d = to_dw8250_data(p->private_data);
-	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
 
-	if (d->uart_16550_compatible)
-		return;
+	if (!dma)
+		return 0;
 
-	if (up->capabilities & UART_CAP_FIFO)
-		serial_port_out(p, UART_FCR, up->fcr);
-	serial_port_out(p, UART_MCR, up->mcr);
-	serial_port_out(p, UART_IER, up->ier);
+	if (dma->rx_running) {
+		ret = dmaengine_pause(dma->rxchan);
+		if (ret)
+			return ret;
+	}
+
+	if (dma->tx_running) {
+		ret = dmaengine_pause(dma->txchan);
+		if (ret) {
+			if (dma->rx_running)
+				dmaengine_resume(dma->rxchan);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static void dw8250_idle_exit(struct uart_port *p)
+{
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
+	struct uart_8250_dma *dma = up_to_u8250p(p)->dma;
 
-	/* DMA Rx is restarted by IRQ handler as needed. */
-	if (up->dma)
-		serial8250_tx_dma_resume(up);
+	if (!d->uart_16550_compatible) {
+		serial_port_out(p, UART_MCR, d->saved_mcr);
+		d->in_idle = 0;
+	}
 
-	d->in_idle = 0;
+	if (dma && dma->tx_running)
+		dmaengine_resume(dma->txchan);
+	if (dma && dma->rx_running)
+		dmaengine_resume(dma->rxchan);
 }
 
 /*
@@ -133,58 +156,68 @@ static void dw8250_idle_exit(struct uart_port *p)
  * !uart_16550_compatible, the writes to LCR, DLL, and DLH fail while
  * BUSY is asserted.
  *
- * Context: port's lock must be held
+ * Context: port lock held or console owned for atomic console restore
  */
 static int dw8250_idle_enter(struct uart_port *p)
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
 	struct uart_8250_port *up = up_to_u8250p(p);
-	int retries;
-	u32 lsr;
+	unsigned int ier = 0;
+	int retries, ret;
 
-	lockdep_assert_held_once(&p->lock);
+	/* Atomic console restore relies on console ownership instead. */
+	if (!uart_console(p))
+		lockdep_assert_held_once(&p->lock);
 
-	if (d->uart_16550_compatible)
-		return 0;
+	/* DLAB aliases the data registers even on 16550-compatible ports. */
+	ret = dw8250_pause_dma(up->dma);
+	if (ret || d->uart_16550_compatible)
+		return ret;
 
 	d->in_idle = 1;
 
-	/* Prevent triggering interrupt from RBR filling */
-	serial_port_out(p, UART_IER, 0);
-
-	if (up->dma) {
-		serial8250_rx_dma_flush(up);
-		if (serial8250_tx_dma_running(up))
-			serial8250_tx_dma_pause(up);
-	}
-
 	/*
-	 * Wait until Tx becomes empty + one extra frame time to ensure all bits
-	 * have been sent on the wire.
-	 *
-	 * FIXME: frame_time delay is too long with very low baudrates.
+	 * Mask interrupts while draining the UART. The console may have
+	 * masked them already, and with DLAB set this offset selects DLH.
 	 */
-	serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
-	ndelay(p->frame_time);
-
-	serial_port_out(p, UART_MCR, up->mcr | UART_MCR_LOOP);
+	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB)) {
+		ier = serial_port_in(p, UART_IER);
+		serial_port_out(p, UART_IER, 0);
+	}
 
-	retries = 4;	/* Arbitrary limit, 2 was always enough in tests */
-	do {
-		serial8250_clear_fifos(up);
-		if (!(serial_port_in(p, usr_reg) & DW_UART_USR_BUSY))
-			break;
-		/* FIXME: frame_time delay is too long with very low baudrates. */
+	/* Drain any outstanding TX before redirecting it to the receiver. */
+	if (!uart_lsr_tx_empty(serial_lsr_in(up))) {
+		serial8250_fifo_wait_for_lsr_thre(up, NULL, p->fifosize);
 		ndelay(p->frame_time);
-	} while (--retries);
+	}
 
-	lsr = serial_lsr_in(up);
-	if (lsr & UART_LSR_DR) {
-		serial_port_in(p, UART_RX);
-		up->lsr_saved_flags = 0;
+	d->saved_mcr = serial_port_in(p, UART_MCR);
+	serial_port_out(p, UART_MCR, d->saved_mcr | UART_MCR_LOOP);
+
+	/* Keep pending RX data intact if the UART is already idle. */
+	if (serial_port_in(p, usr_reg) & DW_UART_USR_BUSY) {
+		retries = 4;	/* Arbitrary limit, 2 was always enough in tests */
+		do {
+			serial8250_clear_fifos(up);
+			if (!(serial_port_in(p, usr_reg) & DW_UART_USR_BUSY))
+				break;
+			ndelay(p->frame_time);
+		} while (--retries);
+
+		if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB) &&
+		    (serial_lsr_in(up) & UART_LSR_DR)) {
+			serial_port_in(p, UART_RX);
+			up->lsr_saved_flags = 0;
+		}
+		if (up->capabilities & UART_CAP_FIFO)
+			serial_port_out(p, UART_FCR, up->fcr);
 	}
 
+	/* Restore the live mask in loopback, before changing register banks. */
+	if (ier)
+		serial_port_out(p, UART_IER, ier);
+
 	/* Now guaranteed to have BUSY deasserted? Just sanity check */
 	if (serial_port_in(p, usr_reg) & DW_UART_USR_BUSY) {
 		dw8250_idle_exit(p);
@@ -208,6 +241,7 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB))
 		goto idle_failed;
 
+	dw8250_set_divisor_dlf(p, quot_frac);
 	serial_dl_write(up, quot);
 	serial_port_out(p, UART_LCR, up->lcr);
 
@@ -686,7 +720,6 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	p->set_ldisc	= dw8250_set_ldisc;
 	p->set_termios	= dw8250_set_termios;
-	p->set_divisor	= dw8250_set_divisor;
 
 	data = devm_kzalloc_obj(dev, *data);
 	if (!data)
@@ -803,8 +836,12 @@ static int dw8250_probe(struct platform_device *pdev)
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
 
+	/* Use the platform BUSY handling even when dwlib detected DLF. */
+	p->set_divisor = dw8250_set_divisor;
+
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {
+		data->data.dma.pause_for_dlab = true;
 		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
 		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
 		up->dma = &data->data.dma;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 3e80749db26f..0a2bc8a3c91f 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -55,10 +55,21 @@ static unsigned int dw8250_get_divisor(struct uart_port *p, unsigned int baud,
 	return quot;
 }
 
+void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac)
+{
+	struct dw8250_port_data *pd = p->private_data;
+
+	if (!pd->dlf_size)
+		return;
+
+	dw8250_writel_ext(p, DW_UART_DLF, quot_frac);
+}
+EXPORT_SYMBOL_GPL(dw8250_set_divisor_dlf);
+
 static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 			       unsigned int quot, unsigned int quot_frac)
 {
-	dw8250_writel_ext(p, DW_UART_DLF, quot_frac);
+	dw8250_set_divisor_dlf(p, quot_frac);
 	serial8250_do_set_divisor(p, baud, quot);
 }
 
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 39fcb1b323ad..ec3043cad899 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -97,6 +97,7 @@ struct dw8250_port_data {
 	int		srbr;
 };
 
+void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
 void dw8250_setup_port(struct uart_port *p);
 

-- 
2.53.0

