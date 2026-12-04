Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380148;
	b=JgqFsnl/xp08e0ueqeQE/NrJ7EXb3S5RuvPRvs1VjnUl4yqcWmvZlX8EKhgMnKg8sFqk
	 264FUcS3WyuDplOCrnj9ZdOQHMhsIPbP7tE5w+3BxAq+E9N09HePbpp/KNNIBQsRlu2oF
	 Dbqfx2Hi7U2FPsi8OYnNh3C1C+ERRmdQFZ9kxfDPGiu4dy8V4ApHKl5AfIhbmMXj5aIdm
	 lvf99V3IVAx/BYjvCVM6Tul0lzloifzQOLfQ30aQBlOpoMQVWFgBWTimMRCqqVbB6SpO8
	 HpDrfCd7ZSRczc8Ku9S9fMSoEDexUvN95TxCHKR1zDJcA/y/7fbofxCz+80aAWnpE1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=hhMGYWpmQqEcFSm4YDHBjK0XTE5OYVNPX1T2krBaExxLUGiohl3P4MUBKUGZ2P11+TcZ
	 IS190SITQMF0O0g06mAnk6zgPps2PB4pK4oow4rm6tN4MmrR39mBvf1rcfWVju4mIcp8t
	 bHhq6sX3KEzHpganRpjcI+WM1cp/u9/euf8GbDqUbYoedKjvZc9BeQgvq74wCfR7p4kG5
	 kx7Ppf92UbgAbMMd8t4wmmveI5/xuzeKFS8l34iEvvbk2g3RfOCQT7n988s/APVS6Ao3L
	 28+MdBYz+bR3dG+UnvmPEYz/dqr2Jv09uJdHETQGwZ41T0LF+9QtR/meR171n+Sb1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FznohKwX;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0978B606A687
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0978B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FznohKwX
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-847ac7ccd85so501280a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380147; x=1796984947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=FznohKwXLe1t4o6ElO02DwVthO3f2+HoLLwW7kTXGL5TnQ+FV2GpavomMDnVFrdGSw
         8RWlRFoVM/hxSc9nSzvvRseoyDtRhYtDdbWAmtphUjMvuJk1zIen/ninFHxYU6VmEDzn
         FGa9ic7Q1huaETWlX4+Kh0/9+SvGLF9aCrxx6vVYG9O1qRj6Bxv1MMR+x4oGqr29y6+R
         8ze2CXC5RQO8g7qqK9M+CzuX+f1fkD/mbLpVlJXgl0bIpEct2kqb37Haf614Tbg51tvh
         tirOJgiMZdxcBoRzemOT3CSCUmgtopzx931upg1qZwsj1Z3Fbgc06dNYcZwAakp6OlGe
         FlKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380147; x=1796984947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=DAPYG8dkAKqCsoFmWDt2r1imne18sTtbr2sSFU/2QrYjOwoFWWjgTh/ypkdXIwsBPX
         8pCGHBxETmWbWHrm0xyEN5W7zq88BhQfMS2EcnZhJ65wMdaRKU0SjBVTA1p9xPwnO8gQ
         sm8xtjedD+ELSr7vABXgV0MD+2BbwQhiA8qBP9dz0aE9HNsYvnKtABIv/idnGI7VMsGx
         8+ycUWbx5TLx1dZWDXBm5hsm6gRtk14yXyH0Np9hjq2t2gFbEuFqJ8L6Wa14oP4g+v0y
         o6/kTFuKucl77F2UdnTlYU7f/AXPZILVBoGlRSzg7JHUpJV7KxaSEEI4of0ZU4EvvQPN
         GE3A==
X-Gm-Message-State: APuU4Z8yPSZgDLb9nZPagSAWltcWXJ0BtE880RQLolEAXlH3n2us6uGP
	Q7vqFKKuq49WRCk8KDrY31XZQRZydLs/+JlSJtfaXAbHzOz6m/lvsQiQ
X-Gm-Gg: AZFdTZd8MM0p4qB0AHg8BEgpwVczCWZtn7FTQ0aHcgFo68PiDd8ZriY6hbLzQ8pAH7q
	mYSH7ry2mOq2m+ZkjAgYljwbNCJU34IruR8pjZ1vM53JKUPg5bW6gLQ9p3K/JP7CNpXQNfMffGJ
	r3t0noJ89zRbLTcm31vxlXOzwDX5dhf9kotbaVC8buN891s6ud53j1uDeOvWb3iItE9Oms2oGbY
	oQiiPPY5tRcdr7ae/pBmR1sPJH+U/Jublc0Yb6kczVk2daQWmzKB1glGqCREFf2Sq5KJxZVKI48
	Fs+PPm3ssuXVB6yikdoyDIza2HrpSKRy2KMTBH0+/39KL2ObFwYfajAvYSNYjvaeHo/HFSoHnMC
	3iJ5stGvEhC13NOf8392CA37NCHWo9Sv+CfElZXKpp/qUHhbIIVBpZcBIngfdaJizmhU7sC/E1m
	PzLyh5R8Q8xu6rht+TDqovZytGfkAbmkyK9cKoKMUkS2S6SjzTLgersWxeDEgT1+9EkWzoaZ4ZR
	oL080A1ssok8KbjVQYbY0d81dJc4mHxz5/F3HmCmtfV9twSC8DfO0SJsuHkXBAdozWbm5m8J20O
	KKLiN0J8JoxIFK0uXT9QsCcabkvFIyIh/2adQfkF6JyTjwGpgzyI70cR4GawBD4vA5b5Dfvyt6a
	ucqhtUGzG8pz1GSWnQDJBrgO2GpjN9KUHvTE1TWlTK/lOJOApHKPzy0Iw544cFvz3TZpdo83WdH
	Br30G2WYVDNPjbm1YH3aV4NAyHytbOmCeeMiCkVacffVsgjtygYbAj1A==
X-Received: by 2002:a05:6820:611:b0:71b:e2a8:38c2 with SMTP id 006d021491bc7-71bf21b3af0mr1190727eaf.80.1796380146709;
        Fri, 04 Dec 2026 02:29:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:46 -0700
Subject: [PATCH v10 01/11] serial: 8250_dw: allow port setup to report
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-1-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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

