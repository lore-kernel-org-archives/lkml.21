Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533927;
	b=wTAutMu91lEu7ZCT+/ccd8R6DolTRm0aiKzrijwVDm/XmGL6PYok0vPGas1s+Phy+9Pd
	 dZK0Dd4ByW1YZRxd7IGCLtnJyad5/VNDVv0Xgsq/83umHggsQJUWDemBrmEwcLSDXU+8E
	 SQiH+/bWXgXzSiJSdP+DAMxJzDpVXK/Pm7oksmzBJmCnbLqsNO/+vRQF82xy0np8QXJYM
	 zgTUG5Qo3gpuO6HUpi8d9KZm9FcjNLFPJv5wEqncivVqBJM+7Iub0s4LHlq1Rz4RXqrYM
	 cet8x7/f+dHvoNR1vyP7vO9J4Qpsti0gOiGQBjX02US8LESyFhmGKTkUsrt0gylopjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KeH1ECQR9PjyhDtL6tYDz7sszElBiM3anMzkrtu6g+s=;
	b=Ts1x5qu1Fb/i3zGYilIF7fo8kZMXXA5zbqLR6qYjncwA4Vhm86dGTSNTdkw6c3WzwDeH
	 KEaawLLj4QLOC9VmqwlQRzozF0kpvCbhRcH5Rm1otsz0IEf8x/jr3jSQZDJt82VUzq6Yb
	 z4qsvHqYFOvBm+fnNTluWel6Tv/FefVa2LETJ1DfREuDkKdyEzT5lyhl2EL2hIZA0879V
	 UrrAAC9hUEk2pVLnBqKP6xn3iELTl0Dy5QUpSGJrTKsPWRDDypjDAbyfqTcu8wZAXMUeB
	 KJjIzWndBnixvJTXXyvEogHj/aJq7kSwFLFQwxvTHK0DEu+BfPLTuMAsk1IqkJAcwig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE6JaWTU;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D377760A2600
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D377760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE6JaWTU
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8629ef8613aso400878a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533926; x=1798138726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KeH1ECQR9PjyhDtL6tYDz7sszElBiM3anMzkrtu6g+s=;
        b=iE6JaWTUZwsPVYw3ABi1K4N59guFhPi+dmeubJEA8YQxO/o2YsdtWR88oBEw4fSSaq
         MzGtrNdReDPrrRNA7gQkCUfR5rovbCvXLX4JiNw7QOzTYTZXN8GRDHQjIdjrGv4VY5e7
         u/gxCnjDCsEQmNggHTkHT4qOFjygXgu1ixrQPd3x9XubksvfIK27vC08ubtf8MQzl2D/
         YfhXPDtDhND55Yja2GQmlyksicE/6+EQ7DpYNG0yp3oC5TsnIxdW2iaTlwCCBlI+XN9A
         yayrL62olYjdo6rZ//4z6lNTGrV4PaCb9XSNg2Ez6uxqRC8pAGZ7LBRNMuFXLrT5si+E
         e3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533926; x=1798138726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KeH1ECQR9PjyhDtL6tYDz7sszElBiM3anMzkrtu6g+s=;
        b=pBqBPidfPh8H9bQdEJLnG5O30aDrn5ia9HHWADMYFqTGHtVY0wWMhF0W1M+SVDgLJa
         10RthiKcRyQ16/DtG23CMw1A0lcvW+kp3hOFDX7fI9CxLxF1IxP12/wMvWvsfA2qH9sG
         WpEjEqE/jubrLM+fCzr6nrMJbzP8rH64iqVD8RjCWFMH5KBbLQ2iITO/qMZyrMRrJctK
         KI8zD86DaFj/T1Q5SZ2nIiJqMLKhQFduWiPGt8yOTG2vRlABBdq0so12UVFZEHpju+02
         p5erl+VeDjWw8Z5FisnQY1PhJ6aLlk9lwSnMfF2dhcAjd/DB9Zl0sucsU+vjzipSCMJl
         p7jw==
X-Forwarded-Encrypted: i=1; AL+hErHWYqEntZ3R0lBp67VO7UXpzCkY7P4uHUTkm1SiQRNPuzUbevhxsRFCtNvYC3Fv+8reGeapEIdey1TDeT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFubWMbEXRRRSMJDxziUorB8d9ed+NxzUCJBraXqBnYLEIxadGy
	Cl3k0mHL6GuupuzT53u2pMoc1R3X/Z+GrYeJVVfJqvV2P7vWr+xo6PVD
