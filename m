Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400228;
	b=J9t/FAABYPsGJEZ+0YBcOnGoAHLZpT5f/QMBS/OkRHLa0Kac4Md0JCKqVjX6xNmA6VUh
	 icSd6Ilxv8IndB0gkZ84zyDfFTV/Ne9+TJbhm9YMIzkn3wkEMcklJ4m7Dv072NicA1od1
	 SM5g0ZFxXHSCDa2QY2QwBOCFa9Bk8t9HtgxzpCXNC4KKTWv2HgGYCtJaqZIgZBYr3RwZw
	 VZreGMgffqVG20z+K2hUxGWeczlRv8ZVPxPeQii6aBFBNyZMBrDZoGiV71I6F4pVo3YXP
	 OlcaVM7jRdzYMiCTclFgQNG5q4kKJ4oZES12X/HF5NTUeWBokhc15krAIuBaaOHowCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
	b=gEptO4Z3WJRbfbnRVAUrH/IPOoCNKg4K/VP6bjZJ+iwNtTwKkxvLjjLI2BS0rLghXUlP
	 6cOR4Y7vgVJ55+7iex+3Oh6RVtyKxqYJpNL33svsghy+Tmg2XvqKczkyCGK6PbcMbTomf
	 SAQMxVJY7u9rflnDjUPvcBcj/gRQBUdTOpjzBPZXhFcjdp0wblcVcpTZhDuqZalamTCyF
	 Z8WiBytWeUsTbIzDK2Ee550KU8kylU6B60v3PNORcOHtIjd61kZCt0/UdGTwV/7dmSW6S
	 GAcgnyXcm/PVYXPZtDOmhX2HVDPGwlQ9NeJ8Xw5nBbLDxYUfL/Bt+7lIYV2jUfIaBOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i/2tnkCp";
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A45606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A45606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/2tnkCp
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-483a66818edso906382fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400227; x=1798005027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=i/2tnkCpX4mXxovUGI0BythQ8YYlcVhgzzfQE3Owp3VS99dfasP4N7YYxhiRbfCExH
         QkrQ/fNKl+Uf/JyFd1AdMqkCLEJ3ljZcWV+pq+LaDQntd4u8lkqsJUII0+lNn+uGbmn6
         vHjhbtjRSm8WtNowfeXbtgr9h85bmOYvWdGMnx5Tgp/8K5PVQx4DQiMl+hdHg5HvcdX5
         iwTRbCFsawuvvMmF5wcEOKWaiUYhOlAG1jQT+QccYUA99/6esHbe1ElWcnmZWbw8aw4W
         PeLZ+gtZJ9udFPBCQ2bjWwZZl/23/SmgOo6LkmDoG2D/o0D9iZccUSAVQefxZDy+MHKc
         V1TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400227; x=1798005027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=WyqU0siCT//HuLWE/fKv+yhZ9NQc6fYLkpLif8AWkrmydQiUBEhvDZtxRI86Er3js3
         X7fzZheqKPfjy8dGcVN7RGyRcclMoHg/adZZeSce7gjtYpd2oSDE9YXvMgfNWP6nDe23
         vpNz0MCFThUBQp6ISzfPT/PIAT9nDAiHP5HGfPYbzi1Cs/UyOGl24f+ZkOEzYSuT9I4S
         FpiaObPvvC7BLWGiMRIA1QKgAW3Whrn7eKlJY2Veuh6v2tkRfs4eBWkbBs7y2tZVbw8n
         jy9fYxU1FJazHJs3kjSzc1iP3WmN7r8lMoYiZyEf57q0xNU9y8ToKSXMOrLLlHV+5znN
         mC1Q==
X-Gm-Message-State: AB4q+uHKnCa1QCe43RMqKCO1ou/yABaIHawZ5TxGcLzaLER1ulWW+Myq
	1C37hyGU8o41m4CgTb+9boJRujjz9B5vPoNk2jIk6uegGZxkolctnLOM
X-Gm-Gg: AZFdTZdmiisogvpuna9HYkxX/hOQm60hTFSgkyz8AoS1oBhJHsPBdJZInFqLv8Hg/3p
	XV609KGTEPbFwOUPyVmm2u/ttecVCBm84NEMHSPbeaS47GAj7B2kjoK/f8ViqKWPbjFhsw1L5Y3
	v29dW9zF3Y+XG+mjw2viAgn+oxaj0L2b7YXLvhRG6FmDPikHrw7ybXAK08E8xRA7LJPDHc47KFk
	Ac274MCKqpzNkCfV62efIxdFGzAAqrvItoHYEQ6TlHHeS4ueTSLBva7jwFPgT15APd2K4HilanW
	tu8+M5Y+VqsSv9qcBKDp8CJaNU6RXI+nSLJCZ/tKLBM7Xg8GolvZwpcSLmUtEksfbJBZ52RCbF1
	v140jUF46MEWmXsF83LRnYyTwaAptGeg/yh2e8ybFWC4Smau9qc4s2ssvjdkKa+soCULchbjd1F
	doLq9dUFXvIK+GCW8nluur6lA88+zm6uzq89ZYUSrRbv6PL1pm7rc81Kqdp807wMjl5LM2/G+p0
	S5ZsvlmUuIV+Ww/9u3mRfXVMQRK1NASk6BmrbCgpAUEb1u1r0yQf/pgHktrFVmnAe31kRIYvHhh
	bSqSjfs+yo2E0w5I1gvnmZ030WM4W/+C6L6JutVHEMfGwtJrpg4UtgH3gKkkqlImHqLi24wHpob
	1FgueBQABt0q2HfOTPkN3dPgoc+vDDzA+KKX9DVXxIU23JneGEN05s/yxvkuVO2gqQmoIaa2l/c
	6VnjfKh0/P37q1ktJnlLyWU3NtTnDCrct2XbOcYiGThewJcOmaT5ZI8HlocPZR49kuT3gEDrEdI
	9g=
X-Received: by 2002:a05:6870:d40c:b0:4a7:4a7a:1e27 with SMTP id 586e51a60fabf-509288cd091mr1431151fac.48.1797400227084;
        Tue, 15 Dec 2026 21:50:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:13 -0700
Subject: [PATCH v17 4/9] serial: 8250_omap: quiesce DMA IRQ handling before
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-4-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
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
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A pending UART interrupt can restart RX DMA after the final flush or
restore TIMEOUT_BEHAVE after shutdown has cleared EFR2. Draining the IRQ
before releasing DMA resources does not undo those register writes.

Check the existing DMA shutdown gate under the port lock in the IRQ
handler so a queued interrupt cannot restart receive processing after
the final flush.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 818524da0d7c..6bc147769682 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -789,8 +789,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	flush_work(&priv->qos_work);
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
@@ -804,8 +802,12 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
+
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
@@ -1302,6 +1304,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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

