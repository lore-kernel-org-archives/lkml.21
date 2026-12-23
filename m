Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996742;
	b=tGVzQogrqo1c1O+DmnFRUSUt36KLNJ9DyfUPMzsVbCaMf1hHlY8FzWqBdnkS1me+feKu
	 Pjx0nIeK74aCHfG3BlMBpvGBZ64pGp9g+g6HffU9bnAX7mmnJiKZFGSDKPPPrgtZezWBx
	 RftrkVZB9MwPmq3Yov+wrB1JYpqHzUvTmNk7PTNCmNeA8sUcA1MC0YGksO5TJmaDDL/xn
	 Da8dat+3p37x5wDSzq+cQdn48krlhaK04hOy+o4j3E6ne+i/mK5SGEFXqlr+W/TKgRJCZ
	 AsJfH9qVRbnDLCPuwWOpCaYlj4ZvGsoEKuZJ3Qayn5CsbjwgjIdEN7SPXDfKRAXJhPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OQb08eflL+gR0z8WCvOo8qlNj45bKQ1Qb30BAsyy9IE=;
	b=Oq2HVV5FAm4qvUOTOh5Ya5cofELvehcslSwwG1QOWnORg7QvsiUvvS8BTKkMNo/K2JgR
	 FIboZgZc6zom8PMwy28UAqii1ZKLuYQJG+o2qt25kqHFSol/57XkzW2vyVQPoK1tiuI2M
	 3Hl+DH14RgMr2BE+Mf0Xt8oPvUomTidS+GjVnnIe+s1Oqmree/5eJMoPFLgwva27L1XAC
	 DO6tQooNUWJBv4Ltn/TOpc7GalAl5DrEnu5VliIGJpYNvkhvg1Addt8379jNZ2vfsP4AR
	 Eipvr3FI785cwi7KCWREg8Ar2LTr1pvfMnVtzu+kThx5HJXGTQIxAsCqp13K0/cmORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA+fmWT9;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8E860A3830
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8E860A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA+fmWT9
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86649c36fa0so1332822a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996740; x=1798601540; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQb08eflL+gR0z8WCvOo8qlNj45bKQ1Qb30BAsyy9IE=;
        b=VA+fmWT91/kYNgEaIDDJAiNsJbKTXE8m3BukBpQE8ljhWUExEwDAECiaQ3ttXaBXZL
         fiAuqpyJlUUSA4GVfjqUUVEViGLIgaZUfz0jawmPJSUCdvAEZmihfTnTFlmNP+F8jM5n
         +mBJFklyvB0R4/k+XxAzibKYyp2aMLnkAjsY6Llw99DlroIxzOQfosJfkc4v4DQtspU4
         MUEEhArjI+RA8rVr+r1Ta4gxJSTkNqWnROz3qlNoypBU3y8m4Yj/56GkBbsH6KkWV0wo
         Vm8y2VpERh1xop/SlEjbPviEwlUE9Mh5vZzTRh1kzAXAlMuFbQQSRpXTkQGMLBe00hA9
         wx9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996740; x=1798601540;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQb08eflL+gR0z8WCvOo8qlNj45bKQ1Qb30BAsyy9IE=;
        b=xsi663jJwq7C9VDJ677gL2oNrYkkOBBZxmA+WIP7I4GtC2nYL7cB5zuyOmsuEBbqJ1
         oavB56n6GrMUKEddvBISSkObY/pdcuAYsinR+qH4wSbrbRGu0VeiGOaH1GbPXcpjyQrz
         QVrM5IC5bpP5qSZBdFVlAzg4k77AZTcAeWuLTVvTdnffya9SrIKXWL6uMunlPXMdbGrJ
         N4Q//vh+u7wcVtUE+1AmNPtX4dm5V5t9GIBGYjvCOyh72xyyiITwkRcsjsaXocQ34sgc
         L7YU5mdRsp1Ri2hDgioq8nCQBwvm00DYAUFnAj6NKze/bY03X7wb2BaPuIZRvt9Nmmco
         Qd7A==
