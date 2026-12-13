Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168385;
	b=GMIu0IzSKK2wvCkpcrUsDG2lqYxo4aG8zZ2IaS1LbgZlh/nc7SR2R23lWE9jInxrdegy
	 NhLxRDt9ELdqykBJ0n0BkdYwKLCjv5iO9dyQFt7NEkaYUicUC+TDgkwIh3gvGW1A9PWLn
	 SFVSWX38Astn3/a6C+CGt6lKhaHOAjruIDGncvku7E70z24Xl5BajYo8i/Gg3AT93FCmr
	 DuAsodJxAvTnMst0KTvI7nS25TzigTxWyVBoZQstRFn9XSWd5qsSXQzKuivt9uue1RXHc
	 HyaE3yl3RVjIFxF5L27JZP6Dpt78YtJVGUEgh5fsBbLuKa1Tlba57J4hMlK7Gk4ecQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k2eEIGcxwr4dGrmlBpINTr2TYAy6PqQ0cGVFQsc+9+A=;
	b=OwA2yxjVmHW25GcA6cUPSvyWA3eTYwNA1ckCtjzQXOaFVA836w6WJppqzi0QyWH29cKx
	 9sG5mIrImGN2Cn846RiAZTWv7tUrMa0FEPHLY7Tyha1SufliryICJSZXTQsp8RoYxdJNA
	 9oy1LM7q57+l7JwckqSY5djw7OyGh4Y63J22JRnXR0p4lZnlKXPhx63pEhQdqZ80Pz8OX
	 QmsZamDiCJW8GYLWKglnA/gKfOyKxYS8j/VdVKE1uVl04VSJN+WlzuY6+rVrxn9q1+WnG
	 CD5hBSVloIQWeRdYtCcc1IaCGiqXoLsBce5RbES1qr46aBpaPz0Umabab5yZ0Z/HYfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0zMRoFD;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194F1606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0zMRoFD
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so18805135ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168383; x=1797773183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2eEIGcxwr4dGrmlBpINTr2TYAy6PqQ0cGVFQsc+9+A=;
        b=O0zMRoFDndWlgblVeZEy7ybx5RAI2WYDt2jR4hYiv02b8pxOkVJHy+lBoBy4XziFuN
         9omkoVebhgOSB1K+hJS8J3MnfWSHH84AAVkIed9f7xAKQMNzQu/sOok+5TajP1VVmb4J
         xK2LP4rVpL7V3OtIcVsCVgv0ro1jSa3SGz0o/M3zVapzDxFKzbFJSlS27mG+a1l8v/J0
         G9OiGXoJJlDgP042sj/84Yrae8pps8FJj7/ab7FN4QrI0SqKU1vWlDwY3476apHD3FD/
         2H7FsOMkdKyvdV7GNF14OjP+fA8yR5XxOFDJNs0N75aO/S3IWIczku9+lmVJLxptnL46
         OEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168383; x=1797773183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2eEIGcxwr4dGrmlBpINTr2TYAy6PqQ0cGVFQsc+9+A=;
        b=A2EvnsLgdhUjaQvTQgb7YItQGBIn0T+P7IWWWK60jRrEm4dytI93kBExtxGOy0oCxJ
         +Loh3Rfgr9dLlNz7UNalkUxrSo7bxi6XFenCLrjsq/6X+F9AJJxbvfbl36w3vLa5rzRB
         y/LVcoRQImSmjNR18v9Ad5KY2bijlsRxQ902AuHUmSM5ExQLkwA69wWPunmc+NbO8Hyh
         WiL0XIzlwEfwabRUC7UAGIEXUI33yFuKe9lrqPpkcR1qYX//dvwTN4rCv2MOB5uZTGa1
         O6d8kvF3O5SPznWRBU9YTtq/o1kDh+EitMbSx7KsulwdlDtMmLVv7WalRGM2V0kZ3818
         DHFQ==
