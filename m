Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036717;
	b=mxMuogIld8w/+NQRm9MbBtuRZ7qL6khcIGZWUAE1QOkjoipqm7VH9oIBf/XIlsnL7NPQ
	 XSY18d6dw3aT+SbiqzLmjlggDGkU/jvpcqhRFhTQoCyfrX/3kTRkIu5MdVMgvFr6TdZC2
	 1ccdXkECmraTgLtVqxz//uA0u4eVjpB/6qT2qKvg1Nmgd/KgMv24go9wpnF4nRr7ChelY
	 DoyGkK+XD3rU+owjkmU6I1BwdLiCW1jC0OuCdaU86aL46hOjhAdBqN+S98pfgP/GQWVIp
	 6RJ8Qnf2QHguu3Wo28EjJtyIyiz+pGAHV2AVjo2ZSZZdMfkCgjXbsU+xyNxyfU1wINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036717;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=tDLiKgo0i5WchE1UwUUN1+Bu2NXppPHAV9jClsLhY70=;
	b=sJrMZql3QkENffkmLdKHg+GKQO26ZJvYWsh67AFVrTpyX5JYoYuct96JLY2NMFXyv0fP
	 gda6WCxNd1lDthcIIIVyIKyh0w1JWX4j2sVaBHka0TbxpIBrAUXa8RuwtAPRLDSCYtCpQ
	 +nUjOPOcldOMo3n50Aw1/BqC26rewenLWhjC0vUDCCTLrGuF96/qA1333D7KnUWwVpxVL
	 bTK1M5m7IsAkaeUHbmgbmFvV5ysMRkhJfA5UgPp+Pa6aKSsR/cuotwYQnNIdu59w9WTUQ
	 2t6JdtsHGRh9VswMwdEbsoRmQb2cxmwivhyYAOi3MNcAU3Ay/Y8KgWOjfeeqkJB4sHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A43606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b32daac9d7so9447667b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:51:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036715; x=1797641515;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tDLiKgo0i5WchE1UwUUN1+Bu2NXppPHAV9jClsLhY70=;
        b=cfS0ITObdQsFvk63DlhouJEvfw93Yu1J51x0Pu0wZJzOaLWq+BJiI3BZ5Z3z/V3xJK
         nEP7WRan0k0GWK/IFk0crK6WMYKvI0xjazXWoLFwfQzw78o062vYdf28WHUt9Hq4pqaY
         TT1hpbsg8WVfOO63Z5C17X6+cnCGIoqQSFZsMxh2fvYp4etOeNnIkiZxfX0SdoMO3HBy
         v8fwFomsY84IMiA1c8ePdcE8Qy+Ff0HqT5pQqX6CyX8QRx5H/YUBMj3Z6MsY7PKM5emC
         lK6sciIEFrklhiy8uaA3Cz14Ru+X1m9tSVVA7NFBcct8ZHb7yMEEydKjLwgOiczjKhuy
         hh7g==
X-Gm-Message-State: AB4q+uGDrQaM8AiaxXcNGg4urdHso1NdlK/rL+qv0iMAuU66rst4YG0y
	r+utfH1r6ZfCyaiEpO/h2DW+LjDOKRuSpmFZq/QDH2Wg0TxnVe3PkzDP84+M+58b
X-Gm-Gg: AZFdTZenDhlM/CLpV2hOjEUFX3J0bDa8LoiO6DcwD3RakQnb6qw3jb2YvooNbfnfGxk
	OHXm6eTeFsWh2pUNEP1Escgdcss2JM83e7HUxLlgmQxPxwuYyttQ9rOVbhsy7MBIIzoxWf/soQm
	BQPksxfUwyZR+GidOOKd3p6T+uTnmm6QTEcRZLfPTbuadMZJFaMS5m7mAVWjxZ2FR2clmw43JXJ
	1YQH8HAKkMeWrVqx1ztnM5FDmFuTX8jXTBE+mhmNZ38EXUJCxCbJiKN/xpg6/DkCtHoN01UVpgv
	1yZKmUJpBc18pqUVAUxLgwsO4yzvoNbxdUtf+2cblLZ7Kt/0EN94Mc5vn4lKXa9a4q0cOMOe8sx
	vmEzNyX1lcTGkwF5vj5AVh7+aI+3pMM/MGeYPVNgQ263QnZVy6/g1D1fL0DLjcaKXDp0pPYXA2/
	7vwNPseiSRZPYMTUe63iLLC26GZgq8YigrqmkUvkq20xOUXeuTuFtSKb+erQ/MmNWj8wTHGKTzZ
	aDzQk0y+LMdLnQ1I+48iEz8pCqkOv+abYbhVNYISTDzq86nHSILfYVBwrtEvPn+SJeRu7rBXd+p
	T5f7tpTjc3kfvRRYwhGrOTqFli7puwr6iUbD3d7T+zuO3RVbW07acvdJg3ec74Wpydjwor+8nSq
	0e6s+OtSJdAMYWX5bkGZ5WBBVR34MprwcBbWgEFRG/xXr7QZrvbNT6iXv2jVPxYdn60v+daK5gQ
	3PkSy3j0mkHq+BFlQ9rAqsdxfsQ1oa0zdDfnamH++PKZParf7b4A46O2xgMCv4UxhfSQ==
