Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214658;
	b=DRI/mMiMxHXi62FXlqw9Y5guBeRoa/zVEX6hP2V9edL9wicnO7hexc5J6Xo9P11hkKe5
	 tVdSQ3Rz8l8V2Oc4cUIwkBZQdI/daKmLHz1dWDWmVbpvsYqaZLl2LfAOv9+ksTH8rw/Im
	 R8j4j4RqGseQ/yCbmjuiMUsXH4lCg7uVnZ/epFs5wXNUS6c62Od5g3Zu76rXTsFNS8J4W
	 4B6PVb7Nlpz51tiTh+iI+ImWJ+owz4xalDwl1ozyail0aS0gXcinX1bnqtJH6CcN4mdYc
	 4DveQJR+Wy3RgwVx1VqTNExF16a+db3zM+1ClmL83H1BE54zq6HajMtXL2j27ajU7pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
	b=ts9vM0oFotvXCQg+fQGVft4oaw4eWIUb/J1/6GwM4+McGc5XgUJffG4JeI8H+SzsSpOC
	 auSUhdZ4Bp2PrFaz5JaeJJmB1lQbp7fKygdMphG1zYCT3vlBFMzTw2V7a/LZxnEMHyxkr
	 YE4vC8qnsumtLgR5CdW+ts/ungZge4/YK7eAPSnrqx9GxrR/tzVGCsMoCXiHla2BI/smz
	 apaEw8Ic5V3rKNpw+JKUb5KonOdNmNrXE3jz6zUSb0K9tE8E1XjAVv3Zt1lN6Qp1hbPrF
	 B9J06eUIBRZSrC1ov5/Ns84U2QcyhR0QBY7/blOjBFSZqpjLmNdDKENg4rKFpKmU0Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ra/smbTR";
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4B9606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4B9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ra/smbTR
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4b28d9537bcso1825413b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214657; x=1797819457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=Ra/smbTRVSdwuH5wzqLOunLbaN16bldE8CmbDUFohebbZWEOzDYZHUcC9c5dTc32l0
         cycWLw4y00mzz6+83I7a7GLf3pWJfw7yc1in8VS0X1aSh/nG+BPwzB5rxkfJ1QjaHtXx
         byxmopOsv0xxOPUqVCLLK7N3/9D0SdJpnRML+TiZ1Qi3MFk99KkAObwiHTAkSCMrUkn8
         a0chcJ6q6pVwE3eP9sGGipvFce+oE3S31VbEw/b+D6RmGUmkD9U53HZRY5jUwmi93MBm
         YgzM0ASp3l8Gjs3pPKInm06/A/7FyN72hsUdlEAxkZ3Lh2AzI7e+rGEb3RMzO5T/Eg6S
         tuoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214657; x=1797819457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=u/bnhg1W5bY3d7zpBcoRjTT8RedSSG54TMOnbgYrbI5txGG07ZHcvUKZmvZzS0QwKg
         xRnuhNUjBsax4cRJ0bHksSv156UBXVGwPylqHCfvVUlJuK70nKs4CIl9ZR0Yuo/pmWH4
         jo0Y4+00oS+JZWJhVb3oCmFSIAJtusG90Px5HmvJZc22X0rzl2lZYYer4BbM7eiAdbs5
         ZFvof0xUKxpeaSVL3wfiv8RYD4DFEJdDml50B24/XADb2zHoH3rz4boKeYON+RwkcC8f
         keZ6S4YMB/2i5nrpEsYnhoimPSom6vRrYMsG+GBYNvY30WgWX2BxMd+V6STBARwMMl38
         HeMA==
X-Forwarded-Encrypted: i=1; AL+hErG5XtVvpe0VIFlHIvqFTmsq1r/8GXBHFpiJUgISuDkTjXNTJRKGRVI4zERVLO0VpVdtHEgKIjKJG/On2VM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+M4/hAjXdn7JJQsiZboeUJWhtsWWKYaYrQpqrjyxm48Z3ObIp
	g7X13hbj6kxzM1jFXqneiF6Yxap6aVSn+D/R7a9elH/ZJwQvqFimNYyF
X-Gm-Gg: AZFdTZdX4OgR3f+f7nagk2cZkp1+EF1bJB+Ttiq75/zOMgdLiC94HD31KC/tvXSs9WK
	Xvarx5l03VmaAlte/mKdbKTJ/qjm3kVRnSLuMZlenL88V+YXXz2dFSGtiOF4xc/2sMC+HGNfDFI
	KuzhN7K6oXrQK5a8+yinUVzuQMsYto/qxDzPrZjNNKAEvRdm2YrP9SsReboEIY1Cayb9hA4dDgU
	kNHF8ZdRkch3QZKKaUMbCpKDoS61HyHOb6QFtrXxW/DsLzS0+2rcrf9/DxwDdEbP/S/ds6JMze/
	QkqK5CpLC//g/lKZvYX3J4kzchJE2UuVi5SYDYuTc0VTlHO+ppwDRmRgzTDoHyxxt6ejeH3xcG3
	+q/z0BZDum7lBz9rsimcBjx5mAxiswU2rcXvEeL9H5vXNa0K8IPesWoqd+XuMIyGX3PwTi8jI5J
	LDWthkkwOQ+6T7Um/v0hYb27YtrEGnvpvb8V5QaWDy8BKOFM6JeGCIjnErOoQBaHRYAgJklZH9u
	TlNCF805SSiv3NDZifgR7ecl4hGPvTAsn04sKs/+vhCCbK9Uqf4cimGrq8bdFviYAK6xll9UJL1
	SvnUDe3NG0rVYP829+/ozDtXU3zf/wauZtYQC8t26z/7e3QT6PWF0OY1KrBXPx76w5wlH4pbhQi
	F5r87FmwbHmhExOBy/Z19zJoasAJWrQ9HTnPbgxYDB3zYCXrP4jaIx88OQFfT4vd61YcfKqimxT
	55zX+XIrTKg6ys5iNJI6gMRfMRBEFJjviH+gzAHy4el8cv14Fs5XuWxQdUd5e/wxgF7nQJPy7YC
	F0=
X-Received: by 2002:a05:6808:660e:b0:56a:dc07:f21a with SMTP id 5614622812f47-57fe1d85469mr6550155b6e.30.1797214656733;
        Sun, 13 Dec 2026 18:17:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:06 -0700
Subject: [PATCH v3 07/19] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-7-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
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

