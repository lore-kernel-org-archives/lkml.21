Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145613;
	b=GvPKRcP6L4IrNH7z6UIkowcZMBUO8SoGDLQD029d8CbkqOJQ3IoQIDJL9GnArVgCMASN
	 ZKYvCM5/slpAEKMj+/vrU28aDtgmw2iEYHNVuH2ol/5gnTVpOqK5s/MCFmK54kYHv+/Zk
	 CZ+pzCnMgBlYDbBEu0vrJgA80YmygLCaqHfFSzvXuVKE3yj5ZqZihwPnfdhQhuN/csrew
	 mE5JIMRKNLHCl4i6J8YqYnxVfUDQMST+zpSh3vXN3SYyVGYJflBZ4XlloKd352SKxTrsS
	 877tc3HsFWl1E4A2MZDl6oFkkYekEsWVu+RwkHgLbObadiA8vnPPmJevizsjEGemFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NPw+uRe3oyIMviZvOX0Lk2EEIA9jR6G0O7cgJ7VHwJQ=;
	b=oF5XZeypn1lxBQa+7LVEm7F514e5Yr5O5rFigZeFUri8TeBPLWBhfJu7jbAA1zFi30as
	 0T7JKqK1J1r8djHphCvXZpCjJ6IAvXyIHpyDswLJnanWnbgBS5178xKkfEfzxu70yOHof
	 ZT5IZtWZ6Gdq344OBxQKtfZhHBudHUiR6O0/HI/Tfhk/XIRQQVDjyg5JkO6p3Popo/6FK
	 WfYEJzm69cUv7k8Jh3LB5qxq56FjdRuSRv8uNsQUrw3MeT9CNCjOm8QPxn5nHf5TYUgXA
	 Q4gyITG6qrbFzvgV60PNFSwYyfpZG09O2aQYm8MM6YKg5BPovQRer/yrIz1pMRcyXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AT+i/OVk";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A251606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A251606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT+i/OVk
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1077387a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145613; x=1797750413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NPw+uRe3oyIMviZvOX0Lk2EEIA9jR6G0O7cgJ7VHwJQ=;
        b=AT+i/OVkj8hrRPcbVSI6BizDs5gwqXImfLsTAf9zOrZnIIP7YwWBOzwOr2mmtsqoQa
         sganLwzSXjMfjKRKb9fA37UNIcZMxh3Kw+Ftj1GjzN6fbyaMgDfoC9ZXKRSCeENC3tuk
         bTNJvFyQj46mlmKl5meCmeqfRfDiUHLtU8/rTYNwFoM6MEsYIdfyNwMWItFGYpezcMXK
         ENe6HMidjvQLW0h56zKJZOKDyBkI/Fy+w6L87Cg2vSlU867s/5A9iWdFi5m9CrUU0Uyw
         BlmzcYDMbv0zeYP6h342vB+ppIzEjIHjWHqTmuoV+RnIcPlAPiDgxfsJJBu2lBN81qFR
         8qBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145613; x=1797750413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NPw+uRe3oyIMviZvOX0Lk2EEIA9jR6G0O7cgJ7VHwJQ=;
        b=I4Gf9gDkthKwzY4XkP6orLrM4sjvXwmqKYo6449G0Lma+nQV8G1gqu6d2z25sQ8TUe
         i83cCI8hVGRlU62jKZya2tbxl8RFeKsDqQHVtKxGOO6fGoiqL6G35gGMAAL3d5QUj+/U
         ckaStcnJq75LorIoNmc7On2Is7UQpkYcq5SrkYOJhyC8arZ4StaNG+uiR5ozSLoqg2mD
         6BPh07kf/qS+e6k9Nj44ZUOmCJllZ9mYxtuzx3pDhAlwQcA4tgtH+S5SJpU3/RXMGF8C
         C3Mgi7VxT9NPGOrtvLc2dVH8jt23EmQ6ofmNCIRH0Lq8nLcbjExMBqcJYg/U4HmvtRUt
         3H6g==
X-Forwarded-Encrypted: i=1; AL+hErG7T4DX32kaGsVB0H45EDfwvwU5RYFhuLpzKFLTP+kbCy83/FgfVqPq9LlkZSkPbOxuJ+aELNtG3LQB/8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5xkvpkPTgs1Hlc6rzAXHaixOKKhWywxw8u3SmIivVewNdsHVG
	PqnPmc3csspbCt+UZkdDkAZrCOF0dxaLDuHq8wPMwuffK95fqZRS0h7R