X-Forwarded-Encrypted: i=1; AL+hErFE/R7J3mdGIXJoDMR8wrzUu4on4fD7yX0dwPxRwO59BxeM4Q3ui0rba6jmbpxj5eNIrPrC91TnaeycD6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tYsYXC+jdvcZD0m3D0KjUZaArCpQiA9LzJpbh8fjZKg//ZbIO
	MMU6ModMiFcgJcUTVjqqX/ps71oCUVeUtLOqxHEB0Aaw6CZcplgsxGKu
X-Gm-Gg: AZFdTZf6Y7TTO3Scn6EU3EiuErjnGN93UH3EmL6GOFjCgu2jJwWaQwK9S/SCgTySUII
	tOXSQpzsP3cfEYOY6tUMilBn0OrDu604sif0hSZs9D6nVLbauC9j3HcGxSQv4VaifVmTz3gwb6M
	q2TI8BLuPX21oTooaVedg0350H8fQDo+vvYNfnq18R/GkgW75AgXaeyFwyOqZRORbTxWsWqA40f
	uzNWQPfyRkBrySIpSFrm5yA9owcG+onNji82jTTXVOcFYXf4fFnZ1Gm2l5FXSftdpNOxehUMC3C
	YzIWEiVI9VqFR/vlfo6v3xBLkG6xfy0cn6pebQu2PjdeHmjs/tB9lMIzOIMZuo4qy7uZtChZFfU
	XL0y9QZKly0Y0Xbp0K2tgT+K9vltteivM11Mlz6inbaTr9gh86LtiuOG3dznxTcS8xqnAfcfOzM
	Zrg8G4xru0LI3cCPvCuQMsO6k9uAioKdspZAgbNBKHY1yvhLro1AoqIIXG9pNcC0v7YpaX6oN7J
	swWBTxtQrQAOHME7P0ti+7Qk36TtZ9wkPwIl7UzyXjW8Xbd9WQ1H9yvpDiuZCHhvsZeMIzB0LyE
	Ynk59SM6BEu6EsjblVFMGGuR0DqhF/Jht2dFwl3wTQppP4Ty4lpiVC9obOn9yNtLKReQE9CJbyA
	sOLVAGkWkFVbe67NhI/w=
X-Received: by 2002:a05:6a20:c903:b0:41a:badd:19bc with SMTP id adf61e73a8af0-42341422d18mr2847436637.40.1797168383439;
        Sun, 13 Dec 2026 05:26:23 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:26:23 -0800 (PST)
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
Subject: [PATCH v2 0/3] irqchip/serial: Prepare PIC32 UART for threaded IRQs
Date: Sun, 13 Dec 2026 21:26:02 +0800
Message-ID: <20261213132605.233568-1-shanshanzhang711@gmail.com>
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

The PIC32 UART registers its RX and TX handlers with IRQF_NO_THREAD.
Their handlers take struct uart_port's spinlock_t, which is a sleeping
lock on PREEMPT_RT.  The first version only removed IRQF_NO_THREAD so
PREEMPT_RT could force-thread the handlers.

Review pointed out that this change alone is incomplete.  PIC32 UART
interrupts are persistent level interrupts handled by the EVIC, so a
threaded handler needs IRQCHIP_EOI_THREADED; the RX close path can
otherwise deadlock in pic32_uart_stop_rx(); and shutdown can disable the
UART clock while an IRQ handler is still active.

Split the fix into three parts:

1. Set IRQCHIP_EOI_THREADED for EVIC level interrupts so a threaded
   handler completes before the level interrupt is acked and unmasked.

2. Free the UART IRQs before clk_disable_unprepare() so free_irq()
   synchronizes outstanding handlers while the peripheral clock is still
   enabled.

3. Remove IRQF_NO_THREAD from the RX and TX handlers and use
   disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting for the
   RX thread while holding the port lock.

The fault interrupt remains non-threaded because its handler is a no-op.
On non-RT kernels, behavior changes only when forced threading is
requested.

Link: https://lore.kernel.org/all/20261213070643.144455-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
---
 drivers/irqchip/irq-pic32-evic.c |  3 ++-
 drivers/tty/serial/pic32_uart.c  | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 6 deletions(-)
-- 
2.43.0
