Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720115;
	b=mP2E9vGdO3XGVrhBCKkoEOmv4zvzeP1LMARVAyvgVRBm6rjYQiIECcCm0VcK6hXr4MFK
	 xqfFb0sF4p2cgRyWtY18rLl5MEOPj6km2P7iAYJotRfRycU0oyaFJ/u9MCGqSGZ0NyICt
	 ASudXCMbG+zUAV/Sqa9ySj3MjOlMmU8BJpI960mcCop17i4wIeFt6EqIZKpfFMqmcy1RK
	 pb0TUFvkqkYpgIfupsNbh2vQyOsGjm3akyU8T0n9vMm5f2qpUM41Fmv75kyA0Jgkqf81z
	 alfU+f+Z4Zxz0cKjKC/Vn0HU/WnL11wmpdB+d71/rhd0WfIXH+2ErF05zhbFebkih/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
	b=N2Ii09C/kPiSks3MJqdLW3DIDaBHob+3HCPycvpViB2YTQ4J9i3NI4XK/HVUFp9rJLSx
	 v201hdkojb7sVj7Vazf2fZA5Ao7TmHdFgkzPDP3804kylui0gLnr3KF/Z1f1hChKTMYIB
	 EiUzwoG2q5dcNQJ0veAAyrrvSmMGknkSfW820cPU8LWGhAM5i2/2+uUNtBhoAM9iWYUyo
	 WstMooTTMTxcrEDOEq7jwnjPcXqax2k8DatlDrG4EjAD7qNlbHmU5sXmIMFSwYHzEmSuQ
	 KaRxqDgxUe5DgaTZ75BND+aKMAUqZwbpYISTcfIHe5xhcZC8sfSrXVGXyaPC9cP7BCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OeE7+Yf;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83572606A33D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83572606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OeE7+Yf
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-866146dc791so1193500a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720114; x=1798324914; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=0OeE7+YfRGwy9dzSOEi+PQ/tYUfuIq8CWewIU9Y3AAxcxwIdv6mXvcG1r07W6/hKqJ
         etOPQWVLUJQgHsI7Efji3i6D/fHb47RdNrPnhfF/BLGDQRikhxCE2DpuDxXrfY4HZDBw
         XjgCnT5PgtR2nWz3Wf1+d8CsCx+KubCbpxs0vFgpzmB3Dg1QuZ3JVnupMGM2/6xCEbj3
         hEMoJoPrdKKi/XIhE1cUd/UtrruFc6R/esVM9pqUAiuTK+nvnEAq9Xcmt3yovrO8JVDO
         sMKa1a/L/OMdt2S6J4XZx6+j0Uh+20pzZaJLy/WVxoIVjpDHc0JN4FX7cGX4JoUZFqE2
         y3zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720114; x=1798324914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=esC06e8/MwuNMQoggxTret9GXCWiaPxsDzhZApFGXGPeEQaUIcCFITOXk9PfpHxIIf
         xhB4xlGbyuw46YzTqMjVChWlcRSdUZMh47kcEz00epbMVCahPqVgiE5/qZWI4GQJ1sAx
         T+Fo4qGq3bk8SJzycTYaYjQQJgIDT4sDuR/MSyZDDnGuOIfrScJ+61KHiCn+mVV9zNJz
         73tnyMFH1S9NGHYJms/r29sf8hU80zcX1xy3U214Lg+FpstQUKIgYG+ZdOzZ1QnTK8sq
         LBojKKSnR+ZJp1r8XF7nRVLA7KL9Fw9k5Kvkbh2xRtwQD2HCGm9VBv8bN180caURWC2E
         YIBA==
X-Forwarded-Encrypted: i=1; AL+hErEk+rN1f5SIp27arTEKK1Qx6AEIZ40IYFU3HsOUA78nlEWspXIh1A/rszlh+cV6G16hJxWEabFbbWpRde4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRslOTZjINwhYbvTW4/QAnibR5n3twKoYBAKxhMG51qHqhmMvj
	aT+o9/El7N+yIb22/Mnw5pJCBr0s5tbSEnWzWOmnuuDK4sXyTC7mA4qG
