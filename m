Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383560;
	b=HqK4rfzW/9Dlqdx0onSGS6ZPLJecyNp499aZ2MSwGhq7cs2hCZ4MpyBJT4yVMD+V5FdE
	 fNaXc9d2EIwd4LBESX4373g3dwFYUKk5/hL+scr42LWLJwj1kkA2YseMckL5/plHJUE2U
	 E/LmPCFVAjfQDlmaRS5NTS+DLGMwQaAhPjZYdRJQDvJm2odecAyIC5rost8Ox9cPVLyL0
	 WnAW7egPd/45H76k2TdSNYEh8kbxfjtMlCX5GgNjsqQTGEwsGAhp9sALA3hK/Zzh2rCh2
	 zq85WA93W3iDcn5S5kwzmBjyoYAuapWuRsK20Ha5nkxcGqfg0wK6ebEffKSmKCc+OvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
	b=UnrIYzv2I3nmzaqaWggtPNqF86t9wyaH+vbAFVN9TBOsg6OuEUsfRyoURsA6/J/xZENF
	 nNpQJnRkuyX92rdO65lu8BmQBBRNjeKTsrqYAo6mD8afmlGzpTyeoreiAmJIOgI77zlqI
	 s+0FOShar/1RMcPgJGE4bMiGwOBRnoiOrwrJl7l+T+Cm0Lx657ESuHtVDyrsfV0/YgWP+
	 MDds9jUKFz+EkM+hbB3wpFf9j+Eaf8OxOt1x8J1nXtaJc704MWPRKGVw5zuKns7HkufFe
	 3UiWzOClY2DDOS4kUU3LznftHyQnJT+Vc5m3ULmwdkJaEkBpqVkM5IpXm2PWltaYPiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmwudKIv;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0037A606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0037A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmwudKIv
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-483c607ccb4so761865fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383559; x=1797988359; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=kmwudKIvXZu6BCX21sAvRv/JkaCU12L7CZh370ghDe7l41RugUNCbCR7+ej6Odpv4/
         IuRARFblSQtOP90J+pq4GcbXKXjl449ZfadVo8gpdObm9ilt1KbXwc63RWQAtrv1ILlU
         w4EwdRj3zmEWYFoMzeyRO2jfwlv4NtfIfDXGCSGnmOVMoUzAYUrrVyD0nM6bjsUifv38
         qqLRlqAktjy7zMxRNFXbQ1kEwMcguYOv91ymXWPoeLaXV+DuEPofxTX7HjYNY61CL1gg
         hlM062OtoT2K6GQXRa4BO2nJb39Ri2EancNZRA+noM7ZBbZsZ0DZKjjyUh+GJssjIAIy
         918g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383559; x=1797988359;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=2EquH3tI8SceNztNyblOrBRQAFW+aaapRB4y7xytixlfiBQ8/ImZsCjORcryn09yIz
         6qyqlHtTWLL0SNE/Kh431a9qsDD3RqZaHpS16SFk+yaOFisoRe5PaDJs7zM1HblIOcpt
         pzobTc3Ck4Fxy/pQda+VDa8qdc9HUkDGH1PHnd7byGFv7jvaMmDlvELCREeDXsRMyhJK
         Eq84LXIkkhaoWyE+lUcBZgSjr9wQTqFxfxLEZkx+ZDcPt2FhlQPqicBJb+negyF0T9WJ
         3wFsgevWuHRCctVKPUIIXUSPWMFpJ9bF/yX3jXPwd2p6z3dm52Q+hkFI3/NJSwNRX2Qm
         WI7Q==
X-Forwarded-Encrypted: i=1; AL+hErEnwhZioAJLxkRO6/OnfOSU4f7mtcPm8hlJghD9ETGKdJHGZHDEVJ3aK4tJzptIaFtLRLHhQ3eFTGRGW7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/LS5B5jJoCVid9loN7DdJspsc+d2MGrRm93DV22j3BuWjpDJf
	LJksTNEoyIQJa4xB7iFm+kPyYMlCnL52WGQgSktg+3xzWb7MzjmpUpp5
X-Gm-Gg: AZFdTZeHdwte7zK2zA04tkQhlPQBG4Ajbj8B/2A61i2V/ayrYyWqnEXz+PLqVfPfsLm
	8tCCRfV8SNIv378XLSf5HKjlWXsWnIfMm3iB/p5MUn0rA7msPvpgQHA/c390aNiHOLHT5HxZ5rw
	F8c2tuBq/W6miEDl0yLMa2urRAUsU5yPXG3ykg0v5WPkuNCVsXfCk9aUXWMxl0/VSwoEQgom2t/
	TZJ8d+WXRhRv5PKtuBoWDcknimLNWqjOHhapawr1n//y0Tjcz9srf7LkILUvI2uO6WBKXJKqIs4
	T/W9aeKZxE+FL0h2y0+OfWcqAUAhyXDyyI4I4bMfv17EWVu4pjDHiN7YYrpyNSATMgM/yx5uwKb
	OM0FbexYoiZo+jRfwx02CoBi8HUAtMJqPya1TnnliM88Ojvaebg/Yy9r/BDXUe3oPRtBhq85jZW
	Qk1nRzHnBbbK+jsKaC9DqHkWa+iO8dBi8oBs1MW+ODwLbV6+e8wAxnvab4/4muRKTze1v8Hjq7e
	1cXXB44NP2M2+guwVu6cqoGKtdOwefLF6LPTRIOED+W8J2Owzd3APYLVUuH5/hl0+np5nyQi6nF
	WEeB71ljpi2lMOCnTYuM6UsQCt57nSovIRv+u2eKhy+1By2oWfLDd0NyKewpXS/RcPrCA2xGbBW
	3r7wJuUPZrbY/AOnM+34Jt7BZ4+SRa8FcTmKiW+0qNwAsGUU17Fmp0YKvyQGdifyxTtiwIQpfD3
	tYG8OMnkjqDbewHGfdyYnnG4XzVoisSm8CN2NMQei52dNV/diWM0ZhXN4e3oJKty1HrXoS3QXL2
	0g=
X-Received: by 2002:a05:6871:c301:b0:475:e2e9:4f4b with SMTP id 586e51a60fabf-5092264dfb0mr848783fac.25.1797383558931;
        Tue, 15 Dec 2026 17:12:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:18 -0700
Subject: [PATCH v4 07/20] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-7-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

