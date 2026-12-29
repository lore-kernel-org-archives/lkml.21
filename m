Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506104;
	b=K+BwobrKBvrdFd7gKHzNGCDXvMriNbZqUa/WCQgF9mzDi5h1LFs4jeRhKqEq5ZPDQeye
	 Niuhp/v0RP/EubH7Y2KyNlo5NMEcjno5RDgEyIVv9EFPlN32LfMT+e3zRqxheZb98066b
	 7BPCoqxw6nu6bDHBVbl//mBkRDQYV4KEcifYb4PbzCWoE8CU4jjQN2RpW0lYF2F6V5px6
	 /TAn+YCmVDuCgxODQ/gfDsD6HIXgEUCy9SubKGFWX8CdxgcZzb2mIgm5ucksiGqhYI+KL
	 sX2N+yXQOSy5PtNMgtJceOxdskHOO79SdmzJ9Xn/aO9BQeGXmnnZDATgiPu5eIoOM0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
	b=lIw9N9+Cu7wUfamjH32QBvws4Wa+WJCvcwvERm54YAY7n6M8RAwuREnV0biM88fo6EwH
	 REfMhTlae6maW+ukSGD7bvLouVeaG4xDHpsK0PwB7pkd+OEjxl6+Xu2Zf5klvF4y+lcmN
	 EF3+x+zhPgrzzVVdZfnMnxA1+DEXvraH5NIirDXPgqrKkL8GAU6ZrhDCUl4yha9GfZgJR
	 8XmUkixQEFCjVvQ0ibps2LwtjW8HdDleNd4mhB+afST4AyWc5eeMRRxCskJnCcfZRmDQG
	 0/naWVMcLkHNGeKuWmf1Fi8iu4eusFPeFS12Q3nZt5idXG641GTXfs6utrZWtbiG9mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzcFLxyI;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1FA606A692
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1FA606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzcFLxyI
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-734e9f2ab98so3558777eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506103; x=1799110903; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=WzcFLxyICQmOMADEP8y6E1wQo4YkdBQ8w13zb5oyQLsUbBr1v5Rql1XSca6oFr8iQS
         HkbRI5h3pcoaxwpbMgB5NCOX0qI1nsGWiqUfvg8p3lRXw7SMogqVVigKfJ3YZRXMFHit
         OAilAKwLkV8r99pkDUKxO5PW8wt3M6L6AhFNRh6n4+yIrrJ0bxNtfIH9dIuRv7FekOol
         HHKgkQCBorD413ZHuMunTRvepqlHViRNtvdJFvycBFAXnKtrI5+k16jr2AYKJca+aYAw
         qEy+mq3Ephpj90rEMFq2hDCkFyBYcgBLTjDUB5kdNjS7sd7qI3ZDTV7n9l3yZdzWiU0Q
         Xuyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506103; x=1799110903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=mwO5cIezotnf/9Qs+cUtBJbKVTQMMB8xhTSt5+cmtK+jF1sFYid2CATFnxiG4S43k7
         bV70K22Cd6dc6y9wC+EK/hiXQLz/nwIbc8dnJ/SxoUW0zzZs887HYH/V2xP2ivnykjz8
         toAHTh7G7848WlS8+tWfzkHu9Pi9pzdGa55RIN0GRIcfVgmPFcvMvhQb8wMsn3MQrk4f
         SySgtgUXW0X6g5pZixsUOwktpw9yVfRd8bZI/leSE5KZg7CFeoKarBrJhdH5Nt9kpO/Z
         38cWoeEQHrQvkZgLqsq3Wwhl3x0JkD5+DfYyrNT9St2j1IT0d5aGv+Jrfz4o1RT20ZOE
         tO5Q==
X-Forwarded-Encrypted: i=1; AL+hErFJvgf10TDSt8w1pw+4nMpo3g16OHY50ycGl3P3JfaIY3itALGF2clMKPUBgdLs6JCmXdaT9sNQsBAdBKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjqZmJobUTeCHXdyyDxa7bDjnXbySqt7hnwMCdnXgVznu6e+Ko
	KFo/kWCO9w7hu6sOfxt3Nt1xLf8mTsCViMaqk58rBcAuy5vXCma8MBWE
X-Gm-Gg: AZFdTZcjrxO7x8GT58UacwzjKVA9Edr3OJHFCrGPQ3k1tld0cbvTHdqWHDMV4zALDwJ
	hz5Q8mSSTlPldp/uq7jEe0vn9R4t3cRxnThBsHoESpMEO9deotUjmnQUoXmyCsCKdFzoDYPryoL
	ZNT9gPYLsgu6DYongW4/+nCgFvj5pY2q4VXtJdcOk4rOEyca2fvqfmWu/NeVhBwhIUdDup3PhTM
	CRK4+zEDY+AGP6SqQRl7lIwiu/wtWu4+sjUVO4dBvza150AxpU+VjEd1Btc1mEgoboY14NIuGFA
	nyKsN3ZU0JVbvJSfVrXx/ecCEp7VQ6G7vkcIxgZvb+SGun1vbdRY38Seaql1w5TCqjmV4dpvIOL
	p4gtqNXazXrlVMk8WSDdQrg7Y8MBey4tBxlyqkET3OxCKA+/O8roLANx6qbvoTWlv+BOOnALWvx
	NodEoD/Vtr3MJeVy8MzhbQCGPV1RCGZdWCalKCUoHcC/Fph04p5C7nXswkzmsMFu8vpJ7SCidhF
	CMJyANyi1nXg4X8h5GP0uX9wMp5k2YqksayzszK1Ifdv0NXpd1ZBIbCwb+Fl2bL5wQhGtt9zXfj
	MGoEFhcjTL8VvjHxchOub5MquMMZ0ydoWoj34n0ddR4NSpjQ5C6qsI2BowIZMbS06FlEORv9Cln
	s6pMqd279plIZ8b8+YPTZ+SqD7z7YgSBzpmoGCcAYd6YBfLWnJrbXewn+TDRgCVI1LtF+Fv9goN
	ODCHexzktmJT4d52O1LpQPnIRTxXa/fWoMDNyFC0ofJk0soJEjv3S9cKa3eO9nBfOSAa6YQ9ow6
	n1a
X-Received: by 2002:a4a:e914:0:b0:723:7b11:8f87 with SMTP id 006d021491bc7-73ac3e0ed9bmr17857497eaf.19.1798506103445;
        Mon, 28 Dec 2026 17:01:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:14 -0700
Subject: [PATCH v6 07/25] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-7-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-serial@vger.kernel.org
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