X-Forwarded-Encrypted: i=1; AL+hErGX/hw8957Y9tSZpnbh17sCprO++rT/3WCwdwg4SBCACokFlqpkmcZ0ojIaPt/IvyESxokLiu8S1WC16Qc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtGg+BmzbDP3S6NS4CP4H1miqSPgDFhFENAIuZRu/fZIfUvaY5
	v1ICjiYa7KWAdapQI+zYEkYpNAt+SQNzov6hZnIyEj2ACnnxdNSViyDZ
X-Gm-Gg: AZFdTZccjbZ3kpr31cctdnsHXSRrA0R3OgF++3EBpqI1XRuwVkZjRBUEGjR7s/XTW6K
	ZCFqnJJxCKtImKnilU9m+zy9iOvqndMNyhjJbVoudpX2JKFky1ZoBBTtzrSK41Unc0hsgfedI88
	AYtAVvK8fxw/Pcr09Ews7tcyb9gMbxnu8dLqaGpnqnKQT9ZCp/0auKn4r8pqgnJXFWVF3bn7POb
	dwqcZyQ1NeN7JtP9eHjzuBvvLzEEBCFyjlcTUvzUdeqDxgiPRGY2tpD/5VfSBBQfNJMMKDqQJ8g
	OSen0BdG5oL6COi8knCLYna9oqGbQcEXcRD0uxm9mPqu77ohachpYT7vzfci5ix6TbxDc1fDAUf
	CDKim5EpSWccdTor35psMGVggJGCFzQp1inZs98zeVSE4YAI/K6skgQMBHewuDCNxPN5XqvqyNE
	0AMzlBVUglZ5vbgwl5QKq5dcALYHLv+UFMhHz3Y2Od7KyxFasMmXSe0jFjp+h4IoEzUYd87s7I2
	8eXTM6X7A7VAMQw/ncRSXt35CZVGcbV+Vb0GbWMlv0nCmecFVyWh4lRdjMutVxxnlK+Fb3EJGKd
	wBVo5xrb2GTTe9yNPaKMJBJzUJO1wyg/PWzEQDY/0MEFIeR1puPgzR7yFviwBz8uzq3CqMaBGFA
	tHA+IJ8vf0tWo8vAajYphoX5SCKg4DCC4HeQSekizU3/vvCiSmH2mU9NHDShmncykmT9QAWYRS2
	WKfhS1bZnA8ecxIqKzzS7J1MGHQdFoHv1KBbmgM2CqY4QopHQwWA6YEI+Ac32dcxI21vPfYrt0K
	m7a
X-Received: by 2002:a05:6830:60c3:10b0:866:5b98:be1a with SMTP id 46e09a7af769-8667b50d9cemr3054575a34.27.1797996740446;
        Tue, 22 Dec 2026 19:32:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:52 -0700
Subject: [PATCH v19 10/26] serial: sb1250-duart: serialize CTS and console
 line updates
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-10-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 "Maciej W. Rozycki" <macro@orcam.me.uk>
X-Mailer: b4 0.17-dev

Calling uart_handle_cts_change() without the port lock lets CTS
updates race with writes and termios changes. Updating shared line
registers while the console is writing can also corrupt console output
or leave RX decoding frames with mismatched settings.

Serialize CTS handling, interrupt masks and line changes under the
port lock, servicing up to 16 TX bytes per locked sample and
rechecking the interrupt mask so a sampled edge cannot restart TX
after shutdown. Suppress TX refills during a bounded line drain, hand
pending line settings to an active console writer to apply on release
without waking waiters from scheduler-locked console context, and hold
RX disabled until the console finishes applying mismatched settings.

Fixes: b45d52797432 ("sb1250-duart.c: SB1250 DUART serial support")
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/sb1250-duart.c | 216 +++++++++++++++++++++++++++-----------
 1 file changed, 155 insertions(+), 61 deletions(-)

diff --git a/drivers/tty/serial/sb1250-duart.c b/drivers/tty/serial/sb1250-duart.c
index b4e1b90e5960..bd1f0b29c309 100644
--- a/drivers/tty/serial/sb1250-duart.c
+++ b/drivers/tty/serial/sb1250-duart.c
@@ -85,6 +85,13 @@ struct sbd_port {
 	struct uart_port	port;
 	unsigned char __iomem	*memctrl;
 	int			tx_stopped;
+	bool			tx_irq;
+	bool			draining;
+	bool			console_tx;
+	tcflag_t		pending_cflag;
+	unsigned int		pending_baud;
+	tcflag_t		active_cflag;
+	unsigned int		active_baud;
 	int			initialised;
 };
 
