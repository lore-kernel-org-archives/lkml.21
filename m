Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715873;
	b=hjrmZiIQWaNfUzclxEkNZbPtPamiIadiawXg1yl23epsOFPXXRZt6WJFM3mlzPDGHeIp
	 KZQh/9ucTCkFvg+Qu0VN34FyQKh4iFvJnKzHNITcdNk4p/vkI62WmbdtYjRQOt2v1YPHT
	 ihjgDHL4CZ77rywaJM5cewgi1BE9nX7ZO/KPfcbxKTSIDd7dToEKirVbrFh0DsJnCWwrS
	 HwxRXmOWgqxVfSz77smCkSU6GUq9xZaYgATSdOHHU4MYKwWG0SyXUvA/GauMiKOyh/Rho
	 LSCH73KVVI5PcuSXhKezIDzs6trD3qxKtEEVGmjMPekBBJU0hqwjevL+iaE0nXRE0KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AuTmp1w9yzmNCjTZMV6sSdFT9lvWxcruGDesB1df4WU=;
	b=YvVzgf9Qvu2RDf9VMO+QcejyJw7Vr5USbQIQtgY+T6Nq1THPKl0Sr7MXvEajNz5Fc3m2
	 PNNtV3aMQPSVB980lbHlzSluEjN30cv408jS0LgSVov/bakViaOylMkrmWGURS2gM0mZS
	 n/VBIF6Gshn97NyxMDFshWC/58ujoK6op4q7XoETrzvfhvLItOdsrdz0CYOb+BzzftS6w
	 wH0A3WTXOhy+3Ir0f6AWzVP886ly4Hqep7SSM6KUgn17T1GmvcmVTCju0GTmH/kDSBgfT
	 Yzotqw/xoevkZuhe0l0ZC0IKx+lCpViGONnGzPS/XZc9BQwjzXWSxTPfcAGG3OW58Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMihpD8D;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0AB606A338
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0AB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMihpD8D
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-77bf892b496so810482137.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715872; x=1798320672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuTmp1w9yzmNCjTZMV6sSdFT9lvWxcruGDesB1df4WU=;
        b=gMihpD8DzBDC08ZK3k2Al5YIx3ERxqQjfpK0VSh0wktKRPSuPw6mE/VdBGUlDBNe7s
         IBWpGGyPi76+MHAK+/joJVGNbZ/XUKRsESY7Mpczpm5RQbFn+VZLm8Qa0WA+m+E0/QTa
         JVwKZhtD86Xh1U6VNCKVlg8mCd2qof6e7IvN+omQyulYCNDvkN+lB3gtQMk/ZBopoalu
         jOaO0/FVayew0G467Wbjw3xZK40rt5pLPnr6kGbJ360s2wX4nRKPQHwezrSNTz/KiOzf
         kNcNYInGN6YX84uIkk9QyUi9qop8Qkgl6MFYPB2giOuBvuwzkrBo6Ah4MzRjukkTAd2R
         2b3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715872; x=1798320672;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuTmp1w9yzmNCjTZMV6sSdFT9lvWxcruGDesB1df4WU=;
        b=elmwtSXQoenUa0yFaj36HskNSB9v7S3epUJaj3cfvkLlOdk1zFrIVAOk0xzVn8z7ct
         t5EuT/hkTU8gHaFDPzACFUyL7JZoLUNeS0l2GQFsHaPVfIiRoTXaahFK22kPflJMyafn
         wbVZ3l8A7GSn2kEGVLEOVIuCSpvOODWpojauNWmxUaR4pc+ck0DCIZmJF9z70Pzx7lB+
         YVqqV9YIy4jNAXlfp4kgMcJp7yKEhTY2Opgm8uuL7rQttdTxfJhttHrVzNKWSx/Jhgwn
         PiMsM8Xo09C1daIWyRCIy7K0vStkTGB67PIFN4qdMx3+0lSGunQxYFe9XxstiiabJW89
         Vnag==
X-Forwarded-Encrypted: i=1; AL+hErF8jVgv+KQ5akOrGfkH+raZttBauDhiKkY+SdcOzXRwZ75A1AJ7Lz/8kV4SOlzgzOs6T3AVy4j4l0N68as=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXguERjBF2dE7ihBxeXtdH3cVsGCL2rouAgcWSq2hW3cjGRTOV
	kesH+iw+rCbpHWMP18sihzrz8QR5yMJSitsXnU/KBQb2utj35eznLFEu
