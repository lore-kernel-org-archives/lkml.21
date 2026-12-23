Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996748;
	b=bdzCwAwjN/aC2/51yMDzQ6QpAUsEPu++GPIbu1jr0ZFu3tNlhqJaxvA+m6DKVfzMO9TL
	 YvVKMr5fvexg3Rto8/Dh+BS4l+maEqGHHuOmkGVLlLKuDbrQtiZ379GiGt+mPPshZlHy9
	 qGivvn7YYUAl1kMb0JbC4/4FkOFyoCdd8hwLz8uVgey9rC2FFO3W9uaP+e/70E42ir6zr
	 zykvrmOM/6eJCZF3Ham+3KhWPNuK3z10D19bBb0ffF7VQOHf7QNJgTVeCtEMYrhE5k8OG
	 RzhbB1lhxHMPHtiJY+1UTs/E6VaXpFHQ9I8rg3Qd6iUhFngN+2VHOElry18bdgui1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2Mt3oh/t4O0iqM3r4RcmfJGKamn1BNc3QUyHP6jwqzE=;
	b=bxoiWU96UcQt6DpnTIvkPUYz6Zih2mMd9i0acuuwkJGfmx7Q37uME7DcM6ltKnnwq7rQ
	 8IkIijF/0RiPQNa9aYEApwWCqYAyBReveN4jI6t1SeEFjSvAxhtfQilMXe1VAbp4FFb8w
	 d/t9DMTfkSd4PVhzIwsa+vj4N461SnJWt9uIQZupwmuvnsnsDV12U2Rl92gvXxvjwSV/G
	 oYvhdl5etNvUzW5H6iuDxKSEixzK2B25lnAN93zAKFcRRTM2WF9AhAuonQfx77GPZHVx+
	 vR+r95iMimwTPHBRyNQz4JNWcXwoqoQsOC+J0IzrhoGRV6iUDpefDdu3fXNKaHGiyrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFphSfOb;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904D1606DF35
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904D1606DF35
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFphSfOb
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-722d0f567c5so862685eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996747; x=1798601547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Mt3oh/t4O0iqM3r4RcmfJGKamn1BNc3QUyHP6jwqzE=;
        b=sFphSfObPjAiQeql+Tuwo7cFwxRoQnRrJlxvtfvNc04EnjmgY49BR+y2BZY7eHGb97
         /ikM3Y7bdvmL9d0Oax4rW6nEk6psweAjmcC60cg6b0B4V4csw/LnayzFL3xVdPg5PVpl
         FN+4FjPyvirTixmzJ7n8y9GT8tp2pAnL2hyW26ljxETqBnd+JRTNEHkBpT59qbtnGxto
         HvKSB7d4ttyC/fsk3LaZxUlwd+YQikvODxPtORyVwdK1kd4MYzNSZJnr7VD7kqi2paNe
         E0aGchgx3B0qGNE3lr4AZOwrdBErkzNFprwLdHHLYrj3LOeJiSL+8O75WeCCvQsoabuc
         /eIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996747; x=1798601547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Mt3oh/t4O0iqM3r4RcmfJGKamn1BNc3QUyHP6jwqzE=;
        b=D5A/aLBs1iPTnsBVtAYt2buSYNEK70q3icyKvwbAOLYSrvlO3LI/qATiPU6U/rt2I/
         uFdWntEIITZTaVoJWg1jIBSh1fcw18roWVaJemG5kgfKEw0+ajlf/gXvUzVdIYnCSsb/
         iILZZ2+gKJDc/wH/JkwHN5oxo7x2oScck9UWzNwxaT3eOyH4QElPmG+H9qcxt6tjbHwp
         PcJDB4An1klGtTkXafixcZKzeKGoQ6Al8y8igyrYGpGPTsAg9/5PxB/El6fNMI3345mr
         0f+TnfkuxrgFIoww/r9B4FczO/rFSqK6Sy2WrEcsR2xLho0RhyZWSd1ZlOVp1NPlMU/L
         /hvw==
X-Forwarded-Encrypted: i=1; AL+hErEmtquSGTGh88JWsqd0XCiWG19YRxp9nA12eO5dLw/SkdrrphIP0TG7vIKLpFjN/Q06zRVV/XyOmg0lRgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrckicdnW3FeSUzZyE3qkjKsmYh9/QPokqRtGDRO9HwC5yPQZT
	K3YAH6c5Im5MeeRh56VxL0hP09tmRi0gmN9eFTJtT1Dx8DG1+lzyc4bL
