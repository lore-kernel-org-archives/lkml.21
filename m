Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414288;
	b=nR0Mxc8TWnvlF6GJwLMD87Jv+3NBj+gaPfEUTCwqFhtT9q03TcSC1nNnDwOu/Rec9e3K
	 rDQyV71tQB8pL9X+4tYn3Hl+8/0BWW0n8hX6qQZHrFFt4GqoWZwgnn1YRB46osgxerbOF
	 11a7T1lE5CHoM3LxI2s4eEGqcsQm3Oo7D+dPLBqpUKUze+XH82o9PSftutuLED2nKzv66
	 TNXakZ6tqxK9BEPGjZFXXEsMkJaVESkLBKUAsRS//e7TahZO5s9U5x7G6mJeLdoKSgyGf
	 yWE2gOsoPiycIvx9XrrK9xn0Po10llsKnPcn37sFwB/i5lNf+8fTIwmzqunSwjUfiYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=640m0/bU5vhZOfSxsX9GErG5ZUenaEu4Vd7i96q3IYM=;
	b=Ye60Wm40cV2VJ1tjgkCDdUDOu/CPhujxjhDclPhJnKSbSqlzWYH8GTbPI22FNUfUfj56
	 tCbl5SH7FiSzXMa3eHe2GYMjxn13ZRgBpHF53mAOCPCVn0VsMLo9VHySnx1P4DZlmtQ5B
	 2zPZ/hAD3lbbY36iYkeP6Sx1FjAmwK7A88VF0NVW+yGLeOoTH82b+PP4xROYXhTxiSEu/
	 Ti9XjKZgvPPPxZ5KkaJNcPMVEp3p5rXuRODjAaUlZL56SqfDms0mlUyzi3fpw8hLHa3hX
	 svvHZ4Wc/8hg7CBuPiz80q/4BGJyD/yB766hyuaTogxLPRLCBNC+nLtJcvYbodWYXnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJy8o3ay;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC512606A68F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC512606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJy8o3ay
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f4f5bf835dso13097065ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414287; x=1798019087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=640m0/bU5vhZOfSxsX9GErG5ZUenaEu4Vd7i96q3IYM=;
        b=xJy8o3aybOOWiO5ZmTVv6pz+XcNRuHhYFOCeT9JZ7eotTTVXilgh8/7LyuSKZgZ+IJ
         oEHerv7+VqsGAeTQTMQ8DY6WekhZzbnT+Ary9jz7K8L7/qHVYM4C2snWjgrkRcVqifVg
         153xurZkGijKZojHgggMQpspM7K9XOjfG/AO9KMsrWCQSE2D/AEdXuk4SMhQ1aqH8kst
         9h5QJLEiJkRQGf5F4FCrkktxW/7EJLPzV710G5FejOnEfYzWLF5PcUVhXD0ZpnyTXnny
         PfEs7pEhXjUMkdSEbmt1GCQ9RMIKxHxC7ZrInDtOu53APugoYXIaWbUcCNEX4yfvyf24
         6Fyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414287; x=1798019087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=640m0/bU5vhZOfSxsX9GErG5ZUenaEu4Vd7i96q3IYM=;
        b=238dVbDTGgZAs5TGAlFr9xSbWw7gojglwzI74kKkx1hvt7hyb4+fb4WrWB/qHfUTLU
         /kU1OM5Z9giAIzVG1k485dm7xStu9OTLqWudnW+K2nGzfh1bKWmnYim7lLYiPeDKYVcJ
         ZpBm4sFEUWsDbPxrArq5jeRouC9qfsb1fu1u6cNDCV/D4R0Uhq9ctwnid2RhQZV5JB1h
         q2qkq2i7XW/nDe52Qdi2AKb8zAPZl2N7asggEOfYxIrfAeFPuba75g/c+KfQ6mbsw53k
         mLcR3agK5472rM+7iKBQqp0cqBMFNxIff2pJc9Bbk5O7dDrn82Nnju7Q2fV8t8WhdnSv
         qePw==
