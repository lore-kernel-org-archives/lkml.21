Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378616;
	b=bwLuOLmDVTG3ouQPnArDbEcGOBrk5kqNOkZ+JeW9RyNM7VZCPRKDtS3PtE2tfgf+HOlE
	 bywGv75vck0ZoQm6jk6FzOgX/HE2abDRLFrg0MaEc4rY6iuTTZ11szOGi/zXKeS15D2sI
	 zdQR8IaDpFM+hVT4taLb1tZp1eQAGhXNLEXik+rh8fqwb6EhMx3FQy/Nab9m7tNyPFRdb
	 kszGXsyovCMwHzNZ/CiJGAHQEU6JldKv9LU4wKI/X8px3QM3Yz/1vhyuJYKnnL/tZfWBT
	 naQvm3R5zBUexyJOzT3UCyALUsaKRj4f6iDwLdnc5XkfQlUc6ZKDiejPV831IPmnlww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
	b=FSXwdgP+2xZ7w11MUoGSr0+3mYF02sxBbSpnL+HSr5PXQ+sx5OkjlkdPMlCzQwQblcuP
	 4FXeIC4+XDYk1jW2kJIO+tgnHSTvtLYFdi/clVdCqW1i6gCsuBAF8LArpXvzJKt5MAiCW
	 w60qsi9D2LKsyQGHSfoId4QsYwdoa7+7q4GigeaHg6CF95m/uNfTV560QePzfFLUfuGwg
	 zr0/0H7sL+q9mPh3VAoL60Z+pEYic52jbJg/q8MmPRZR87sljG5SzR6Yop0jzR0pyZHyt
	 ME/qEV7AZe0RJtDitEdU9Exnp3Sk4o2tfTffE74z2o8qUJJ8EYRvQHp7t5K6Aqh105w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D1Fwz/ff";
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80842606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80842606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1Fwz/ff
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4c5d8c7f326so341172b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378615; x=1796983415; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
        b=D1Fwz/ffAJBrq1D7o2LhNXUAs7h174rVm1XwTEaU03W2nUluipNLHceCNF/xPNzlos
         /vIHUPOZ4UTj6LjAVIeywwG2t8cyN2JZPzYxI+vafu4/SraGUShnVxxoDLA7r6aaP+j+
         WD40w6gy+FejVpyjnzUqYTc7ren+N3cDIptRvbofbSbN2XSr5puRWJRzlkWeSOPrPd4O
         m/JxwEqOow/7Zksnb691Pc5t+zgAEgaE2R9WyS7pqMI7IV+6nuIK0aAtt0tMP0ECn1sp
         K10RKjNc0hPI30iPHg5KCefV0xY2yQ3aBf31AN9kLnxLQYRFtjghGSmqCyAIMoYcWicf
         kfzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378615; x=1796983415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
        b=T0hlEB4uy4xSAsiU9dTstq82itTFiLk7lY9zDw0LCommxtyiAoXWkk6NmzKR4zjWPI
         NazjG5wx/CIfwcqteylG5zYy5PbdvhwQ1x/DCm4a/NmRHXK6VxAvbUthUrBqc8iduwzN
         yLDG4STRvIju/UTREhlxAXdCdHQ+1i58WZjEZwsgQzfJcYr2MmJJK9mslQPXcYRjwpQy
         SY4DbdVLUQKiuKkiT2PFS4RzbXb/9OYjFf3MgcusOWE2zjhnhrYoG2pPcLRc51hlbiC5
         9XbXaigXYyVLBmvQvr133MmAsHEByI08MK+2CAq+D0XFaiIJ5IR9TBleNnVHn0i2EEx5
         UwIg==
X-Gm-Message-State: APuU4Z9pElCOrf5mdfOsQi+UmgVHi5bJNX4/IELFIt0+lZ0i3q5jUkcO
	xFBnsGkGQRnD1khgCogNk8AujCrWiN6ykLOrHAOCJPIpR4sgVEzIjaAT
