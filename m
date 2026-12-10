Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894632;
	b=YWuS2Bzl1F1pPu6E4MkoK1Py0Py3LhWn1XBfiZzGNMUFW6SsrCps+hVcoVP/mtuGXPQO
	 mnYangCdQ2AENY2wn1q7klVIks0BBpTc13OvtnIvKXN90miEdEkmJyGNCZAL8vRcoK1Kp
	 pGKuRqAX0Rq+8hf5YwW4RBjC3Ym4sjwt44Lc5y+dYo0D3aZpeImWv+MoEwWUuhSd6gt7z
	 vsDxsKosetzzCkkNEqh65nPQCGZKIGus5ECQFZ+Mee+svvDPjFDYwxJ0tDU2bOjk+HGu7
	 WMtPHKi4v/6Ft5L2q3aTj8J/gyqZVfbBhZ4/UNtGd2xtxGAFXH1iKxkAtmeeTx3pLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=IdITgbHKdzTaDo+96//k2QRH7UWJrTCCee+ExAb4QHlGXslmldrSsk+Vdy7hJu+r/x7/
	 kOhOhAbaOBxpolrjH3kujnFrs3EimT9Ai94RbSrvblXVuAvE0GNYfvGFIjjhIwTRmdyiq
	 5Aw1mC6b9Znk9plc81pfGr8t8U+addOgw4xfTl3LmD3jQv4OlHqEODdC3OGXkPN8jkj9J
	 v0a1+EjqYa6aAq1x1dM/7S3JODoCNTBDFoUwm5iay8c1iiKBMUeAAJeAwL/5zbh2fJ4Td
	 noDjI/UpYH2Q45/VT6LqxaevUcG7IXZxd/lTFBLKqJJlhlwg5jUIr/wkGvxEkaM5Xfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnjZNbfy;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60EB606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60EB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnjZNbfy
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8451a619da7so289988a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894630; x=1797499430; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=XnjZNbfyIBaWkcBELla6QWjKsl+KQhnPxR9seP3OUMV34eNHIq8RYrwR3R8joh+MyT
         zcw5Bob3tKAwQtKyD8VcuMm7OeExFRLsHTV9quvn7eOb19S+P8XU8nAZPnNChTH6GAzL
         4qaM6omTuFbANUptqwCde5Tf1Uh59CkT/hQ5SOvuq55LlexxStUE76R5oXa5/PEmw4dZ
         RO4n+MxF3gocnKL/yYOgFLW5gRXYfMR1ovjeKH53tyrq3OtFQVOz389U7D00Q1sMDYvK
         gJoGhzJ1RTPie5cVs0gxf44MMOtMhqj6v8e5u20/unoVG8LoJ+eYRXTpVKPdmPMBjGqb
         Zq6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894630; x=1797499430;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=ZGLh3ppVtjR8/fjERxY3G011DRRnJjLTW7idjkiD6/Aca/52gZgVWCTqwnMK8q1uy8
         Y2NAYHkSsFC1uDYWPnY4CdvoOG4+tHrL5xTYC/F/+izZGpgtrGG/G0mQZ8pbY5MmvuSh
         nhWCwySJN5AOBmrMhKE5VHSTMXfpvAouuSAqmYscBgwAo3ptyZ33Rdgi2WB71IrcrNIG
         e1ORzzUmozPQPeHmuR8kzXTgLLjgmNvKaTX2dCZFcCNWRmPZKafI/j8NxowV1PTGvs9h
         7+5QtaMmbZfqalVGkUQJmyQH4qwWpVFKf6kAllN43MSb3xTdmFXPve/bwkdT40wUQZ9L
         wSSA==
X-Gm-Message-State: APuU4Z+M7pOxT0qsNZZ4adqx+kRayDF+FwfIqp2MIxm3ERYUQ2PNhTmO
	vMwSShrGC6rXn4MOZtlwL2Vcgmn3D+sP+CC0GsoojndKNcvkYRY+a3f8
