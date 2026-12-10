Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938599;
	b=UAzJAV/hcsmGlOBoZbRs9s40vSvpKRcRUBdDkdUb0mp4mkK/3DlwZ7QAwiFpGIz38GHt
	 StAj4wSo83CwDlqxZB0ZbmHoaSO7mi5IgkJ8KRGgVnlfNY8soMIn4RduiV5pwmyErSB+y
	 7M3e3reMHjlYNfLrdXNVvL19ZlGo3gQlBDz77E+ETAZVg3R4zIyfFTwuOcR062eadwO7f
	 +HW8ryBB0DNNdWuge/l0NDr2L0g72xHddivupVKy6mkiQTxuB5RN2JAfKoQji30rL5uPu
	 JisMaKgviJNq6ZIIKEzCihDxjnKJj8a9nGnqgqv86scmWRZ5mla0YaJ28xPmCRTjpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
	b=xU0bDrzh90adX4qK79q8LH3D14Uy/Jq0SI/C1LFlTm2H9nFtQlYmiAQ89bLHHWMzR1JH
	 8f6USVE8ppfqoUduRnzfbE5o2zQS/j8p6icSBheemsCgijG43Cy5zpxyptuiiVg6AqpbL
	 78kGloQULR7Lvue/6uw6M94p5QmwUbwwyoPzb7wZcDNMq54AfAHMs09WYD1WOYlV8LBV3
	 lgOfFLJ9+tMbgSFQSBd34xN5i36sfpAhXnZEyiMCCyytYstO/eTHfKUEyucBpY5e/yg4o
	 u0nQci7RZHExyNV1nCqny94lvTanc6u/gpnug2czK9iMph7KBIu/by+YLWLfd4sN4dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJf4C0Aa;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3E4606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3E4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJf4C0Aa
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6ddef424972so256180eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938598; x=1797543398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
        b=VJf4C0AaME6T+ttt5195a3L4u+POacBOXqeCx7xQan7AqoFeHQ8obsk3Vpa4c13tVW
         o4N43IPwKS6IvP9eEq6IvZGXVHYZ0k6iATRnhtu8Q6G4myZiugcos1NzeWf4STtWMwBW
         aM4JOqvNN2u+EVeesFgUc4Xkvkqa+sXySnMorruuB1XXN8DD/Wq2ngr/OU0/Sl6dCQhi
         kBNcrdSoP1BU98knud8GdKf8H8EahFHQZHoMcGofsmrSfMbtvvbdJOrqOYJ1QVZtjDih
         YwJXc/MjpUU585fFgY8cJnWSAUefLStmUKOwi+pBt5yh44LdujbARQxOGT812T111spZ
         Ngzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938598; x=1797543398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
        b=tdRAlO96k1IBohVm59CmscJq8TKG9bicaqkRgFkci/NqP39koH6RZenNHEeDJSOKYh
         wjPnTe8yidnoLSioeljuC//KOw4vFMnlhRGn/OmMEh1UK5Hru3aGmQ9y0xa/plCw1Rkl
         NcCynkKwPsiA1ZUTkOCs5CNZz95FQ91ZxE4bUDgNLl6x4n/+Yt8Q7TFhst2nd/ZlIRhk
         YAxnY4/FaYT29cjXQiccEh9O9nrCXarP4TIRztQomjZfQM9L/we9xZ2fMmG3lgBbBzjg
         cNUz+TDoZ69HXQfV3ljEDjrR/GprEOutR4bajjs6QoMSefw8fnY5mH4zjrjKCMX47vE8
         R/iA==
X-Gm-Message-State: APuU4Z9SQBAmc7Pj9Sgk1Aw5pylsKAIi6uqPUVBVuTteikYCK6JG+u3J
	1MT5ar/1tfc0DwH08X+uNYuuCbnQX67JRkQVdEbOR9+ZULZ+MlkjYHsC
X-Gm-Gg: AZFdTZeg6BsK4POfYeO9boIcYziYARPIg4P4ayY63Mw4dwn5qfpGOpMf83EWggD1Cq6
	9ZpP5LwpjzEHtFw7KDSNpmmDGUJo3H30JusXefGnQaaf0BfV5yT+DmXGotye1RXjgvyVcySur/k
	6Xj3v+J1iu11QtgHKwE1+uIFWYyUbXTP2a/zY/qLRzJ+69nyGFSG2Gpa9g71vMKcBHXkCPLuyjm
	Gxwd9mOkfXH95mm5ezEaeaKS4+5wJb5zWZe6DlHAxfxRh1FaBu3nTBKqgrqBf7dY+Br0AdQz9Tc
	k9aWB8ZM0tka5fmRHuf+gOK2lBz7fFQfWn7bR34O8xTaGkjSV1Cjd3yZ0+SKDMP3UuKD9fq29/P
	0r3Jc5zXoQUeMADf5w5fujK/DD6vKrHUlQpelHzzFkouY4VTngmM46VC3JDMvdaalx+oh7YvuuA
	XlX/+uL1VYcuR3hUFuXbboG2veak4gQ/MrwpCfQ+Fl4AepDXpZB9mU9S8OGBOfuLm9ZPXOKLsNF
	02vQbEDy4A9INowdgtMrqobLbC+0V7zgzGdvzMxMUki4g7qGa+wZkX9E2dn1jDxIWhVGXG0Su48
	k7IXHoSj8GX8X3TH4URJdwIiY7AI08X6iyV3nsqmPrPVTndeFTfTrQIBfxgPHDHcvUcgCNrDgCz
	imjXdFIjCP62q/MbDVKWrpqowNBaPMEv94uJiY7+1/s7K+fujvH0/DCOmyF0nLPsSe9gOk3sFuz
	HAiMv2eGDR5WoNzxTYEfKi91H7vv6qmOaPPRBFO4gwbgTRR2L9tV69uryL2CA03UQgqZoIJOSHH
	DZq
X-Received: by 2002:a05:6820:4de4:b0:71a:cf71:ead2 with SMTP id 006d021491bc7-71c4cf2ae98mr281118eaf.42.1796938598427;
        Thu, 10 Dec 2026 13:36:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:27 -0700
Subject: [PATCH v16 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
 shutdown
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-4-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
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

disable_irq_nosync() masks the UART interrupt without waiting for a
running handler. That handler can have observed up->dma and continue
using it while shutdown releases the DMA channels and clears the pointer.
Synchronizing the IRQ later in serial core does not protect those accesses.

Publish the DMA shutdown gate under the port lock before the final RX
flush and interrupt masking. Have DMA IRQ handling check the same gate
under the lock, so a queued interrupt cannot restart receive processing
after the final flush.

Drain the UART IRQ outside the port lock before releasing DMA state.
The lock excludes competing RX processing during the flush, while
disable_irq() also waits for a handler that observed up->dma before
acquiring the lock.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 8f328246fac3..a05b5f6fae4f 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -779,24 +779,24 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma) {
-		guard(uart_port_lock_irq)(port);
-		omap_8250_rx_dma_flush(up);
-	}
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
-		if (up->dma)
+		if (up->dma) {
 			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	/* An in-flight handler may still be using up->dma. */
+	disable_irq(port->irq);
+
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1323,6 +1323,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0

