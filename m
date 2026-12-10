Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894639;
	b=0kt9ders72i6E6LH60LoLfzmxosTS4f0jUCeEqrHBMGiVhNSCN+xdeDYqH9gkzdIEuLU
	 UD+s+QOGuQ0x4CaFqGStjtJ697vJMDjHBTtzZJDrMvMF7NYXH0JdBOnT+2U345QzDaqu2
	 jdivjsqqGzk9nHqfnAUXNCQyAAj3IzEPqrOlIIMYdx2i2kwsMNI8BQQv3a6knF0BvZkD/
	 c2eYByAhDZLBDw8mCp0Ct1/8ZvkLza7RUXSGwqIjLFkCTT3wh1D5eKJLx4yzu4pwAu6EM
	 C5CYp6w0WgW2LGwXQtAQ0VCWDWWsreDhdFUFj6A6XdvzTcB8vNHuRowI+8vOiRIdasA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=C+yA1xc79K64Iu8Mjf0JA3NyUdz7xtrTW/xPFhqYemo=;
	b=4rDNDrcVfegG4bOtWOCUnblxn4hiyRV6OgCW3EfUoQi5vjrqNZKEtkUsQHZGmss+UayN
	 Slc2ERdI56tzfl4599jwXpCndunzdeSNFC6FnErvPom3O//rRNMQ7dsjJ2fAbOCtjlyov
	 LQD6oVGzZXnbuJKaqUsJ2cvwan4NfOvh+9I+UhpAvqdbKZYpDlP6H3pA2zUOy/ULCWzY9
	 lSLmAfiGB6rNJR52gPjIxVeIoek6fP73W0PDPhWZUchIJtCnmLZ3SFwGWCXgfvev5Xp4E
	 X6DkzIzrAcKmdCWWjkmSnIVu3+yaJ85ss+Ww8aVIkYUQP/+06Vc90ohiu9P1TCcz2gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dwcc0UG/";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F86606A6BD
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F86606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwcc0UG/
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-70b875f6f13so1916230eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894637; x=1797499437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+yA1xc79K64Iu8Mjf0JA3NyUdz7xtrTW/xPFhqYemo=;
        b=dwcc0UG/h6t2mjEsCCDsLeGhH2R8p5wzX/VVxcC6F4LLzNGV6HZViyr4SFUQlMnc65
         +9ZjiW6eMv9GZ5t2+TzbEA9kbiJOnRHcqquK4uv3Skce4dd34pFqWqCKYh2Ip2z1fWhH
         VWAvWgUX3qEv1IvErSXu60yKDHfiZ/mjdxDnj7IyS/LF8CIP7egx6EXaIVoYKZ/afmL+
         EcqRwKdEq+jn+r24RU8CD8zltecaTGj7VSgNWU5CjbvUXf4Hq5lMXvIhtGNWxuV0ebgh
         UXQRGfIW4nvadPY89EVk9lzZQg3j4M96kTxSVjxEVu31Ecupsifg9gyxnKm/WYma9WCX
         4TBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894637; x=1797499437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+yA1xc79K64Iu8Mjf0JA3NyUdz7xtrTW/xPFhqYemo=;
        b=TvL1j80DpFVKrL2HK+wNAwzPygANtgX4tCAjf5SvmAr/WmJDlMKtKGI5f4Xf5d5JNC
         6dq9axK8ZP6TOiVfxDE1SlEzja6iOraYicV8aO6pg3tPkvAby5prIbFz7DWnLR+sZHZl
         BQQRgYqoF56ywDJ6gVOvMaP2dbUcZDBnFUz8R4uL0AfiCewj3CvXA1/QpP3g0Y3EJGEJ
         1xk+YLZ4/5k924NqqevOdJm/Icw1/ITBDDz0yk+BngDMt9p57jyBTqXMYFDfyvAGR9F7
         yNgQPnPRKn7O902/wizbmT6TnlbDEZI8+DYC+NE+CwnR3kZqyvLiiUeq3rWsRp3yGbxx
         v+MQ==
