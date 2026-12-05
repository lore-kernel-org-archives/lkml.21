Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452551;
	b=b7DKbO82VuRRqXHWiINE2rFw/rhkJ/pTC4xASYuDx9aY1x9AzAhLSpR4xlNhEnpg4YwD
	 BHCRZ5E2Qi+lFsrT8t/YkorV9R5YL8DzYAZDny+7jxySihLC3h/MiZICNxxS1RF66xiJA
	 jKwwYIjAAEcycAR0JAHZKkZCQ1Ky8nbNlJiPgyIiWTvhSbrjvJ6UYkjSBPe288uSz/yzG
	 AM5knTTODTl2PmTRbyOAWUquin3pT5NW2nVkZxnLpOCuVgdRNSZXaC9bLSVrXTybokRDf
	 z3Yn1wNGnEv1MK8Dz2E0s73+BWWW0F3PmjwE7jN+WImmDnVLTnMgBBCQxf28e1b2Lqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qUgm3mLqogWOOXE6EFh4JUZ2Lpbw+wSILMCe/Sj0ek=;
	b=KgyEw06I4w/vmR3pD0vCtNjrqRVAFgaJCvLrDKyKGFwBv0Grm9p8+z6odD/GnRDxy895
	 P2vEkJqdH29YSxD8CuRNGEI/JZyI4Gq0XUmpHvRhCMQanQ5lZJO4ZfTWCjq+AYaa52NiT
	 N9z4i56LgUqXP0nzYdFjQG6as9GNWgNl0GTLc+UKAvnD/KbbZ2J1x51WBplum3OsUhh6S
	 lXsg6bjsZ78QyGC6Xh0QSEM8vQRVCytRrfMmTtMKLxab41rX0TDGWJ6t3cj7VjOCltoxD
	 zIfHc/PDarfM5HboEYF35s9A5ZmzLl5lHjPCuVsEI6w/G7mUoDO2ULN+BeGde4Mha8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbKn7m7P;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B19D606A691
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B19D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbKn7m7P
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so8755eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452549; x=1797057349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qUgm3mLqogWOOXE6EFh4JUZ2Lpbw+wSILMCe/Sj0ek=;
        b=xbKn7m7P37RQp+riPw7BBw9AUPJnjXcijmX02azEEGZvLEYkgGTbX1FYHHw9UT8DSz
         MSg9wuskNKq+WSoPEH1UNnky53zjRZRXCmgBrNbMrsLvonO2BNuo2rI/1JY1aDmx0UB0
         VMyppNJmIMR7pY+TrmPtjQg9F9NF9txcsJHfMw0RSnPTyDyXK5UK0hT4YFvQOKlPLknM
         4+NZYhZHb4NbfwkQ7aBnvdc5McFkS2skXJmsJV3cRAQVrC0FtJh+/pRJt8G8tW+nJP9l
         L7sb9qw+JMOfkkH3E/v402BS5rXMMk7/y6WysExm1NyIHQn8qW68o98rhiJNVDLOmnf/
         ZI6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452549; x=1797057349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qUgm3mLqogWOOXE6EFh4JUZ2Lpbw+wSILMCe/Sj0ek=;
        b=UK5RlVJJrgzM6mKyC8s4jmfUoJTc1ty4AsnZyliCKG1fXKwtjM2b6wnmLRykUHkqhu
         7nj+3oe+M4S8LR5fS/eqawtWu9NGl9c7vLEHgzTx31c4OW/fUx0ZBNZ5pj8hGUoYwM8p
         rdLS0qe1IhZ6Qg/t+F+lrA0KsMqkBhEq7HPwnr07pI0EcN+fR6ysze2xHfj2ssdfbHCV
         i9jU4NKHBXnJhjmKNipj28jYEtJfeB9Piy4aehKEz7Ug1SyW+S2mr+w+hFcvFcDgrDqt
         SZwINeIrzaK2kC1fK7r7WeCnZbxTL8Fxkj/rcAE05dfKziwLM+aoiUFUkbgqo1g31kOz
         E00w==
X-Forwarded-Encrypted: i=1; AL+hErHDTgn2D9zfm5RqnIcTRMblJ8oZ8T0XdoSjNEu/OWGOe8QjT7rOxN2/uHaS0ygmQcCmOCKBP66wanzZJXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYEW1VmrZCpGUSNVcULX99hfanr94bZ5zIv/E4GZWaeIYMM5VI
	CTmIVzG41BkEU8pdne0s2W4ITxxsj/6Pp7vVH/T74GLCfrERLkDleAKB