@@ -278,23 +285,36 @@ static void sbd_set_mctrl(struct uart_port *uport, unsigned int mctrl)
 	write_sbdchn(sport, R_DUART_MODE_REG_2, mode2);
 }
 
+/* Console output and a line change can both pause interrupt-driven TX. */
+static void sbd_update_tx_irq(struct sbd_port *sport)
+{
+	unsigned int reg = R_DUART_IMRREG(sport->port.line % 2);
+	unsigned int mask = read_sbdshr(sport, reg);
+
+	if (sport->tx_irq && !sport->draining && !sport->console_tx)
+		mask |= M_DUART_IMR_TX;
+	else
+		mask &= ~M_DUART_IMR_TX;
+	write_sbdshr(sport, reg, mask);
+}
+
 static void sbd_stop_tx(struct uart_port *uport)
 {
 	struct sbd_port *sport = to_sport(uport);
 
-	write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_DIS);
+	sport->tx_irq = false;
+	sbd_update_tx_irq(sport);
+	if (!sport->console_tx)
+		write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_DIS);
 	sport->tx_stopped = 1;
 };
 
 static void sbd_start_tx(struct uart_port *uport)
 {
 	struct sbd_port *sport = to_sport(uport);
-	unsigned int mask;
 
-	/* Enable tx interrupts.  */
-	mask = read_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2));
-	mask |= M_DUART_IMR_TX;
-	write_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2), mask);
+	sport->tx_irq = true;
+	sbd_update_tx_irq(sport);
 
 	/* Go!, go!, go!...  */
 	write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_EN);
@@ -305,6 +325,7 @@ static void sbd_stop_rx(struct uart_port *uport)
 {
 	struct sbd_port *sport = to_sport(uport);
 
+	sport->tx_irq = false;
 	write_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2), 0);
 };
 
@@ -341,6 +362,8 @@ static void sbd_receive_chars(struct sbd_port *sport)
 			break;
 
 		ch = read_sbdchn(sport, R_DUART_RX_HOLD);
+		if (READ_ONCE(uport->ignore_status_mask) & M_DUART_RX_RDY)
+			continue;
 
 		flag = TTY_NORMAL;
 
@@ -381,10 +404,8 @@ static void sbd_receive_chars(struct sbd_port *sport)
 
 static void sbd_transmit_chars(struct sbd_port *sport)
 {
-	struct uart_port *uport = &sport->port;
 	struct tty_port *tport = &sport->port.state->port;
 	unsigned char ch;
-	unsigned int mask;
 	int stop_tx;
 
 	/* XON/XOFF chars.  */
@@ -409,10 +430,8 @@ static void sbd_transmit_chars(struct sbd_port *sport)
 
 	/* Are we are done?  */
 	if (stop_tx || kfifo_is_empty(&tport->xmit_fifo)) {
-		/* Disable tx interrupts.  */
-		mask = read_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2));
-		mask &= ~M_DUART_IMR_TX;
-		write_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2), mask);
+		sport->tx_irq = false;
+		sbd_update_tx_irq(sport);
 	}
 }
 
@@ -441,6 +460,7 @@ static irqreturn_t sbd_interrupt(int irq, void *dev_id)
 	struct uart_port *uport = &sport->port;
 	irqreturn_t status = IRQ_NONE;
 	unsigned int intstat;
+	int tx_budget = 16;
 	int count;
 
 	for (count = 16; count; count--) {
@@ -454,12 +474,31 @@ static irqreturn_t sbd_interrupt(int irq, void *dev_id)
 
 		if (intstat & M_DUART_ISR_RX)
 			sbd_receive_chars(sport);
-		if (intstat & M_DUART_ISR_IN)
-			sbd_status_handle(sport);
-		if (intstat & M_DUART_ISR_TX)
-			sbd_transmit_chars(sport);
+		if (intstat & (M_DUART_ISR_IN | M_DUART_ISR_TX)) {
+			guard(uart_port_lock)(uport);
+
+			/* Shutdown can mask a sampled CTS edge before we get the lock. */
+			if ((intstat & M_DUART_ISR_IN) &&
+			    (read_sbdshr(sport, R_DUART_IMRREG(uport->line % 2)) & M_DUART_IMR_IN))
+				sbd_status_handle(sport);
+			/* TX may have stopped since we sampled the IRQ mask. */
+			if (intstat & M_DUART_ISR_TX) {
+				while (tx_budget && sport->tx_irq &&
+				       !sport->draining && !sport->console_tx &&
+				       sbd_transmit_ready(sport)) {
+					sbd_transmit_chars(sport);
+					tx_budget--;
+					/* RX and modem work take priority between bytes. */
+					if (read_sbdshr(sport, R_DUART_ISRREG(uport->line % 2)) &
+					    (M_DUART_ISR_RX | M_DUART_ISR_IN))
+						break;
+				}
+			}
+		}
 
 		status = IRQ_HANDLED;
+		if (!tx_budget && !(intstat & (M_DUART_ISR_RX | M_DUART_ISR_IN)))
+			break;
 	}
 
 	return status;