X-Gm-Gg: AZFdTZc+qjHWqSWjGAcQGGT3VN1MLt9eA8goypn1GgGOnsy4oYpSV17kPApXOw2UxMx
	mg7cb04p0WhWIbYsZKgFKwkEweloDfmnK13iJoIdk5VBj1CVKmEEmlBqowzwLjp0ivJzHU3LvEh
	IO4yOUoI/VnSxaa+k/TRtmqPeJkaKhB+45rjNMRQc67R5hc27KB7I58gFMA4auqmuygPGTnwlNK
	jpCBqFA/XS+bfQNsduTncnSUFPp6HPQPHU0PWlVlhEH8/NY9FukhgV06VRduZJbxNY3q75cSYUk
	FnDsTU9CvI3HCyS/q8FwAnyMB+Va/+vuRnMhiVva8llDpzlpZMa0bWdIPEaj+hhfXx9o6hUVxNz
	nTtQ8lDNNI2aJ83C8yNq+6jFeFIHMXdNTNVCcGlMCD9qWAV4+UwWypxhqf3V4ioEw3Rcvu/t/u5
	PGo8/SmIxkiZ8JAzgW8Pc8ktz4agRfu6ES/a3K2DBNXze4O/uFa1qYgmmXtPvTqSypJfm8Ykn/j
	CY/wcO+j3UBWYARvdUXyHGXip7IMHyQnRXdQMbNWhZtIMXPDCCu1iFHzepCYJCFMzj0HFGNxrkZ
	18lPIE+6SyypvFV5HM1sYEMkJeuNvxqmXQ7/AVfy7ooZaFkkjo4Voh4vRWn+iqS7CpbRf/NCupJ
	SzpZh2Av8qEqDVzVFX3r5QoV2Ovpfm2Ua1v1EJTr7Gv5v+2NK4nxEYeJ1TLxBHJtfvK9k/syEMp
	9Iqi2eLw2idOAfYA7eZpS+Wm58IPyvD+BXn5O0L/gQiB+y472WhPnZvfnK2WYhFztzr0GMUCv1y
	9c=
X-Received: by 2002:a05:6830:905:b0:864:4b5d:8a79 with SMTP id 46e09a7af769-8644b5d90b2mr3047413a34.18.1796894630568;
        Thu, 10 Dec 2026 01:23:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:00 -0700
Subject: [PATCH v11 01/11] serial: 8250_dw: allow port setup to report
 errors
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-1-fe3dc3b3570c@gmail.com>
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

Return a status from dw8250_setup_port() and propagate failures through
the DW and LPSS probe paths before registering the UART. Use the existing
LPSS cleanup path to release board resources and IRQ vectors on failure.

Keep the current setup behavior by returning zero on both successful
paths. This separates error propagation from the configuration validation
that will use it.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 4 +++-
 drivers/tty/serial/8250/8250_dwlib.c | 6 ++++--
 drivers/tty/serial/8250/8250_dwlib.h | 2 +-
 drivers/tty/serial/8250/8250_lpss.c  | 4 +++-
 4 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index e9bb1df45e33..7d2920106f58 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -766,7 +766,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 91b3607b64e6..4a06dec6e263 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -208,7 +208,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -250,7 +250,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -270,5 +270,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 7191cabfb086..4d32651956ab 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -100,7 +100,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index fc9ac24340e6..db8b685b77db 100644
--- a/drivers/tty/serial/8250/8250_lpss.c
+++ b/drivers/tty/serial/8250/8250_lpss.c
@@ -353,7 +353,9 @@ static int lpss8250_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		return ret;
 
-	dw8250_setup_port(&uart.port);
+	ret = dw8250_setup_port(&uart.port);
+	if (ret)
+		goto err_exit;
 
 	ret = lpss8250_dma_setup(lpss, &uart);
 	if (ret)

-- 
2.53.0