X-Gm-Gg: AZFdTZfkiiqVpCyzFsnjBhfkVFTONlMvHmvVi7z5lDn4/tC1ROpMerLgx5pg6v4PbDi
	4tGWkqzfxBGUJrSsXQhR1S5m/4+8uELx9MST5dQkpimh60z844kHGu/omL1sFN52J/V9yMkQjOx
	KP/73PqlQo+RQ0TgYotI0ILJZou8yovUSIs+UN/fJ2cARJtzx4dMEGQnc9N328Sd+b4sOiYz5Hh
	SBnUNsz0O/uaUyimLUpkLc5cTHMHBXrn/yaOctFttqzoXGb8lDPaT17OWhGGFICMs/im6y1joex
	v2NGabKkf8geqowBqlwkwR+sXTMWwgUv+DSVHqceM/WVBhYz2JaUdSIyR/EM89DKZXMwMBqh6Qu
	3bBlW+fJv5VHI6CdN5Nw5FlfMnxqpgVv90BrlVOI7zeb1fQLbX0+nGIgZIzEYOkw5nLjY78f7UB
	unke/IUOZ4t9itAebg0F3s4PhAIdpUaK7hXWVqZnmWWX+/KommuBoYcWY9wkgKO9P7m3EY8XOpm
	d03kP8pD/KjB1cR4G4EXcjsO0S1cZ+oy4dEfQT//h6Z6vF9wpH0h4yavWAbviZ99MXzT4NCg67G
	p4iqcNOoOe8jLEhk7yaf3GtXvun6S3/gMkUUtHU/WRPmX7bS7W/PJosRbFC42sF/CC8wDB1wmti
	4T+/Xz/P+jR7/Sb/9s8Unjsc+8QHQTuRBrN58V56kGtxZi+gM3bFjQNOEn99zJnabQ8TlE9VPOT
	Q43Chk0562N+Sx1ojz+2FdbzAAHDxF4O6yHLHflZdKEdcuQjqfFozc+HpvXwnIyCcZgtbX6C0KJ
	eC5
X-Received: by 2002:a05:6820:88b:b0:71b:7bb4:bb70 with SMTP id 006d021491bc7-73ac6f273a5mr3416986eaf.68.1797996747544;
        Tue, 22 Dec 2026 19:32:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:59 -0700
Subject: [PATCH v19 17/26] serial: core: support retrying a line change
 after TX stops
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-17-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A driver that cannot access the divisor while TX is active can defer a
clock or custom divisor change. Replaying a saved termios snapshot
could overwrite a newer request, and replaying only the driver
callback can leave software CTS or modem control stale.

Add uart_try_reapply_termios() to retry the current settings under
trylocked termios and port locks so shutdown cannot deadlock while
draining the worker. Apply B0 transitions after baud validation on
replay and custom divisor changes.

Mark the window from driver entry until port.lock publishes updated
software CTS state so a DMA completion cannot restart TX with the old
CTS decision.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/serial_core.c | 89 ++++++++++++++++++++++++++++++++--------
 include/linux/serial_core.h      |  4 ++
 2 files changed, 77 insertions(+), 16 deletions(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 324e1148d64b..863968f07093 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -313,6 +313,8 @@ static bool uart_change_line_settings(struct tty_struct *tty, struct uart_state
 		}
 		return false;
 	}
+	/* A driver can hand off a deferred TX restart from ->set_termios(). */
+	WRITE_ONCE(state->changing_termios, true);
 	uport->ops->set_termios(uport, termios, old_termios);
 
 	/*
@@ -333,15 +335,80 @@ static bool uart_change_line_settings(struct tty_struct *tty, struct uart_state
 	old_hw_stopped = uport->hw_stopped;
 	uport->hw_stopped = uart_softcts_mode(uport) &&
 			    !(uport->ops->get_mctrl(uport) & TIOCM_CTS);
+	WRITE_ONCE(state->changing_termios, false);
 	if (uport->hw_stopped != old_hw_stopped) {
-		if (!old_hw_stopped)
+		if (!old_hw_stopped) {
 			uport->ops->stop_tx(uport);
-		else
+			if (state->restart_after_termios && uport->x_char)
+				uart_restart_tx(state, false);
+		} else {
 			uart_restart_tx(state, true);
+		}
+	} else if (state->restart_after_termios &&
+		   (!uport->hw_stopped || uport->x_char)) {
+		/* Resume DMA paused by ->set_termios() after publishing CTS state. */
+		uart_restart_tx(state, false);
 	}
+	state->restart_after_termios = false;
 	return true;
 }
 
