Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012842;
	b=iRg7vbPBEHejEnwp4ye9Tw4lrWkSwNHXwAtQkq+S2lYZLM0eO8TMjVNr7afBOEiTRI6r
	 APTgCkroBXyBEZ1NeXdz0EcvawRdr1HviLxmlIZICcNrzpkavqTzWokrnQiC4/aCpJQti
	 dKA8IKUqoBCto4YGmEZhr04wdVMw4io8p4HK7dN3f2ethF1E8r6Lk6dB4AR+YIkA+y5bg
	 Biv1OMXkZLO2US7qqYmj++28N+xr4ITaZ93pzfcCDfnYmN1yHa4bav+RcYgNxcFz5QPow
	 Q0PmLN/dNP7HE7LpOYjahxX+kp4YvT4QX7ELchGTPg/sqVVOIVGKRYt0H7PTkWPbfOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=vyIdnJ9ygV8Hmu3VL1JEw1G2d7fIJMIOYur0QBitD5FTaG2Q37fYkgs60+h8Y+JUp0Hs
	 HtfQ74WoyKdlExU5blq3hlHVikiunndwygEQv3PXAfmDzm6tvRDyGKXN4gIw+t6jwhyO6
	 3kw3bFJywzZjA4jXCmwa+m/2NJA07B+rfnLYsXi0uoqc+kMJXwzizTszOMjnNw22wdRIk
	 FdkhpCd/mgu1fo852X5gXPP7w+LAhJbgLADklV326XzXfHRdMSSq0jPebQ5lrfdnMBKTP
	 QztD9YP9CHpBUxvWnoIKasDeq8nNBhHtOeLf55mHejiSyx8qRhYsVFI1byi7wQqokkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcVN+5+z;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECF1606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECF1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcVN+5+z
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-843cf077f10so1387006a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012841; x=1797617641; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=pcVN+5+zC5OwD05X6IuclzJ+CN+34Yaq/TtxELa37ptKNz+vH+ltYYu811C8FOPVsv
         CwaEHIyI6YWkDeRxquCh3O4TZ/juVnvbxa1wG5CFnrT94gYHGkmwzm1BNeHuXSk9Yei1
         6wbL+n2V17p7gGk5qfhlqCsxIXX26xz2rRC0/yhOFPXEp+uH66b/YW4+VJL0omMbbQ9M
         eb3xAr+2c6mKDyTe9wYqfc7JOXn9evB2lYe+XYn+iExDTn3Pk6mXDuZLaIgC4xGvR5PP
         b/SOJDk9qXCqqh8TFMWW2F1E7bMCQkEHuHkIUMKWXUpmYotwnHFc4vADK0n4VcK6iquh
         4b+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012841; x=1797617641;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=tdA/dCldIAXd4O7YIsM8So6gs0N4Jkl4AkKvlNcGuVK+knIFXZ7U4cfnZDDkBqkoCl
         cuBPZjA5MWRIHS9BOUpXp1f6ZJscicX3c+IMeP8hgw8NxjKWAkTlRN9xsbaq6F2K+4d9
         XggBD8QhPiIzN2kvBVrPXmrLqPLAUj64rdYIZD9L2B88B6CMyhIgrVZTMzsEuGcBflKE
         OQRCyc7NZP8V2IMkRI9mub2GLPjIMaye6OYXr8WAhmn2F37ju5wJIZc6FMxK7HRtoDV6
         2+g5Kv+EtArStosrkaZh1S0DR8i2cuZIPlcZeHLIxwSiPjqb8hZJWYyU5Txw1cW2Ohxq
         UTIg==
X-Gm-Message-State: APuU4Z9Zlr/Jxy3VeJVi63NU11he0BftWYxuns+brZuRxp7fj+eTPODl
	NCA6Ve2zfGbaLAmFuqAoTlLkHkAGaTLnPbMooyslSaB+VI3FUKvaeiPK
X-Gm-Gg: AZFdTZcDVmWX2be6bKxl2+q9SQjnmtjLhIqz6VjC2UIbK1q1rDTjUdL64TEFQ04lDN9
	x2EN2ffEtKSXaT2gyB2dCcqgtx+0NFSCkHwU8NJO6//IVUDVv9Nbf8Q4qxChauDpgft6TLtvLVL
	1AKPawktt/tazzO0TCv/m8rYPa+kVNxgLR/4dt1jkot++phURnPfs+pceVoNt3zlKziX3mXmuup
	mB7tfPPRtWBADCmRk9wCfA1W49Osu17FrjiAdEsgGx0P7fS/sMzRyMQxNdVv5pB2NVYjwGTo3Qv
	PkiIv1b1R+NTEJTmJ50GzGOrR59ITorchNLN+ZnDL2bMixtn/0Sfp6l86T9wYXGPSvkAJ1qgQ6I
	BgcfFegEIfJXqiPPCw83ogty31ZsTlEhrtpQViCu/Y+awepWvJo+RS7agNCumn7gwFNd4+GDXbH
	ED9me5zb4l4pTM/luW1XzB5y8nni3nKktciMVb0a2C6a7i5PsJdLCXjo6N3bXUQ7zMkR5n7Fply
	XSR/mQ3T9oNA3uVBtjZ5hgfZjydRiSp3QYoZsH1+rP6B2Y41aounLafCLkpXOBeG5v9AzxTWiTm
	qJxyNJ6rLL7FyNfOjBGXEz38rOH4ih2IT//cGwy1Ne98/f+ZtsqldzcTebC/LjiggAQIcFdC3+C
	UUr+DAIx2D9HP4V147KcYBBO0e93OsiwbOZpJoDdgojQ4hBpGztbfi4+T7t7bNR/avLz/uI5cbn
	goEX/aTGheVSyQaPVJW2sWhcefVlja9ku7cwtDTHIFSrfytMBXocwakbXs6gu22/EFndVvMMm8F
	7I=
X-Received: by 2002:a05:6830:2e01:b0:862:c4ae:7ff8 with SMTP id 46e09a7af769-8645bf214b1mr3538228a34.7.1797012840746;
        Fri, 11 Dec 2026 10:14:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:52 -0700
Subject: [PATCH v12 01/11] serial: 8250_dw: allow port setup to report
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-1-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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