@@ -484,14 +523,17 @@ static int sbd_startup(struct uart_port *uport)
 	write_sbdchn(sport, R_DUART_CMD, V_DUART_MISC_CMD_RESET_BREAK_INT);
 	read_sbdshr(sport, R_DUART_INCHREG((uport->line) % 2));
 
+	guard(uart_port_lock_irqsave)(uport);
 	/* Set rx/tx interrupt to FIFO available.  */
 	mode1 = read_sbdchn(sport, R_DUART_MODE_REG_1);
 	mode1 &= ~(M_DUART_RX_IRQ_SEL_RXFULL | M_DUART_TX_IRQ_SEL_TXEMPT);
 	write_sbdchn(sport, R_DUART_MODE_REG_1, mode1);
 
 	/* Disable tx, enable rx.  */
-	write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_DIS | M_DUART_RX_EN);
+	write_sbdchn(sport, R_DUART_CMD, M_DUART_RX_EN |
+		     (sport->console_tx ? 0 : M_DUART_TX_DIS));
 	sport->tx_stopped = 1;
+	sport->tx_irq = false;
 
 	/* Enable interrupts.  */
 	write_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2),
@@ -504,8 +546,13 @@ static void sbd_shutdown(struct uart_port *uport)
 {
 	struct sbd_port *sport = to_sport(uport);
 
-	write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_DIS | M_DUART_RX_DIS);
-	sport->tx_stopped = 1;
+	scoped_guard(uart_port_lock_irqsave, uport) {
+		sbd_stop_rx(uport);
+		WRITE_ONCE(sport->pending_baud, 0);
+		write_sbdchn(sport, R_DUART_CMD, M_DUART_RX_DIS |
+			     (sport->console_tx ? 0 : M_DUART_TX_DIS));
+		sport->tx_stopped = 1;
+	}
 	free_irq(sport->port.irq, sport);
 }
 
@@ -531,14 +578,12 @@ static void sbd_init_port(struct sbd_port *sport)
 	sport->initialised = 1;
 }
 