X-Gm-Gg: AZFdTZdHNEnAsrbfvdv/dAeVkK2Cdk6vq9L+4PMvPWxwnUOZkZPdeACz2ct2dFZsuCn
	aDJ9wKp0lHJPtTC8vHPG2Q7NqW8+n7THohK00zG4hldgk/Gmnpn+6OQHJOO2gib2SCK/jL97qvd
	oK9yEGDdl1wFkMkxeeRa5OasYl5ETivoqbTBezyUyq/CutbMY3aYHVCSTS3mfF6GNBlmWETveeU
	pf4phipbfH4ImDCmTvej6gRTeR36BRROsT8FiLTBl9L7Za1Gmy7ZuMo5hUnCTV/OAWJCs/c82Il
	sVRIbCsVvMvm14RGvrHXVxRS2PYXfzNIAo8OaA12bgXmzzV2dzaIi6dEcYiUmye1rEIFbVDyRLp
	+C1nJXt2/CLS5pea6dhy91bfDt+BUdNW5//JBSloIzevZMC+PXe9nnYVm0B9vAIgJR5YwOglNwa
	xtR9md0v73q9IzXG8kGsf4YEV7arIBbFH/syJtJ4MqLseXQOFJplG8b/Wf9kJxZ8UGjkDpc7dKK
	r3YjHm/itsi6KdZ2ZqqFeFQ0TqjkD0hYwxWGbB6QUrAv8hHJlE6vIap1QABh85WMr4O0rnNER7r
	3LOTwZ9IfXI+cw+gvYiJiHp50DMOCjre436py0LYBJ/OYrTpGAPtJF6ZC7q2i2wC7MAxzbDWKpW
	0k27FFBlqaaxFz12sfb1U8HYQG7imSI3/645/NSpTRmZ+dwAEv7RxmQgNSF8hnISbZiqXp+DH3l
	bFl7CHTK5hoUXUgVw+oNYgUEwskBrc9AZtweZvuqtTg3n8a0P8qLz+wIHwigH+zc4oiAs2N+dZb
	w4W
X-Received: by 2002:a05:6808:c12c:b0:4ea:935e:43d6 with SMTP id 5614622812f47-584cda88588mr3130273b6e.45.1797720114501;
        Sat, 19 Dec 2026 14:41:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:38 -0700
Subject: [PATCH v5 07/25] serial: xilinx_uartps: Do not reset FIFOs after
 an unprepared clock change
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-7-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-serial@vger.kernel.org
X-Mailer: b4 0.17-dev

A veto before the UART disables TX and RX still delivers ABORT to its
notifier. Resetting the FIFOs then can discard queued characters even
though neither the port nor its clock changed.

Record the change after checking the baud rate, and only reset for an
abort that matches it. A provider reparent still updates the divisors,
but does not restart I/O disabled for an enclosing clock change.

Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Soren Brinkmann <soren.brinkmann@xilinx.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-serial@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/xilinx_uartps.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/tty/serial/xilinx_uartps.c b/drivers/tty/serial/xilinx_uartps.c
index e8c4b1fa7658..723f38d2e6ce 100644
--- a/drivers/tty/serial/xilinx_uartps.c
+++ b/drivers/tty/serial/xilinx_uartps.c
@@ -191,6 +191,7 @@ MODULE_PARM_DESC(rx_timeout, "Rx timeout, 1-255");
  * @pclk:		APB clock
  * @baud:		Current baud rate
  * @clk_rate_change_nb:	Notifier block for clock changes
+ * @clk_guard:		Clock change for which TX and RX were disabled
  * @quirks:		Flags for RXBS support.
  * @cts_override:	Modem control state override
  * @gpiod_rts:		Pointer to the gpio descriptor
@@ -204,6 +205,7 @@ struct cdns_uart {
 	struct clk		*pclk;
 	unsigned int		baud;
 	struct notifier_block	clk_rate_change_nb;
+	struct clk_notifier_guard clk_guard;
 	u32			quirks;
 	bool cts_override;
 	struct gpio_desc	*gpiod_rts;
@@ -608,6 +610,12 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 	struct cdns_uart *cdns_uart = to_cdns_uart(nb);
 	unsigned long flags;
 
+	if (event == ABORT_RATE_CHANGE &&
+	    !clk_notifier_complete(&cdns_uart->clk_guard, ndata))
+		return NOTIFY_DONE;
+	if (event == POST_RATE_CHANGE)
+		clk_notifier_complete(&cdns_uart->clk_guard, ndata);
+
 	port = cdns_uart->port;
 	if (port->suspended)
 		return NOTIFY_OK;
@@ -628,6 +636,9 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 			return NOTIFY_BAD;
 		}
 
+		if (!clk_notifier_prepare(&cdns_uart->clk_guard, ndata))
+			return NOTIFY_BAD;
+
 		uart_port_lock_irqsave(cdns_uart->port, &flags);
 
 		/* Disable the TX and RX to set baud rate */
@@ -652,6 +663,11 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 
 		cdns_uart->baud = cdns_uart_set_baud_rate(cdns_uart->port,
 				cdns_uart->baud);
+		/* A provider reparent must not restart an enclosing change's I/O. */
+		if (clk_notifier_is_prepared(&cdns_uart->clk_guard, ndata)) {
+			uart_port_unlock_irqrestore(cdns_uart->port, flags);
+			return NOTIFY_OK;
+		}
 		fallthrough;
 	case ABORT_RATE_CHANGE:
 		if (!locked)

-- 
2.53.0