X-Gm-Gg: AZFdTZcH8zIz5OLHYgAwZZ/eADJzNN60kIIFyWXb/8EOX7kqZ0mg2rPMlPPIVqSal5+
	IUCMEGwVarEjLJRu6jGJjzKeHq9L8PffBCZQ+XJSnDXbA0x9ly89XMSy2rB9Jl83FVzIG+Doei/
	lEAvPiJG7SYyH19ESy77A7tvnjWDHREH0LXXSrEIN5NFCWC8pR0nLbR0L5CgzAyfVz4Fy0/Aq0U
	iGfl9ZOpnC5y1xfC1spimEDeN2CdumDk3xXVwoEnQwyi1bfyqkuU67D11TusRLLKQveU0ucbpWM
	f0ySVuhwkCShGL1Mfe3XG0Jw3XLxVvDSEqrcirzXwvj2Hf1jT+pPKvJGPbqUcGJsqho4lDGl81v
	bXns4ytrFDC5P9JvTZbsAyrlM40PHBrzgKM1zSJH3wVs9z6iPiv2QYFVYfNqNzjwRn62ESP+sx7
	Vaw7rEauuXedED/eQHPDEls2/0iMruQm+lcv9OmL/FCxrtJ7K+AjHn0FJijJA1d7zXT0Csmnf6U
	ngrX8hiCIEzzEnFdWF66lZs3OMtWlsdzgPnODBej71kN9Dzf6lgc8aJG7P5xkl9AvIVqZ6EkIdK
	4pJ5otnK0zHomZh1xFJ7nqeyxCXTNZv71tk3ckqX9zIX8JFGhDCrfG5aywVuJUA0fvU=
X-Received: by 2002:a05:7300:33a8:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-387521448d8mr4072244eec.24.1796452549507;
        Fri, 04 Dec 2026 22:35:49 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:49 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Richard Genoud <richard.genoud@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 3/4] tty: atmel_serial: take the port lock in console write
Date: Fri,  4 Dec 2026 22:35:35 -0800
Message-Id: <20261205063536.2519566-4-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063536.2519566-1-praneethb2002@gmail.com>
References: <20261205063536.2519566-1-praneethb2002@gmail.com>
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

atmel_console_write() touches the PDC and USART TX control registers and
the tx_stopped flag without holding the port lock. atmel_stop_tx() and
atmel_start_tx() run under the lock. So the console can race with a
TCXONC ioctl or another path that stops the transmitter. The comment
that says interrupts are disabled on entry does not hold on PREEMPT_RT.
There legacy consoles are printed from a kthread, and con->write runs in
task context with interrupts enabled.

If atmel_stop_tx() runs while the console is between its PDC_TXTEN
snapshot and the TXTEN restore, the console re-enables a transmitter that
was just stopped and writes back a stale PDC_TXTEN value. The port ends up
in an inconsistent state and serial output can stall.

Take the port lock for the whole callback so the register accesses are
serialized against the other paths. Drop the stale comment. Follow the
pl011 pattern: skip the lock when a sysrq is being handled on the port,
since atmel_rx_chars() calls uart_handle_sysrq_char() under the port lock,
and use a trylock when an oops is in progress.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 39d4c922b596 ("atmel_serial: fix uart/console concurrent access")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.
    
    James Hilliard's serial port lock series (v14, 2026-12-04) changes other
    functions in atmel_serial.c, not atmel_console_write(). The two may need
    a rebase against each other.

 drivers/tty/serial/atmel_serial.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/atmel_serial.c b/drivers/tty/serial/atmel_serial.c
index c3880259e3bc..7446c956262a 100644
--- a/drivers/tty/serial/atmel_serial.c
+++ b/drivers/tty/serial/atmel_serial.c
@@ -2560,15 +2560,21 @@ static void atmel_console_putchar(struct uart_port *port, unsigned char ch)
 	atmel_uart_write_char(port, ch);
 }
 
-/*
- * Interrupts are disabled on entering
- */
 static void atmel_console_write(struct console *co, const char *s, u_int count)
 {
 	struct uart_port *port = &atmel_ports[co->index].uart;
 	struct atmel_uart_port *atmel_port = to_atmel_uart_port(port);
 	unsigned int status, imr;
 	unsigned int pdc_tx;
+	unsigned long flags;
+	int locked = 1;
+
+	if (port->sysrq)
+		locked = 0;
+	else if (oops_in_progress)
+		locked = uart_port_trylock_irqsave(port, &flags);
+	else
+		uart_port_lock_irqsave(port, &flags);
 
 	/*
 	 * First, save IMR and then disable interrupts
@@ -2601,6 +2607,9 @@ static void atmel_console_write(struct console *co, const char *s, u_int count)
 
 	/* set interrupts back the way they were */
 	atmel_uart_writel(port, ATMEL_US_IER, imr);
+
+	if (locked)
+		uart_port_unlock_irqrestore(port, flags);
 }
 
 /*
-- 
2.25.1