+static void uart_update_b0(struct tty_struct *tty, struct uart_port *uport,
+			   unsigned int old_cflag)
+{
+	unsigned int cflag = tty->termios.c_cflag;
+
+	if ((old_cflag & CBAUD) != B0 && (cflag & CBAUD) == B0) {
+		uart_clear_mctrl(uport, TIOCM_RTS | TIOCM_DTR);
+	} else if ((old_cflag & CBAUD) == B0 && (cflag & CBAUD) != B0) {
+		unsigned int mask = TIOCM_DTR;
+
+		if (!(cflag & CRTSCTS) || !tty_throttled(tty))
+			mask |= TIOCM_RTS;
+		uart_set_mctrl(uport, mask);
+	}
+}
+
+/**
+ * uart_try_reapply_termios - retry programming after asynchronous TX stop
+ * @port: live UART whose shutdown drains the caller
+ *
+ * Use the latest settings, including any custom divisor, and recalculate
+ * CTS after the driver programs flow control. Shutdown may already hold
+ * the port mutex while waiting for this worker, so never wait for it here.
+ *
+ * Return: false if the caller should retry later.
+ */
+bool uart_try_reapply_termios(struct uart_port *port)
+{
+	struct uart_state *state = port->state;
+	struct tty_port *tport = &state->port;
+
+	scoped_guard(tty_port_tty, tport) {
+		struct tty_struct *tty = scoped_tty();
+		unsigned int cflag;
+
+		ACQUIRE(rwsem_write_try, settings)(&tty->termios_rwsem);
+		if (ACQUIRE_ERR(rwsem_write_try, &settings))
+			return false;
+
+		ACQUIRE(mutex_try, lock)(&tport->mutex);
+		if (ACQUIRE_ERR(mutex_try, &lock))
+			return false;
+
+		if (!tty_port_initialized(tport) || (port->flags & UPF_DEAD))
+			return true;
+
+		cflag = tty->termios.c_cflag;
+		if (!uart_change_line_settings(tty, state, NULL))
+			return false;
+		/* Baud validation can restore B0. */
+		uart_update_b0(tty, port, cflag);
+	}
+	return true;
+}
+EXPORT_SYMBOL_GPL(uart_try_reapply_termios);
+
 static int uart_alloc_xmit_buf(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
@@ -1231,6 +1298,8 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 	if (tty_port_initialized(port)) {
 		if (((old_flags ^ uport->flags) & UPF_SPD_MASK) ||
 		    old_custom_divisor != uport->custom_divisor) {
+			unsigned int cflag = tty->termios.c_cflag;
+
 			/*
 			 * If they're setting up a custom divisor or speed,
 			 * instead of clearing it, then bitch about it.
@@ -1250,6 +1319,7 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 				port->closing_wait = old_closing_wait;
 				return -EIO;
 			}
+			uart_update_b0(tty, uport, cflag);
 		}
 
 		return 0;
@@ -1966,20 +2036,7 @@ static void uart_set_termios(struct tty_struct *tty,
 		return;
 
 	uart_change_line_settings(tty, state, old_termios);
-	/* reload cflag from termios; port driver may have overridden flags */
-	cflag = tty->termios.c_cflag;
-
-	/* Handle transition to B0 status */
-	if (((old_termios->c_cflag & CBAUD) != B0) && ((cflag & CBAUD) == B0))
-		uart_clear_mctrl(uport, TIOCM_RTS | TIOCM_DTR);
-	/* Handle transition away from B0 status */
-	else if (((old_termios->c_cflag & CBAUD) == B0) && ((cflag & CBAUD) != B0)) {
-		unsigned int mask = TIOCM_DTR;
-
-		if (!(cflag & CRTSCTS) || !tty_throttled(tty))
-			mask |= TIOCM_RTS;
-		uart_set_mctrl(uport, mask);
-	}
+	uart_update_b0(tty, uport, old_termios->c_cflag);
 }
 
 /*
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index a4b6d66ca581..05088d1f4a4e 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -856,6 +856,9 @@ struct uart_state {
 	bool			xmit_starting;
 	bool			xmit_ready;
 	bool			xmit_draining;
+	bool			restart_after_termios;
+	/* Published before ->set_termios(); lockless readers use READ_ONCE(). */
+	bool			changing_termios;
 
 	enum uart_pm_state	pm_state;
 
@@ -1074,6 +1077,7 @@ enum UART_TX_FLAGS {
 /*
  * Baud rate helpers.
  */
+bool uart_try_reapply_termios(struct uart_port *port);
 void uart_update_timeout(struct uart_port *port, unsigned int cflag,
 			 unsigned int baud);
 unsigned int uart_get_baud_rate(struct uart_port *port, struct ktermios *termios,

-- 
2.53.0