X-Gm-Gg: AZFdTZcly3mvIhHG8ckpn5PbAFqtJUp/cjBMaBJUKOUDnj+V4KDmnofqG2rY1DoeBGl
	Q985/XkfuZXu08O4ComfjgGs/ML84rgm/trgmFdpn7JyZmYbjinrlbiy5HHrqvcX/5rE2bg/W7v
	B/6fQaRa/ZOPAj0HLcMcWmQrFFukHOL+tR7HmR5ZQFXMUgkQ3ZRyFyIOA31Wrmnh7ZbozHQHDSA
	IsyCny/tBDj8sqQUBJfaGJhxd69TTNJQCDlecUf/DIAcN8xJ/+9ItM8qYESDIpoXT26dbiJHqNv
	Ko9xJYhmM1TVXIgbrI/y0u5IxGzIw3GfHY0IAI89AkicNot0WqPHXlkp87YP9Qw8ncTx1Fqw5oy
	QqnyuyPlPHkyk3uDO7GJAbHC0n/H8UDYlzzHZdovnpNAz1s8zc6HDk5cWPBcP+vd2uN9SIsSnwC
	TXXDegb/9DDuseJT0EkvyiDTxe7ehhE28jL3k2+wW0/U4bzKTtMhK4lQQYuPjeHTIqLtx9vYCnj
	/WR1/UnQoZv269O+3TVdGW/7iPcPkQgkDoSgwXDIlAe2nlXwC47QrPYoaSmcfkG6hw+dgYGZb3h
	SYSxO9QgqZD1+soEhWtV9/utKSnU7KWsKDqmY0x/SKHEKuVSsEWvSow1sxvHJ6s2ugohId+ttn8
	K+90qEpnrjuvV9fEVh7MG7nr2cYp7xuofffzdO5F7
X-Received: by 2002:a17:90b:3c0b:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b8ea00f5c0mr1625153a91.10.1797145612913;
        Sat, 12 Dec 2026 23:06:52 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm9680092a91.2.2026.12.12.23.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:06:52 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] serial: pic32: Allow RX and TX IRQ handlers to be threaded
Date: Sun, 13 Dec 2026 15:06:43 +0800
Message-ID: <20261213070643.144455-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On PREEMPT_RT, spinlock_t is sleeping and hardirq handlers may not
acquire it. pic32 UART explicitly passes IRQF_NO_THREAD for its RX and
TX interrupts, so both handlers remain in hardirq context.

The RX path is:

  pic32_uart_rx_interrupt()
    pic32_uart_do_rx()
      uart_port_lock() / spin_lock(&uart_port.lock)
      tty_insert_flip_char()
    tty_flip_buffer_push()

The TX path is:

  pic32_uart_tx_interrupt()
    uart_port_lock_irqsave() / spin_lock_irqsave(&uart_port.lock)
    pic32_uart_do_tx()
    uart_port_unlock_irqrestore()

uart_port.lock is spinlock_t. Sleeping while holding it can be woken in
threaded context, so keeping the handlers in hardirq context is unsafe
on PREEMPT_RT.

Drop IRQF_NO_THREAD for RX and TX so PREEMPT_RT can force-thread them.
The fault interrupt is a no-op, so leave its hardirq registration
unchanged. On non-RT kernels, behavior changes only when threadirqs is
enabled. The handlers already serialize the port state with
uart_port.lock, and the PIC32 EVIC implements mask and unmask operations
for one-shot threaded interrupts.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/tty/serial/pic32_uart.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646bf8d..069c5046815d 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -511,7 +511,7 @@ static int pic32_uart_startup(struct uart_port *port)
 	}
 	irq_set_status_flags(sport->irq_rx, IRQ_NOAUTOEN);
 	ret = request_irq(sport->irq_rx, pic32_uart_rx_interrupt,
-			  IRQF_NO_THREAD, sport->irq_rx_name, port);
+			  0, sport->irq_rx_name, port);
 	if (ret) {
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_rx, ret,
@@ -529,7 +529,7 @@ static int pic32_uart_startup(struct uart_port *port)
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

