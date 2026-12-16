Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414300;
	b=zeNSr2fNrV5qEhr4GTsjTP1fwdquPSpbruGEyzMGG17m8mInRK82NZ7sA7WYre9qht9P
	 FTi6jLbv561ebdOMIOB1H0dIZ7Ze6bqGK18lbLLZlBDCu/N8dvuCkYyIwdRrtvYowK60p
	 XlkVbAHmN+u/j4fRNrbYjA5VV/08PUELfvsxn01WTp9QOhmSz2WAkj40fmUkDQr1hc6Js
	 30aveiV0t7WHuxxR/7OBhvCxU+p8CcB14YYm0yUBq1a4q5TRVflWJ7mTcLrx/JcJIM3bb
	 kstDG6dA4RLGqzi9Q/m4vdrmvzw9brGbxk1D/vDPy1ap8YZzxgLEosjUYx3VT+Wskrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lE7uu/eb6Tv7ZWETOlCq+AsrKy6DgWnj1BNDppmRCcc=;
	b=1WPZ1lVDQQcuBezeFfGMRQ9C2bl67jgrLeqgjdmAgHO4tAPodGMg+ZUssT0gPgLlhkHz
	 MBVlbv3i1JT1hA+TRj9z2gN9XNVtKWII9e0GHFZ/ddSnif6wNzJoRd7t6nBCMqXbuZGxQ
	 gSRIgTBfxjvjEtI5mQFWSB/8i3oiM4fypUp2g0EmhfWJFeyjG6bxJBxDVIbSCtFKyxd1A
	 Tq7ix4ZI6P2jU1ftLD5HPdv52qiTfV5h8llcrwPxLcFsHJK68Do5upRDcvCUNPS3+J3+u
	 h2gxqsj5v7siJ/M7fOh4PjzBYAh2aUNqA6DseNPw5f6jzJ7bbJEAMBL6TA9qrupNpeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOdlbU97;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71425606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71425606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOdlbU97
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b877050391so997846a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414299; x=1798019099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lE7uu/eb6Tv7ZWETOlCq+AsrKy6DgWnj1BNDppmRCcc=;
        b=UOdlbU97IuevcnWu0AD4p5zy0pJzmbdEUk+cI/waUyTDHe4JqRKcl0al03AXfAQJxh
         UNx70pCI2rt68DnWBFpMNXl8EGqn9VD1zker6huI1JOQBkkZ2VdS+ZbaG4EQr4YXlBL9
         qw60X8btcL/c6tTlSc5fmZG6KBha+hakXJ3kYvxHXpDmromxmrRX0HY7QuS4ysgwVhK7
         GUT6rZcsywoDfIQQZ/MNnYzN8f63KSqP4ixJF/TmKJN4goFTuvyKVazAtbJQjrNNK2Co
         6HelBjLsG6o3yd5Gh4VLrEYFgLodSJfuBC2d1CcrVRJ37W8wUcI2jV2Uj689b0mwt0zQ
         gx9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414299; x=1798019099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lE7uu/eb6Tv7ZWETOlCq+AsrKy6DgWnj1BNDppmRCcc=;
        b=0sctPgj4SZ7la3DyEu3/gFfkv7DE5A+JF1XNnjA/DCt0ELjX0OEYSFvT5d8u1+Yv7U
         okXksbrsn4otCpOqrfmb9yKLTduAnElV8Sa62dt11vIiT+/r83MH9PjiygTqEK9nVDQ6
         9XQ6axwkIh6rec3IOYwW9roPiBbYZBHD9TQZF1tdP0xq10RJJFxtLUMswHw3PXaRuIFK
         /6K86pe7gDcm0ywJxHg4r58NFrkzoQNEBYnb7JACIs9gRUIcsN4/TuR/PUi4PddR3OsV
         q+nkB4SWzsCiNhTBC0X38/0GC376mkQ+yO/642+f1Ib5444Khm9VrzswHSVgHcQsIX0G
         ME8g==
X-Forwarded-Encrypted: i=1; AL+hErE+0Dck/2yvxR0hTFw1KEkniQVgMbN3CKvktdg7eYuzBffphUkcq8j+hp7YLv0VoKdjXKaGQHQUxTwIXtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpyNH2PWGdSsXSqJvDwxlBoBDvn67slQY5pKl47Kq9aobHTRuz
	p/IEpl6P8xCSBrdBuU2oKOwaaPfd+Jad7q4v/ep8acSZsHVq07KbBFxv