X-Forwarded-Encrypted: i=1; AL+hErFn9IRrx+Gdn3ritXUOiSEgoyuqCAAK7qSwFBc8WiUsCC5aU3AzjYnI2vCgY8/M51HowK++tThdzGV5un4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDi2E2weoCQTfGm5ZPBBdWCL8OzgkLywQmafNnUjWf8m84AUZg
	AD4Tzj5gEP+odqP+83M3d5q7tjF0jLtd6eXC30Ww740IZw9JoOq/d8Vq
X-Gm-Gg: AZFdTZdsNXlDaE6GFKbemfI6VtbsSRBb97bpsrzds32k7zEMqiWHxD3gschEbqbripB
	kaEHAMwHYMBdjtZaSM1oDAqb5n2l1aZ251BLZGsBcZN0q5/Ny8jJL9gzz6X8k/pyYTFXE+B6ys2
	ZmTxW/OiYHKVmpE0RUOoUWNZNIlYnrE4Qh/pfDwQfYK+V/e2rFfqVHjkd7NH3jXFK/Z+eLC0fBs
	maZZppiOl6JV+FdOXKHVZjIGgZUN4rKBNwwrCz8dlMIzti0lnksYpQN6GJ3PMmNDnTfojsPtNkc
	lMjyju92AixUxNmWRbFjztgrW4y+GOBlopGiXfrtXYO4A91PYyNb2MXv7wJjQcaI8LcxansB7jK
	P1x5j6siqEIuwOqbFMMg3cbA+IWAKzSqtENAKAoCGdt4AvuRuQ6/YnuI65z8B0k4JEcCWi/0bXY
	tjcKWnhhqNPhInJwLI8dE87dNr5KzR4HdUDEjAUnNkwigxfBW0kWkQLTHTILCRS5+l1w7KVP+ME
	A4eduVrfJZKIX83EKHplj3iFGoIZwndrKtcmcx81Pem6OGF3iIsunGPCVHo2UFHmOPABGGXlW9L
	jwnvAppEOE2QrwcmLsmRzoo052T41ny/YZk+kOf2qeI0coaj9Q13aZIMJIbI2A==
X-Received: by 2002:a17:902:ecc4:b0:2e9:5c55:c472 with SMTP id d9443c01a7336-2f51f2bf557mr18055405ad.42.1797414287006;
        Wed, 16 Dec 2026 01:44:47 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:46 -0800 (PST)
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
Subject: [PATCH v3 2/3] serial: pic32: Free IRQs before disabling clock
Date: Wed, 16 Dec 2026 17:43:51 +0800
Message-ID: <20261216094352.137749-3-shanshanzhang711@gmail.com>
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

pic32_uart_shutdown() masks and disables the UART, then disables the
peripheral clock, and only afterwards calls free_irq().  free_irq()
synchronizes outstanding IRQ handlers, but by that time the port clock is
already disabled.  An already-running or newly queued RX/TX handler can
therefore access PIC32_UART_STA or PIC32_UART_TX without an enabled
peripheral clock.

Move all free_irq() calls before clk_disable_unprepare().  This ensures
that any outstanding handler has completed before the clock is turned
off.  Keep the existing fault/TX/RX freeing order.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Free the UART IRQs before clk_disable_unprepare() so free_irq()
  synchronizes outstanding handlers while the peripheral clock is
  still enabled (Sashiko).

 drivers/tty/serial/pic32_uart.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646bf8d..b210224e1c14 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -581,7 +581,6 @@ static void pic32_uart_shutdown(struct uart_port *port)
 	uart_port_lock_irqsave(port, &flags);
 	pic32_uart_dsbl_and_mask(port);
 	uart_port_unlock_irqrestore(port, flags);
-	clk_disable_unprepare(sport->clk);
 
 	/* free all 3 interrupts for this UART */
 	free_irq(sport->irq_fault, port);
@@ -590,6 +589,8 @@ static void pic32_uart_shutdown(struct uart_port *port)
 	kfree(sport->irq_tx_name);
 	free_irq(sport->irq_rx, port);
 	kfree(sport->irq_rx_name);
+
+	clk_disable_unprepare(sport->clk);
 }
 
 /* serial core request to change current uart setting */
-- 
2.43.0