X-Gm-Gg: AZFdTZd4bAd0UHR42dWDNg9g13umHz/sg7al3ZJljYZZNn0YTXRxuraA0Dw0ZkrV0j8
	NV5IhC0/UlYZaGcJGcXM/A110eB5k7w/m0/RE4DepmriufnItMtgAi2fW+6txFs0PbpmzM+xlLu
	iP6p1ZcEWkMC3+jIYA6nKREH0Kkl5FsfgUfkm5ZEM+mPpTuPLHVjX6JCyX4yuSxByOT0z9ktjun
	OUPwT85Ngpim6LwCDv1tncaz6b+ANQk1oL+n+Ghlbjc8/wn/MrEhVXc3pNoJa7VSO7kgjHLhLjc
	Vi96GnkBw1D1xlMN3ulFZlIQLy8JfmhHAymZ/7LK0SFFeq/WfFuJ4Kcz6FssBpecqCbHwTU06Cg
	cX6LJVtIFVbXVl7Pycf6ON/jXZOFP+tPffolOYPJafwXxX5HitXa37+kj6iwjzwy7Tqcl2II/zY
	dzLfyuqnzsVpwfUeX3bCLukxnnwQivGZYQsSuFJgINtRXGKqPEOfHfKIFKXMbP+ED0INIKZ69oy
	KRVgzLbzOsz4VIyXbGlvwtXI8M+nRbpqAwlJHLhBxXQswXlTtOEALOBuUN/iVjQ+KqXWa4o6frF
	gwNpBLwGC+T8ObOQT/ZXAA0TUAgEThFrl2A20/MbVzPEM1q63GU9THprTSiLxhRMGlMTMAJBJT8
	IMwsOGG3pQto6Vn53g+0liP7TvqXwg8Gs0vw58o1FLpFG5mfGY04V3+O0syTH5cpq5E0eq9ui7o
	UAK+V9zJQhL+SFPywG0uJl+f9wxpNG+4QfRiqxZwhunJuPp/k4C5B9Cew5/sjMsHPAezH4fnvSR
	Ok=
X-Received: by 2002:a05:6830:3488:b0:862:a48e:24d2 with SMTP id 46e09a7af769-866303f8ed5mr2153372a34.15.1797533925756;
        Thu, 17 Dec 2026 10:58:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:36 -0700
Subject: [PATCH v15 05/12] serial: 8250_dw: derive RX trigger thresholds
 from the FIFO depth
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-5-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

DW_apb_uart uses receive thresholds of one byte, one quarter full,
one half full and two bytes below full. The generic 16550A table describes
these encodings only for a 16-byte FIFO. For example, the half-full setting
on a 64-byte DW FIFO is reported as eight bytes instead of 32, and a sysfs
request for 32 bytes selects the 62-byte encoding.

Build a per-port threshold table from the discovered FIFO depth in dwlib
and install receive-trigger callbacks for CPR-described FIFOs, including
LPSS ports. Keep the setup helper available to integrations which obtain
the depth without probing the optional DW registers. Validate that each
threshold is positive and representable before constructing the table.

Serial core can reconfigure the port while rx_trig_bytes remains
visible. Take the tty-port mutex in both callbacks to serialize with
serial8250_config_port(), which resets the cached FCR without holding
the UART lock. Reject accesses if the port type is unknown or the
port no longer has a usable FIFO.

Keep the UART lock around FCR accesses to serialize with termios.
On writes, acquire a runtime PM reference before taking the UART lock
and propagate resume errors without changing the shadow or hardware.
Update only the trigger field to preserve the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    |  12 ++--
 drivers/tty/serial/8250/8250_dwlib.c | 109 +++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |   2 +
 3 files changed, 118 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index eba531b84802..4863aeb0298c 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -835,15 +835,17 @@ static int dw8250_probe(struct platform_device *pdev)
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	data->data.uport = serial8250_register_8250_port(up);
-	if (IS_ERR(data->data.uport))
-		return PTR_ERR(data->data.uport);
-
 	platform_set_drvdata(pdev, data);
 
+	/* Keep the port active while registration publishes its attributes. */
+	guard(pm_runtime_noresume)(dev);
 	pm_runtime_enable(dev);
 
-	return 0;
+	data->data.uport = serial8250_register_8250_port(up);
+	if (IS_ERR(data->data.uport))
+		pm_runtime_disable(dev);
+
+	return PTR_ERR_OR_ZERO(data->data.uport);
 }
 
 static void dw8250_remove(struct platform_device *pdev)
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index df95f4b70e79..2afe6c52ac19 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -1,18 +1,27 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Synopsys DesignWare 8250 library. */
 