X-Received: by 2002:a05:690c:e1f:b0:8b7:20d8:986b with SMTP id 00721157ae682-8b76f3db02dmr3484007b3.37.1797036715456;
        Fri, 11 Dec 2026 16:51:55 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb82eb7sm17849727b3.17.2026.12.11.16.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:51:54 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Fri, 11 Dec 2026 19:51:52 -0500
Subject: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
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
Message-Id: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBCF4avIrB0wYxTtVcSFTUadElQSlYJ49
 yZ1+cF7/wWBvXCAV3aB51OCrEuEyjMw87BMjGKjgQqqFSmFaT84bKgqcFudY4v77Blb0mOpa9s
 aU0J8b55H+f7LXf84HO8Pmz3l4L5/9XyNg3sAAAA=
X-Change-ID: 20261211-serial-8250-polled-thre-924f346d9cc3
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

serial8250_THRE_test() returns early for a port without an interrupt,
before it even looks at UPF_BUG_THRE, so a polled port whose UART does
not report THRE in the IIR never gets UART_BUG_THRE. serial8250_timeout()
then services it through the IIR alone: serial8250_handle_irq() sees no
interrupt pending and returns, and the transmitter is refilled only when
a receive or modem status interrupt happens to be pending.

The XScale UARTs of the Intel CE5300 behave this way. The CE4100 has the
same erratum and works around it with its own serial_in in
8250_ce4100.c, which is installed only for the ports that platform code
sets up.

Move the transmit step of serial8250_handle_irq_locked() into
serial8250_handle_thre(), and call it from serial8250_timeout() with the
LSR while THRI is enabled. A UART that reports THRE in the IIR has been
serviced by then, so this adds an LSR read per poll while transmitting.
The backup timer is no substitute: it would replace serial8250_timeout()
and so stop receive and modem status handling, and its check for queued
data would leave THRI set after the last character instead of stopping
the transmitter.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
Tested on a CE5300 whose XScale UARTs are polled (irq 0): a
microcontroller on one of them answers its commands at 460800 baud,
and without this change it receives nothing. Built with W=1.
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_core.c | 12 ++++++++++--
 drivers/tty/serial/8250/8250_port.c | 20 ++++++++++++++------
 3 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..8ea829d7d270 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -185,6 +185,7 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 				       unsigned int count);
 void serial8250_wait_for_xmitr(struct uart_8250_port *up, int bits);
 
+void serial8250_handle_thre(struct uart_8250_port *up, u16 lsr);
 void serial8250_rpm_get(struct uart_8250_port *p);
 void serial8250_rpm_put(struct uart_8250_port *p);
 DEFINE_GUARD(serial8250_rpm, struct uart_8250_port *,
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f79306d2f558..3bae3cce55f7 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -210,9 +210,17 @@ static void serial_unlink_irq_chain(struct uart_8250_port *up)
 static void serial8250_timeout(struct timer_list *t)
 {
 	struct uart_8250_port *up = timer_container_of(up, t, timer);
+	struct uart_port *port = &up->port;
+
+	port->handle_irq(port);
+
+	/* Polled ports skip serial8250_THRE_test(): check THRE in the LSR */
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->ier & UART_IER_THRI)
+			serial8250_handle_thre(up, serial_lsr_in(up));
+	}
 
-	up->port.handle_irq(&up->port);
-	mod_timer(&up->timer, jiffies + uart_poll_timeout(&up->port));
+	mod_timer(&up->timer, jiffies + uart_poll_timeout(port));
 }
 
 static void serial8250_backup_timeout(struct timer_list *t)
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..1bd7ecf6aa4e 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1743,6 +1743,19 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_GPL(serial8250_tx_chars);
 
+/* Refill the transmitter if @lsr has THRE and THRI is enabled; port locked */
+void serial8250_handle_thre(struct uart_8250_port *up, u16 lsr)
+{
+	if (!(lsr & UART_LSR_THRE) || !(up->ier & UART_IER_THRI))
+		return;
+
+	if (!up->dma || up->dma->tx_err)
+		serial8250_tx_chars(up);
+	else if (!up->dma->tx_running)
+		__stop_tx(up);
+}
+EXPORT_SYMBOL_GPL(serial8250_handle_thre);
+
 /* Caller holds uart port lock */
 unsigned int serial8250_modem_status(struct uart_8250_port *up)
 {
@@ -1842,12 +1855,7 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 			status = serial8250_rx_chars(up, status);
 	}
 	serial8250_modem_status(up);
-	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
-		if (!up->dma || up->dma->tx_err)
-			serial8250_tx_chars(up);
-		else if (!up->dma->tx_running)
-			__stop_tx(up);
-	}
+	serial8250_handle_thre(up, status);
 }
 EXPORT_SYMBOL_NS_GPL(serial8250_handle_irq_locked, "SERIAL_8250");
 

---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
change-id: 20261211-serial-8250-polled-thre-924f346d9cc3

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

