Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237747;
	b=WPGiOoKc3EkSjV964x3CjNZZcV+dSBxUWUdpzR/7xBOwCWBgqfvOER4NXWG9D+g0qfvT
	 UBp/iOTVYa5F7UyComDdQmHDCAJKmy6IoGVnqeNcJwAkpO7WBtwcY4ir43yZMFBcaMQYa
	 8jMCuY6PbAy0vkXoOmNJLRkur7Al2ITQ4amn+D4pG/Jt4+Ju1iYO+OjUM+2/srNMsDpnq
	 i8rWG6MQh2UStzjn2hxwaPha6tRNgU974XKclk4elEXEMMKhEswe/+BAC11/05TsxSF3J
	 rJ840AnBSbrBuLBoc7ZgGm7q3hrGEOr+G8XRjuNgJ4G1N0AxuiPRJYgrJPOdOfjHaIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
	b=a8Su8PdXKfB9hqoRFR2tQ1jEmMnI2lrH1Pzk1HpZZqUfo1ChgPY7tO/54vXvznkXNbEh
	 Cj/Ogesat0VzkUUrocUAqr1Aqg0VNAWH1S+dl6rZvP0Q9QNZ226ebMWGbm3Mkl1S7HBqu
	 fgdIKasA7z7TWRaOUpzMW7aN8sl9OxommvOMwlIFknKwzKUGxnfjC3KCOb9kh1VScc2Zr
	 zjoNby24P0NwPfqnaXw83sJHJuwnuZ/B73pDdSSNTmXXzMuOtXdfgl5g+SJwkUQDAnHuJ
	 ouP/HE+ATUqXEj6YP2b07EMwvIE+3ppQmhN32IpuFmF8uWc/VFfMaF8oFdA8zmGC3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfGuzcvd;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF91606A686
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF91606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfGuzcvd
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71bb0f27587so2084713eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237746; x=1797842546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=rfGuzcvd8Ekk7FcUXUsGoBAuYmixoKESXbQWVEmEKHiOnzVppljlSRRgdVUV2sD6SL
         kRnT5tnpcXw/JkiMsGzjfUP4ri9sIB/Jdh4fLTnwt53azd6G0lZxNfXXBNAMYbqeU049
         8hTEy5EMlLy+onvcAXuTgUUSMm11rOh7KeC2AIhDJaYdwSc25Aj2+OVNWZ9CPIFCbvtY
         9GHn2QWUggieaH/MLmKEMbAu6jx7y8ekLtpohnVj2o5gRKUaUjSIahNmKS0gSm0SpZNC
         50tB9cwGjZE11WvaES/OHPFCT3bQ+786YnI+0ZkKLdQ3sRJeFLnYBa4umDvwk6zr8K6N
         ENlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237746; x=1797842546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqQF6tCthKEC3derwa1aiyZe/U2k1FeWO4sBB0oTkUU=;
        b=WcJeMUWbpUaT922Mk5KIYrF+ci7Fq6NyE7np6qAgFRxeXjs787k0H0A2jiUQMiyT9h
         kRYAbjjl7/fizP5TZBLjeC559m9z+T+KljwahuJY6mIyoOUV0B/bI5aCsWJ3Y9Tjf2qV
         TD8UbcPQXZFlPj3HMiYDyAwzmxtDGCqaBwjAJ6qi8hlO2j3hF7QCOtiSByEAcUC7eFKl
         xeNCyq7n2FgsiVOJA9rzgHIT2UBdwrx/1gZfhiWSn1x50GkCFcxvRtxLWcDcrXnjwaBW
         z8nelc9PItCrwMEFDd23AX9HD8d8kE4koiKrvfeitkFU/sjMjNe0rz05eG+LVqFSDeCd
         8tog==
X-Gm-Message-State: APuU4Z/ZWX4MFj6Y6ex9yyFUC3I9P1i5cBbvZjJ3rpT4Ygk9denaYI+a
	lfSbUhM8JGir73Zduplqvnm5vMaG9YUCZfW5GPJrLbm2AH3/u/jfjcxJ
X-Gm-Gg: AZFdTZeB9tIVl2W/XEDQ6CCBQ/EfHF1VgLmvICb9pZwvFUgA8dv6nBMxMFe8+qrs3Q4
	lijHciAZYf/3J3rRDU0jZXkVvWbqGa3iskBTiKTokC8CcmQE/Uost0B6CgZBcgvEtSKmw4gOo6w
	Po5oZIw7qDJjJ6ixVmtLa0uLurO64PaF9bOvO1zWWlfSZx42KheV1jQPjKUJ3YdYIn7G+AHUeio
	g7vksDWBVMzZ2QrpzKXhitBZOuUB+FMdVlI4CRyNHI3igN2TTBnbmADUf685m35C+gttrooqj2a
	MoCnK2Y1Z4XuqtEuqPCd+tQ3BH9NJYD/RNUB7BW4xMAm//2LXaddVTbYwfWxVtkxqkl0VQ8Pq7j
	9Iz+JwQjc4wZKIiXLSkfVY3cUtmCTu+VFqgKT0D0YtRGXDpjHkAoFClZG6lmkx1V3/wQfBqAKjp
	S/nt3nb6gfN0aoPmCCjNguC1qxlfDkFOhYwI0D6lFPWPQhUv5myVCY+QgNwA1p3Bv+u0GW+yE8S
	QRnVTWF9fjg8UNQp6hyVxiDZ70+QX4CTjHMYDpkgqjwLRmDbJNlzld159WLuMKTxlGdhout61dD
	a8cFEI1jJQ0HFUKh1IleYS/1aJX0EQqxrPMXxNIvhIWZ0xSTJzRqAkQ2FcmcAOW+0Hpu87c/u8U
	7t1CWaNPc+IFLjFjZKXcZ7Ciur5aN9kU3dvhFb2NrdivjEIVD654M8fxCjLoljex+rx3MnusSbZ
	KEFPBdA+ERXoC0H4/6AruhMSwPg259CwlFQVyA7DmYgj8MoHpUp0OUP+ok9jQmDi9Y4TTfDVeD1
	ZPV
X-Received: by 2002:a05:6820:150b:b0:71a:fb0f:810c with SMTP id 006d021491bc7-71c623d19d4mr5821446eaf.63.1797237746331;
        Mon, 14 Dec 2026 00:42:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:17 -0700
Subject: [PATCH v13 02/12] serial: 8250_dw: allow port setup to report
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-2-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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