+#include <linux/array_size.h>
 #include <linux/bitops.h>
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/math.h>
+#include <linux/mutex.h>
+#include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
 
 #include "8250_dwlib.h"
 
+/* DesignWare FIFO-relative receive thresholds */
+#define DW_UART_RXTRIG_QUARTER_DIV	4
+#define DW_UART_RXTRIG_HALF_DIV		2
+#define DW_UART_RXTRIG_FULL_MARGIN	2
+
 /*
  * divisor = div(I) + div(F)
  * "I" means integer, "F" means fractional
@@ -227,11 +236,107 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
+/* The trigger is the masked FCR receive trigger field, in register position */
+static unsigned int dw8250_rxtrig_bytes(struct uart_port *p, unsigned int trigger)
+{
+	switch (trigger) {
+	case UART_FCR_TRIGGER_1:
+		return 1;
+	case UART_FCR_TRIGGER_4:
+		return p->fifosize / DW_UART_RXTRIG_QUARTER_DIV;
+	case UART_FCR_TRIGGER_8:
+		return p->fifosize / DW_UART_RXTRIG_HALF_DIV;
+	default:
+		return p->fifosize - DW_UART_RXTRIG_FULL_MARGIN;
+	}
+}
+
+static int dw8250_check_rxtrig(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.state->port.mutex);
+
+	if (up->port.type == PORT_UNKNOWN)
+		return -EOPNOTSUPP;
+	if (!(up->capabilities & UART_CAP_FIFO) || up->port.fifosize <= 1)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int dw8250_get_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	guard(mutex)(&p->state->port.mutex);
+
+	ret = dw8250_check_rxtrig(up);
+	if (ret)
+		return ret;
+
+	guard(uart_port_lock_irqsave)(p);
+
+	return pd->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
+}
+
+static int dw8250_set_rxtrig(struct uart_port *p, u16 bytes)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int fcr, ret;
+
+	fcr = serial8250_bytes_to_fcr(pd->rxtrig_bytes, bytes);
+	if (fcr < 0)
+		return fcr;
+
+	guard(mutex)(&p->state->port.mutex);
+
+	ret = dw8250_check_rxtrig(up);
+	if (ret)
+		return ret;
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(p->dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	guard(uart_port_lock_irqsave)(p);
+
+	FIELD_MODIFY(UART_FCR_TRIGGER_MASK, &up->fcr, UART_FCR_R_TRIG_BITS(fcr));
+	/* Changing the trigger alone preserves the FIFO contents */
+	serial_port_out(p, UART_FCR, up->fcr);
+
+	return 0;
+}
+
+int dw8250_setup_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+
+	/* Each FIFO-relative threshold must be positive and fit in the table */
+	if (p->fifosize < DW_UART_RXTRIG_QUARTER_DIV ||
+	    p->fifosize - DW_UART_RXTRIG_FULL_MARGIN > U16_MAX)
+		return -EINVAL;
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(pd->rxtrig_bytes); i++) {
+		unsigned int trigger = FIELD_PREP(UART_FCR_TRIGGER_MASK, i);
+
+		pd->rxtrig_bytes[i] = dw8250_rxtrig_bytes(p, trigger);
+	}
+	p->get_rxtrig = dw8250_get_rxtrig;
+	p->set_rxtrig = dw8250_set_rxtrig;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(dw8250_setup_rxtrig, "SERIAL_8250");
+
 int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
 	u32 reg, old_dlf;
+	int ret;
 
 	pd->hw_rs485_support = dw8250_detect_rs485_hw(p);
 	if (pd->hw_rs485_support) {
@@ -277,6 +382,10 @@ int dw8250_setup_port(struct uart_port *p)
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = DW_UART_CPR_FIFO_SIZE(reg);
 		up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT;
+
+		ret = dw8250_setup_rxtrig(p);
+		if (ret)
+			return dev_err_probe(p->dev, ret, "invalid FIFO size %u\n", p->fifosize);
 	}
 
 	if (reg & DW_UART_CPR_AFCE_MODE)
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 4d32651956ab..b896dd9bebb7 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -86,6 +86,7 @@ struct dw8250_port_data {
 	struct uart_8250_dma	dma;
 
 	/* Hardware configuration */
+	u16			rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	u32			cpr_value;
 	u8			dlf_size;
 
@@ -100,6 +101,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
+int dw8250_setup_rxtrig(struct uart_port *p);
 int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)

-- 
2.53.0