X-Gm-Message-State: APuU4Z9tO97Cxw6Sxv0lMt54jb+IgElm7H6aeVoeYIb9HYVqLDBDCCe2
	g1ns5oUKQfO9pvmvyiHeMvde6kKtZcK0wasHjSPi9/JhYID/mXDqVBZ6
X-Gm-Gg: AZFdTZeLky6lh4MWhcYaR0aZNH6HQYxym+d8k7S4QkxKCa2Oi85P/zBF7PKeKyDhNqT
	Qhp9etZj5fAy5TL8nzJjsAC4/GJw5atJm6M1medUG3lNTjRUJBOqqt4stzhFnc1gG9htk5aEDzf
	dunAgfLLy5q6bj85TYf5kd7EWYQ3CNIsISAI3tbP1XwMdHL1SqSVq5hNc++Rhj34itOFLZe39lz
	bqmXvnPRMqUr4lEUQ4ADIsWCeLNVvEBcllYIpOCSHofKFwfDklknWsAReNO37ggIDfzSt71MtGd
	kBJtvy+TJKRqGoSPsGwaBkBoNJln2ZRB0ceEmDoOhCR5Kaz1L3/BCMSPwqrKatVn/hti38I1tPr
	TJfh+vT/uGKfhx54fUvj2xysBhRuXtP+WbtsOujiq48JuYX+L4LiS7AYA1vaNqDzWqrFHyODrd0
	TmbXGeOPCurgGUMt+K/m0sKv7q89tnQzO73S4/3hu9rVwgruGI1SWOuzMH/WHOSWbXskgy3SJMh
	JN3PAPjcIpKKRLfYyvgZsvqnNuJOeru1ijIxdQTOWgxWMzJu78ccZ6rFTLJOZCBe0y8VqJ7U79Q
	c19JHIG8hYlCo9CQPz5SbY/IiWvGb3PE6mLoVmtfxEfBmqSwLlyi8h2MB7zw9wWOwCH+tt3xPdk
	L50CWU7IdFKWG2zsbnrdRoLKWUdL8VDpPFvTqU7E3YctFWoYU2CUR6CUxc7t2IEf7t5TimLfAX1
	3C1K95Nk5uXakCNxSz5xzE7AgwlIQsMU9kiZoWmxxM9CXQlFaxLkWWfeMslyUQ1hA7dHU83Gjcg
	yrPV5zpaQW4Jv4o5Tuui8Ur
X-Received: by 2002:a05:6820:859a:10b0:71b:3f51:48 with SMTP id 006d021491bc7-71c2954dc63mr3168341eaf.3.1796894637025;
        Thu, 10 Dec 2026 01:23:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:05 -0700
Subject: [PATCH v11 06/11] serial: 8250_dw: derive RX trigger thresholds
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-6-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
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

Serialize FCR updates with termios and the port lock, acquire a runtime PM
reference before accessing the device, and propagate resume errors without
changing the shadow or hardware. Update only the trigger field so changing
the threshold preserves the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 12 ++---
 drivers/tty/serial/8250/8250_dwlib.c | 87 ++++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |  2 +
 3 files changed, 96 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a20adb38e046..8ff10063c7ca 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -801,15 +801,17 @@ static int dw8250_probe(struct platform_device *pdev)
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
index 4a06dec6e263..6cfb7674ac11 100644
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
@@ -208,11 +217,85 @@ static const struct serial_rs485 dw8250_rs485_supported = {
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
+static int dw8250_get_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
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
+		return dev_err_probe(p->dev, -EINVAL,
+				     "invalid FIFO size %u\n", p->fifosize);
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
@@ -258,6 +341,10 @@ int dw8250_setup_port(struct uart_port *p)
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = DW_UART_CPR_FIFO_SIZE(reg);
 		up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT;
+
+		ret = dw8250_setup_rxtrig(p);
+		if (ret)
+			return ret;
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