X-Gm-Gg: AZFdTZdLr51Qd60vZHlLqU+s9PZ5/klH/IiYPZQctkVfZ+LyylT8ExykWXKSmoM6Zqs
	XywgAYpTmJMAGB2ouliha+A8bXvXwF16XRq3gjV1k5C1nC7dLRukv6unb/eKRiUVF0ZeGoQuXZC
	mtdOtCPWZx2Dajw0GEREkj7vue7sUi05mursZ1/qtQkDE77yn0BfimE6EhHxqDnO4pz/3xzMpr0
	SuPNPSqTLI7AISvAfnMwax+CocWpysHHQnAGnplDhUHGrub0B3H2zg4v+bGjLaFGGmZadR647Z0
	z8fSC57xgQsl+Q1RDchpDnYA0qd/3wXMNFONGzTW23vW71GeON/G/O4y5z0LO3m49vNkXaL41OX
	KtgNRi6B0hPB7tZd1bwCCkzVGwjjA+NmCkVo08XpZjbsCerukJDNdmxQsQo4Fi6QCXN+tmRMtRE
	2fudbwJTyv2FKZ019uLXvgT7y6iFA65Hrfg6A2JRIPNE86ElHHdm0fgoxPP8sqrBkWFXupTmHdW
	CddCNEnj/byAWm4dvJy3IxMK+mMpqHoDnf+03D9aOnjuZ/xp/Ve6lfwpNoi0oK108fz45rgvYVy
	mzRWMKZC4lR74UgJnB5AJeT3hZrYVKyt4tIA0GjxRLSuKeQP7XWPW9b8QNb8VCaw5UW/ntqXfGk
	gYlqUv/+cv52W3JxBtbEcIqvE10ZS3RakEoxB0wj2Km2tLI1WV3tupr5af31wA8oO8Xv4FVZz3i
	zTisooRT2WsxgIFxmiAd/cmmU=
X-Received: by 2002:a05:6102:1499:b0:7dd:76d0:3a9b with SMTP id ada2fe7eead31-7dd909517c0mr664587137.29.1797715872513;
        Sat, 19 Dec 2026 13:31:12 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a2c1sm762237137.2.2026.12.19.13.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:31:12 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] serial: pic32: avoid freeing unregistered IRQs on startup error
Date: Sat, 19 Dec 2026 21:31:05 +0000
Message-ID: <20261219213105.21991-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In pic32_uart_startup(), if any of the three request_irq() calls fails,
the error path jumps to a label that calls free_irq() on the IRQ whose
registration just failed (e.g., request_irq(sport->irq_fault) failing
jumps to out_f and calls free_irq(sport->irq_fault, port)), triggering
a WARN for freeing an already-free IRQ.

Add separate labels for freeing the kasprintf()-allocated IRQ name
buffers so that request_irq() failures only free the name buffer and
previously registered IRQs, while kasprintf() failures still unwind
all previously registered IRQs.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Found by static analysis; compile-tested only.

 drivers/tty/serial/pic32_uart.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646..e3bf6bae 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -498,7 +498,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_fault, ret,
 			pic32_uart_type(port));
-		goto out_f;
+		goto out_free_fault_name;
 	}
 
 	sport->irq_rx_name = kasprintf(GFP_KERNEL, "%s%d-rx",
@@ -516,7 +516,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_rx, ret,
 			pic32_uart_type(port));
-		goto out_r;
+		goto out_free_rx_name;
 	}
 
 	sport->irq_tx_name = kasprintf(GFP_KERNEL, "%s%d-tx",
@@ -534,7 +534,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_tx, ret,
 			pic32_uart_type(port));
-		goto out_t;
+		goto out_free_tx_name;
 	}
 
 	local_irq_save(flags);
@@ -556,14 +556,15 @@ static int pic32_uart_startup(struct uart_port *port)
 
 	return 0;
 
-out_t:
-	free_irq(sport->irq_tx, port);
+out_free_tx_name:
 	kfree(sport->irq_tx_name);
 out_r:
 	free_irq(sport->irq_rx, port);
+out_free_rx_name:
 	kfree(sport->irq_rx_name);
 out_f:
 	free_irq(sport->irq_fault, port);
+out_free_fault_name:
 	kfree(sport->irq_fault_name);
 out_disable_clk:
 	clk_disable_unprepare(sport->clk);
-- 
2.39.5