X-Gm-Gg: AZFdTZfu+Tq0anEEwRChRY80lQRvVrm+2T99orfPt33tAYH722UvKOrLK0xbVrXhAwr
	4r+rBbEddZsX4J5oVbCRny95IXc+O3e0uMk0H+/WNnN4qr5KOpbtcwQDqiohujIAdGabjEn6hFk
	u3qYQ1LAoRNOPcY2bl7tGC6tJATNv3E85Kw9H/GpqFklbZM2KKrxhfmPkN6y0hstu/aGzsR0Ul4
	N+uejGwAYfiolHqsaS1pzyHIHJUkg2IEmzuWDvMba7Vc3dJp+uAls44HCjzqaFClZpqIQzVohRr
	NDVAhisKEkdnatG2134KQeNA6UH2p+K0E5Hcl8v6y7uisd+ITd1OKdJUxfHVUaKkg1Yf40JswrI
	nVooMLso6H31niaG9/24OtnuAAqy1u/1ap1375Pwb+68PCiSi7sEMt/zx4TF8f7va+oCPe8u7ol
	xhJEFcyaRVpHi++u8qJatcIb2rcUbwRMaf822WFhkMJGeJMiqZygKD5LzQa0c3lz/yw3Bk5nQQh
	/sYb2Z4hz/nhtHFvukQ56ZS7LD0aWXuqxvapO+4kptWT5Twi2Pc61R4bayWFxRO3QNO7mZesrZB
	Rgbl0zTPgTW+kWDgj+lFTul8ojDjvGGZ1LjioVK0HVIuBfvhc2Sx+t223Nq+zntQKnCJg+YCllb
	tNlNEFr8AqSHaRIt1HujIDs7nY0e3vbpaGuZwSpY/eKTp5unykf0WQXhMfGB+9L1pJZhWypf587
	nfaR2dzfua/RyLVdvAnE4EaY5g7sFsFDwIgW/ma38MAevDVkWB7QICcjU=
X-Received: by 2002:a05:6808:124e:b0:4f5:7723:4c9c with SMTP id 5614622812f47-57f207134b3mr1303912b6e.30.1796378615302;
        Fri, 04 Dec 2026 02:03:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:17 -0700
Subject: [PATCH v14 8/8] serial: 8250: retain DMA resources when
 termination fails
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-8-b691fec8097d@gmail.com>
References: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
In-Reply-To: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

serial8250_release_dma() ignores the return from dmaengine_terminate_sync()
before freeing the coherent RX buffer, unmapping the TX FIFO and releasing
the channels. If the provider fails to stop a channel, the DMAengine
wrapper returns the error without synchronizing its callbacks. Hardware
or a detached callback can then access the released storage and state.

Checking the error and returning early would not preserve their lifetime:
serial core frees the TX FIFO after the driver's shutdown callback returns,
and port removal can then release the callback context as well.

Require successful synchronous termination of both channels before
releasing any DMA resources. Retry failed channels after a sleep outside
the port lock, leaving channels that have already stopped and drained
alone. Keep the shutdown gate and storage reservation in place throughout
the retries.

Start retries with a 1 ms sleep and double it up to one second. This
makes short-lived failures responsive while bounding sustained retry
activity; neither delay is a hardware timeout. Report the initial failure
and ongoing failures with the elapsed time and current RX/TX error codes.
Track the five-second progress-report interval separately for each
teardown, so failures on different ports are reported independently.
Report recovery once both channels have stopped and drained.

A permanently failed DMA engine blocks close or removal. This deliberately
retains the buffers, mappings, channels and callback context until the
provider can establish that they are no longer in use.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 48 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1d7c3c5b7564..0719fd4c3129 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -578,6 +578,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
 
+static void serial8250_terminate_dma(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	unsigned int delay_us = 1 * USEC_PER_MSEC;
+	ktime_t start = 0, last_report = 0;
+	bool first = true;
+	int rx_ret = 0, tx_ret = 0;
+
+	/*
+	 * Shutdown cannot return while DMA owns storage or callback state:
+	 * serial core frees the TX FIFO afterwards, and removal frees the port.
+	 * Retain both channels and retry outside the port lock. A permanently
+	 * failed DMA engine therefore prevents teardown from completing.
+	 */
+	do {
+		if (first || rx_ret)
+			rx_ret = dmaengine_terminate_sync(dma->rxchan);
+		if (first || tx_ret)
+			tx_ret = dmaengine_terminate_sync(dma->txchan);
+		if (rx_ret || tx_ret) {
+			ktime_t now = ktime_get();
+
+			if (first) {
+				start = now;
+				last_report = now;
+				first = false;
+				dev_err(p->port.dev,
+					"DMA termination failed: RX %d, TX %d; teardown blocked\n",
+					rx_ret, tx_ret);
+			} else if (ktime_ms_delta(now, last_report) >= 5 * MSEC_PER_SEC) {
+				dev_err(p->port.dev,
+					"DMA termination still failing after %lld ms: RX %d, TX %d\n",
+					ktime_ms_delta(now, start), rx_ret, tx_ret);
+				last_report = now;
+			}
+			fsleep(delay_us);
+			/* Retry promptly at first, then limit sustained retry activity. */
+			delay_us = min(delay_us * 2, 1 * USEC_PER_SEC);
+		}
+	} while (rx_ret || tx_ret);
+	if (!first)
+		dev_info(p->port.dev, "DMA termination recovered after %lld ms\n",
+			 ktime_ms_delta(ktime_get(), start));
+}
+
 void serial8250_release_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
@@ -587,9 +632,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
+	serial8250_terminate_dma(p);
 
 	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
@@ -601,7 +646,6 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	dma->rxchan = NULL;
 
 	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);

-- 
2.53.0