-static void sbd_set_termios(struct uart_port *uport, struct ktermios *termios,
-			    const struct ktermios *old_termios)
+static void sbd_apply_line(struct sbd_port *sport, tcflag_t cflag, unsigned int baud)
 {
-	struct sbd_port *sport = to_sport(uport);
 	unsigned int mode1 = 0, mode2 = 0, aux = 0;
 	unsigned int mode1mask = 0, mode2mask = 0, auxmask = 0;
 	unsigned int oldmode1, oldmode2, oldaux;
-	unsigned int baud, brg;
+	unsigned int brg;
 	unsigned int command;
 
 	mode1mask |= ~(M_DUART_PARITY_MODE | M_DUART_PARITY_TYPE_ODD |
@@ -547,7 +592,7 @@ static void sbd_set_termios(struct uart_port *uport, struct ktermios *termios,
 	auxmask |= ~M_DUART_CTS_CHNG_ENA;
 
 	/* Byte size.  */
-	switch (termios->c_cflag & CSIZE) {
+	switch (cflag & CSIZE) {
 	case CS5:
 	case CS6:
 		/* Unsupported, leave unchanged.  */
@@ -563,56 +608,34 @@ static void sbd_set_termios(struct uart_port *uport, struct ktermios *termios,
 	}
 
 	/* Parity and stop bits.  */
-	if (termios->c_cflag & CSTOPB)
+	if (cflag & CSTOPB)
 		mode2 |= M_DUART_STOP_BIT_LEN_2;
 	else
 		mode2 |= M_DUART_STOP_BIT_LEN_1;
-	if (termios->c_cflag & PARENB)
+	if (cflag & PARENB)
 		mode1 |= V_DUART_PARITY_MODE_ADD;
 	else
 		mode1 |= V_DUART_PARITY_MODE_NONE;
-	if (termios->c_cflag & PARODD)
+	if (cflag & PARODD)
 		mode1 |= M_DUART_PARITY_TYPE_ODD;
 	else
 		mode1 |= M_DUART_PARITY_TYPE_EVEN;
 
-	baud = uart_get_baud_rate(uport, termios, old_termios, 1200, 5000000);
 	brg = V_DUART_BAUD_RATE(baud);
 	/* The actual lower bound is 1221bps, so compensate.  */
 	if (brg > M_DUART_CLK_COUNTER)
 		brg = M_DUART_CLK_COUNTER;
 
-	uart_update_timeout(uport, termios->c_cflag, baud);
-
-	uport->read_status_mask = M_DUART_OVRUN_ERR;
-	if (termios->c_iflag & INPCK)
-		uport->read_status_mask |= M_DUART_FRM_ERR |
-					   M_DUART_PARITY_ERR;
-	if (termios->c_iflag & (IGNBRK | BRKINT | PARMRK))
-		uport->read_status_mask |= M_DUART_RCVD_BRK;
-
-	uport->ignore_status_mask = 0;
-	if (termios->c_iflag & IGNPAR)
-		uport->ignore_status_mask |= M_DUART_FRM_ERR |
-					     M_DUART_PARITY_ERR;
-	if (termios->c_iflag & IGNBRK) {
-		uport->ignore_status_mask |= M_DUART_RCVD_BRK;
-		if (termios->c_iflag & IGNPAR)
-			uport->ignore_status_mask |= M_DUART_OVRUN_ERR;
-	}
-
-	if (termios->c_cflag & CREAD)
+	if (cflag & CREAD)
 		command = M_DUART_RX_EN;
 	else
 		command = M_DUART_RX_DIS;
 
-	if (termios->c_cflag & CRTSCTS)
+	if (cflag & CRTSCTS)
 		aux |= M_DUART_CTS_CHNG_ENA;
 	else
 		aux &= ~M_DUART_CTS_CHNG_ENA;
 
-	uart_port_lock(uport);
-
 	if (sport->tx_stopped)
 		command |= M_DUART_TX_DIS;
 	else
@@ -622,8 +645,6 @@ static void sbd_set_termios(struct uart_port *uport, struct ktermios *termios,
 	oldmode2 = read_sbdchn(sport, R_DUART_MODE_REG_2) & mode2mask;
 	oldaux = read_sbdchn(sport, R_DUART_AUXCTL_X) & auxmask;
 
-	if (!sport->tx_stopped)
-		sbd_line_drain(sport);
 	write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_DIS | M_DUART_RX_DIS);
 
 	write_sbdchn(sport, R_DUART_MODE_REG_1, mode1 | oldmode1);
@@ -632,8 +653,77 @@ static void sbd_set_termios(struct uart_port *uport, struct ktermios *termios,
 	write_sbdchn(sport, R_DUART_AUXCTL_X, aux | oldaux);
 
 	write_sbdchn(sport, R_DUART_CMD, command);
+	sport->active_cflag = cflag;
+	sport->active_baud = baud;
+}
+
+static void sbd_set_termios(struct uart_port *uport, struct ktermios *termios,
+			    const struct ktermios *old_termios)
+{
+	struct sbd_port *sport = to_sport(uport);
+	unsigned long flags;
+	unsigned int read_mask = M_DUART_OVRUN_ERR;
+	unsigned int ignore_mask = 0;
+	unsigned int baud;
+	bool wait_for_console = false;
+
+	baud = uart_get_baud_rate(uport, termios, old_termios, 1200, 5000000);
+
+	uart_port_lock_irqsave(uport, &flags);
+	if (!sport->console_tx && !sport->tx_stopped && !sbd_transmit_empty(sport)) {
+		sport->draining = true;
+		sbd_update_tx_irq(sport);
+		uart_port_unlock_irqrestore(uport, flags);
+		sbd_line_drain(sport);
+		uart_port_lock_irqsave(uport, &flags);
+		sport->draining = false;
+	}
+
+	if (termios->c_iflag & INPCK)
+		read_mask |= M_DUART_FRM_ERR | M_DUART_PARITY_ERR;
+	if (termios->c_iflag & (IGNBRK | BRKINT | PARMRK))
+		read_mask |= M_DUART_RCVD_BRK;
+
+	if (termios->c_iflag & IGNPAR)
+		ignore_mask |= M_DUART_FRM_ERR | M_DUART_PARITY_ERR;
+	if (termios->c_iflag & IGNBRK) {
+		ignore_mask |= M_DUART_RCVD_BRK;
+		if (termios->c_iflag & IGNPAR)
+			ignore_mask |= M_DUART_OVRUN_ERR;
+	}
+	if (!(termios->c_cflag & CREAD))
+		ignore_mask |= M_DUART_RX_RDY;
+	WRITE_ONCE(uport->read_status_mask, read_mask);
+	WRITE_ONCE(uport->ignore_status_mask, ignore_mask);
+	uart_update_timeout(uport, termios->c_cflag, baud);
 
-	uart_port_unlock(uport);
+	/* A console write can outlast the drain or start while we drain. */
+	if (sport->console_tx) {
+		tcflag_t changed = sport->active_cflag ^ termios->c_cflag;
+		bool same_line = baud == sport->active_baud &&
+				 !(changed & (CSIZE | CSTOPB | PARENB | PARODD));
+
+		/* Apply CREAD now, but don't decode input at the old rate. */
+		write_sbdchn(sport, R_DUART_CMD, same_line && (termios->c_cflag & CREAD) ?
+			     M_DUART_RX_EN : M_DUART_RX_DIS);
+		if (termios->c_cflag & CRTSCTS)
+			write_sbdchn(sport, R_DUART_AUXCTL_X,
+				      read_sbdchn(sport, R_DUART_AUXCTL_X) |
+				      M_DUART_CTS_CHNG_ENA);
+		sport->pending_cflag = termios->c_cflag;
+		WRITE_ONCE(sport->pending_baud, baud);
+		wait_for_console = true;
+	} else {
+		sbd_apply_line(sport, termios->c_cflag, baud);
+	}
+	sbd_update_tx_irq(sport);
+	uart_port_unlock_irqrestore(uport, flags);
+	/*
+	 * Wait for the receiver to be reconfigured. The console writer can
+	 * run with scheduler locks held, so it cannot wake a waiter directly.
+	 */
+	while (wait_for_console && smp_load_acquire(&sport->pending_baud))
+		usleep_range(100, 200);
 }
 
 
@@ -837,24 +927,28 @@ static void sbd_console_write(struct console *co, const char *s,
 	struct sbd_port *sport = &sbd_duarts[chip].sport[side];
 	struct uart_port *uport = &sport->port;
 	unsigned long flags;
-	unsigned int mask;
 
 	/* Disable transmit interrupts and enable the transmitter. */
 	uart_port_lock_irqsave(uport, &flags);
-	mask = read_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2));
-	write_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2),
-		     mask & ~M_DUART_IMR_TX);
+	sport->console_tx = true;
+	sbd_update_tx_irq(sport);
 	write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_EN);
 	uart_port_unlock_irqrestore(uport, flags);
 
 	uart_console_write(&sport->port, s, count, sbd_console_putchar);
+	sbd_line_drain(sport);
 
 	/* Restore transmit interrupts and the transmitter enable. */
 	uart_port_lock_irqsave(uport, &flags);
-	sbd_line_drain(sport);
-	if (sport->tx_stopped)
+	sport->console_tx = false;
+	if (sport->pending_baud) {
+		sbd_apply_line(sport, sport->pending_cflag, sport->pending_baud);
+		/* Publish the register updates to the waiting settings caller. */
+		smp_store_release(&sport->pending_baud, 0);
+	} else if (sport->tx_stopped) {
 		write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_DIS);
-	write_sbdshr(sport, R_DUART_IMRREG((uport->line) % 2), mask);
+	}
+	sbd_update_tx_irq(sport);
 	uart_port_unlock_irqrestore(uport, flags);
 }
 

-- 
2.53.0