X-Gm-Gg: AZFdTZfEbwYMdGeGDjaqp1auOfA8zAhfPanOrBxNRI8mcIg7PSPJMrs6jZA+N2N3Z4b
	MUQM3YfEez3RzJIA46V4OSQSTY9EzSNraS9jM3/az5p3oSq5VfX86m/11MJdEJnZNakVvOdTZwG
	/uQ6smfJiZ1OsBwOEWor5YQWsRs5nhVvPrAxoFarZC+LV6AcULnB5wX0vRzbJyJ12KXIwseYpRB
	Nl+fRifVzmcauVRWJ+Q1DdN6B63saLhBdiMlIeO470r6JO9o80xDj1CFVt2kVEKkPCUPitYTYn8
	ZGsyXxeMTJL9fAVxXGrOVv8wNFGgJiHV0ROmszvu6NnarF8BdaNukZW/MpII8qQ6GkzM/MYUhva
	UmeERicefELNs/tYx3Sw1nFnDhyiAesWabOeMLDV3Ht3YFusNQN8nQLpIuTVgTtUn5tITouWYCN
	JQRb3bEddpRDY3C0OUTP9gY3a30P9IinakkzSQy1DGqNEhmyUP2+8hfmffkJg9Xve0AgtfKQ35/
	EZLunxxyVpMmZ6lLx8cePZ3gWXasHGBtpbieOOI8c9mgqffoukhe8DwWJ5qAaov5ggJ7P4H95eR
	7TqASUrMnBF/x0Uk69FXrRAeT7bIhYMo+q/NX6jLBTkTPYZJBImg049PkMAFG0Q=
X-Received: by 2002:a17:90b:2245:b0:3b3:b636:5644 with SMTP id 98e67ed59e1d1-3b94c90c2b5mr1109176a91.12.1797414298666;
        Wed, 16 Dec 2026 01:44:58 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:58 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3 3/3] serial: pic32: Allow RX and TX IRQ handlers to be threaded
Date: Wed, 16 Dec 2026 17:43:52 +0800
Message-ID: <20261216094352.137749-4-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216094352.137749-1-shanshanzhang711@gmail.com>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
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

pic32_uart_rx_interrupt() and pic32_uart_tx_interrupt() are registered
with IRQF_NO_THREAD, so they remain in hardirq context even on
PREEMPT_RT.  The RX handler calls uart_port_lock(), and the TX handler
calls uart_port_lock_irqsave().  Both wrappers use struct uart_port's
spinlock_t, which is a sleeping lock on PREEMPT_RT.  Keeping these
handlers in hardirq therefore makes sleeping-while-atomic unavoidable.

Drop IRQF_NO_THREAD from the RX and TX interrupts so PREEMPT_RT can
force-thread them, and so the handlers can also be threaded when
threadirqs is requested.  The fault interrupt is a no-op, so leave it in
hardirq context.

PIC32 UART interrupts are persistent level interrupts.  The EVIC level
chip must defer EOI until after a threaded handler has cleared the
peripheral condition; otherwise unmasking can retrigger the interrupt.
The preceding IRQCHIP_EOI_THREADED patch provides that behavior.

pic32_uart_stop_rx() can be called by the serial core with the port lock
held.  Once the RX handler can be threaded, disable_irq() there would
wait for the RX thread while the thread may be waiting for the same port
lock.  Use disable_irq_nosync() instead; later free_irq() in
pic32_uart_shutdown() still synchronizes the handler.

pic32_uart_shutdown() now frees all IRQs before disabling the peripheral
clock, so no outstanding RX/TX thread can access UART registers after
the clock has been turned off.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Link: https://lore.kernel.org/all/20261213070643.144455-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Remove IRQF_NO_THREAD from the RX and TX handlers so PREEMPT_RT can
  force-thread them.
- Use disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting
  for the RX thread while the port lock is held (Sashiko).

Changes in v2:
- Add the EVIC IRQCHIP_EOI_THREADED prerequisite to the series.
- Add the shutdown clock-ordering fix to the series.
- Use disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting for
  a threaded RX handler while the port lock is held (Sashiko).
- Explain the RX/TX locking, EVIC level-IRQ, and shutdown-ordering
  constraints.
---
 drivers/tty/serial/pic32_uart.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index b210224e1c14..b08b789d5208 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -228,8 +228,12 @@ static void pic32_uart_stop_rx(struct uart_port *port)
 {
 	struct pic32_sport *sport = to_pic32_sport(port);
 
-	/* disable rx interrupts */
-	disable_irq(sport->irq_rx);
+	/*
+	 * The serial core may call this callback with the port lock held.
+	 * Use disable_irq_nosync() because disable_irq() would wait for a
+	 * threaded RX handler that may be waiting for the same port lock.
+	 */
+	disable_irq_nosync(sport->irq_rx);
 
 	/* receiver Enable bit OFF */
 	pic32_uart_writel(sport, PIC32_CLR(PIC32_UART_STA),
@@ -511,7 +515,7 @@ static int pic32_uart_startup(struct uart_port *port)
 	}
 	irq_set_status_flags(sport->irq_rx, IRQ_NOAUTOEN);
 	ret = request_irq(sport->irq_rx, pic32_uart_rx_interrupt,
-			  IRQF_NO_THREAD, sport->irq_rx_name, port);
+			  0, sport->irq_rx_name, port);
 	if (ret) {
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_rx, ret,
@@ -529,7 +533,7 @@ static int pic32_uart_startup(struct uart_port *port)
 	}
 	irq_set_status_flags(sport->irq_tx, IRQ_NOAUTOEN);
 	ret = request_irq(sport->irq_tx, pic32_uart_tx_interrupt,
-			  IRQF_NO_THREAD, sport->irq_tx_name, port);
+			  0, sport->irq_tx_name, port);
 	if (ret) {
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_tx, ret,
-- 
2.43.0

