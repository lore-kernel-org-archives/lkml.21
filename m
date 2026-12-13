Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168413;
	b=m0noTSY801Xm6Nj5K2e5mQsVnwiR3zo82Az5/Te33OnvxD9CsjmuLCIDPxsJuMzxevXW
	 yqt7JA9KU3IZ2dXYGnJF6yfOwTWX7L5gwW4zwWxnSiGD8woby07pTQP6HGWtq17hWhPPa
	 tJ5/jVMUBPxfZlXSnVi91GIEb1C5moDLLzKqfqsam12e69Knlm8CM6JoVznivGbHzPTGt
	 WU/crOHpxhwrd1+ObM9HQ0lS2ZN/NIFUet6jQz18ONccJbzEVCxd1n99QbDb+06q3qJiD
	 Iur+G79j8AOJeDcpYMcb02ImJcAF0GE68d62tItgUnwdSUty3s2Mgow45HwYQAN9x9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ukPtWEL20bvJEfGuf/J82uCyaBVKh+HZm1NwjKO1K2Y=;
	b=dA+QTeguMCH7eaAq/U7rTdpaWiwdCiIQTlGs4FxM0FZQd0YEpbvIHn90RtEiJx9N8nSF
	 l83HSbaNoT0TmJr+MWOLMsIVtEQcTqio6p+7Hv9ILcbXDKbOu58mHW2idLHkZQ2cgUkk1
	 iShRWlFJZflwNZaSg0N6nyaJzT3Cq2Sshsu8QOKb3+RlBPlHEQBfnuU3PWrxNa8ahqM6h
	 5jeFf0LmEmgSi7Pjdr5H5adod66yLmwa27d+Fi/xndlxoHVecrsOnIMGXIJwIsSjo++Em
	 qdg/j6nN6QGq8CUu4GH1wjNO66yjQ4ArnXSIThEoTa0Jg3ymSjA0gLxOBrXXaQ1phNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpdvQ4Vc;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C74606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C74606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpdvQ4Vc
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce18ca183daso1288275a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168412; x=1797773212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ukPtWEL20bvJEfGuf/J82uCyaBVKh+HZm1NwjKO1K2Y=;
        b=EpdvQ4VcPTfQQjVy3XqD0oUySa+TJZ1Sx9ih+dgMyZsV9jD2UZBcn4g7PKhLpcZzSO
         xSqyxUapBnBmTveV5GjbV2hBRzWZFqQ8T3gC3V1PGmfJlY4x7zJY4Lk16VLbzNZVFyzd
         ciWpEBIywsyF0ITZPuZqtgGW2yUOlFSRkmDZynZ5w5NAlpB4yvh1y+UA75+jPapmwMvx
         hatnE9dwf2ZjOxIT9bJSxxdftrsLEFz4gQOWrikTyIl0FkmF8dYKQoJP08Y6D1OcrIEm
         27smQJLJWsOJOgOSqGgKgENFu/dVMyKQ6p70lKrv0l8mGFcFCcZzJoVJEtF/NnbSFkUc
         3tcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168412; x=1797773212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ukPtWEL20bvJEfGuf/J82uCyaBVKh+HZm1NwjKO1K2Y=;
        b=2m4ItiwAgvE6tH/vyRR1XSluUBvYZ8Pklc8mLk3pHFPxa+xzA+5A9kyM5p3QS9ifD3
         N8IqOQkRCBdVfz3My6Is4vvt1ONcx5HijVJLgODZkPzcjUScebbbpY1+Fwvz010t4uIu
         R1IImwCrCG5eilp/66LQISId3hy1ogc54LaOaHneN0idg0oFa0hmze/jbIuIrLW3gkqs
         MHnT3ZcPpHU+zgDDfuyAsCk/hCT2JWsTYKmIe8aE5SyFaQ36WaYMlAAeZ6ASQEEskw3X
         N61eBHKiOKvQjCQ6NgLYlYXICScKIB395R1TvKC8pbOyNsjIPOTjw8LYY6CzwVzHWl3U
         0k5g==
X-Forwarded-Encrypted: i=1; AL+hErEmgRrCXqXfSDk5qjAmKZPklw6hdhH7nIy2fG76zuaB3Iz/dWJKnu+Eqhh5dgYyd10UGZYq/kwuvCvY3Co=@vger.kernel.org
X-Gm-Message-State: APuU4Z86iZ2MB64iA++Ic5Z7vYYFO+6oq3SfbpracAvGKVjP7cV8iNzz
	WoIUDF05OXobAL2Rx3jIXBOxqkW2qRR4QTfQl9rMcw/EFjLI+ebKODjE
X-Gm-Gg: AZFdTZc/lWMiWr/JnCRvCUCbe7VRGfTKQUwc910E4MVgXnrOTBUwJ0CDM8axUwPS9jv
	GLi1RtT+TlC2ecNEn9Vl3T2QwgBky2CcfvFsNNuhe5S2Xui4GB0uCBT6z8rz8jMkczmuOKMH6kr
	stKjsd5VtI/uAqsDg+lb7BRFRZ2S8yOtL+wfACtstujmCaD9URKIMpfqz0CGVOZwp0K7WTkEYgF
	6a7pBefPhxzjSzNhR0DH94K8DbSrn0l7Ez7BFwrFz/FHUFsGFBBwIAVas2NnoFD4+0OTmDxTsij
	i/+cF+hPus3gx/RG99aStVtLPTZXPwX6DaYjmXGQU1A5zQXP54n16ETHi2VjiVWZh5TN61zlEJf
	+tZQto4PouEhZ3oJl++YlFSN3cT2Pi4InHzmMMaJ07vgdidcOyfno/7Hy4YS3BuIqm0sOcTQsWK
	lHbfqQCnw75pReAORtSRDvCUMYfLiR8+PiSsDGTK+Wrjd2Kd2KIDWygLEu/zme3CEchKeab/uoY
	SD600pEPm152ewqKCmTKkU/RW4X7mq/xGfr+/4zfXlUka/0k0dof1oy1HHXuqbI9nt9smidiinR
	eXFEcNYSdgCtQhLj5Y5usl2L4cX72sXFfaX0Ce0joKngEbO7ClXNn9tQYNYRznPza+55HiBwq8w
	OThvknap8VF1xVjlo/E5zbpGnGvmKegStojgQZspx
X-Received: by 2002:a05:6a20:94c7:b0:400:d0ef:1d3a with SMTP id adf61e73a8af0-423426f29famr2817899637.32.1797168412221;
        Sun, 13 Dec 2026 05:26:52 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:26:51 -0800 (PST)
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
Subject: [PATCH v2 2/3] serial: pic32: Free IRQs before disabling clock
Date: Sun, 13 Dec 2026 21:26:04 +0800
Message-ID: <5c1bdf0e0e00ba6ef1a651e307bb86ddaf529591.1797168239.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
References: <sashiko-outbox-266387@kernel.org> <cover.1797168239.git.shanshanzhang711@gmail.com> <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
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

