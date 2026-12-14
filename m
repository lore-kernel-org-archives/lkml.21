Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242406;
	b=5eWBQp/E3n5Gncz7q4inMQHikAkHJhL7P2h4CyK9kjBhZqy1U9rrMc0LsbPyKB1eO4kP
	 m/7DNYZA1gdJ5gUuk04ROjOMdJt6KBtbP0hp+lstPr/ltKP5wohYew/Ucb/rN93F/85U1
	 f4I7sVu20YWNEGLdqhY3kip6wy3RIa1Cn8rqL7hQjkTfo4tahHhqgi6LcJm4dqwRJ2J6R
	 NIyqiyGBGx/PiK2EVbkFgakxfEd76WNbQPUhGBsEFy+w61IEr7OWMxhfUErxWr59A6HJV
	 yT8yWqN2jcjndY5wDXxowP67LIH6tedCLNka/vYWS6Iaqu0tiKsE0aVbXETQEWKLIjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j20KbQTGhAY6BSAJ1gCbtPD40WcWO1nOzpGm9+p4U40=;
	b=39FqNn+BSOh48f5KbBHvoqEr0wNC3dFOLJIZX3nPFStfutiXbY18q0fCfDSmfdFINWin
	 ISsXYfmA0QFNBgPpxMBNmQ/89kExjVU/Eb/NwvsZ8hPpZ9Z+sqS9xoUI9JCynJwBkhFQu
	 4qjYZOPhBWYHRuRFJ8cYTh702dYlx0JL22cqd5osIOJjt1c3lv3JzJXe62R45RSN/0R71
	 zyXRxJj9jGgRQJLxvxZfh2pxaDPSAxwLdjL/ZarAcDR4n6kEc5YluANN4lk9F4Kr3ugJf
	 if7U5KeMasa0E/U6yDs74REJDswuH3fu4crXssPTwVnfTIE7zbpul9q3fr+DkS0NRWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=gwDCWtLW;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9AB606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9AB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=gwDCWtLW
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1780662f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797242405; x=1797847205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j20KbQTGhAY6BSAJ1gCbtPD40WcWO1nOzpGm9+p4U40=;
        b=gwDCWtLWL9U0gJLzRHIH8fepSd344f/8kXJZinNlT5XBu61lQDQE1OiMJAQQl9/6sA
         4KLSvhAMyObVZ7Xt868ZDo6hs2Yve1haTSfcM7e8jP7IXwb44A57TeI9+pcZQAMIXhjW
         EobmgByGTWFcGT1iId3aFStz/8MYGVXe5y8RlsvFwH54wJvtwz3VUl1wlPDl9msznZxx
         W0ItNP0I78oZlefuuJlXw5C5J4+PTzCslzLXzIkndt3keJgIvgdGhwZ1zAR7x28QL2y6
         kDiBumIeShm3vYg5lPu80IvpzytLin9Pcp6e5Ni07IOdWRLqZHD3jnEeB8WLaBCFeted
         2agQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242405; x=1797847205;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j20KbQTGhAY6BSAJ1gCbtPD40WcWO1nOzpGm9+p4U40=;
        b=Fcm858g/1oNyQ29Ux2ozK+E85o+LwDYUn9AOiBwg5B7Qgyl4kZ1SpP4ZY5ukcPciQ5
         BD3nMCH9pPeo4GhOh4PL4A9Upwm6WhgiAT8H3zoclpUvbrBCKWoIEefB9/Dj8RuMDjq2
         Cn/hMZBBdLsIduHlaoOPbwTHEOmX6+88wJqUz0ehDGIvKh0x/TBeLpcsnGriQSXqFskP
         //kgMfXh7athYcsc9c5qbgcybB6Lf9sRKkSuIZARvpYS1dDTvAeuxpDKRIvyIYasFVpl
         +ioeawsXg22QJslQVZ4IGC8+4LU9kWnpC+4WMDiuiX5xYPy4J8zvtyYXsNuz9FosV+qK
         r/4w==
X-Forwarded-Encrypted: i=1; AL+hErFDzWYIELq4HuBxxRLYZWauyDf0kekUyMVo0XeqDI0r1Zt2dGl9KCYm+sop/cMkohIhDq3DAGnG1muME74=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Dt1IivxgSZhCgQSoC6+deqB/BCFpxZ72ge4a7HFWo+gKdZnpi
	RUFBCjo2N0rrsBBPyLs+eGraWfMwgEGpvmRtzOKTivh5p9l3a0kIm0IFazsh9ClZSqc=
X-Gm-Gg: AZFdTZexsQPtyBxXz4HVq3K1WKuX+PjIiXyq3RaZrDkgFF3qazujuy7Dg0Ocb95AmPQ
	FvPehQBwKpa1DiZLcwHz1EiIhvPqUNq5qWLjvdz9QYhye6aAGF6SmkNO/81KmBh+kR46sI/DjJf
	EPBKcNPuI3A0Y2GDHHwZUQ8NLFATVIhxAcGphKkkC6SD+dHRJLbexXOMSrID/aAAIJ5Wzu0o5MR
	mx/obuCLb0nDydHhyocXAu9Qrrqe1B5hlx+HkQBZ1SZxxg/mp9NOm0FNKSR1qZG5A5f2DAuIMMS
	kWnESpGETvipi5LWE6GA8Becom+cuUFqCnzgb+8Lt/yKqvjb1U+7bdbng+qpD6E6dTO63JnTpBU
	asU+DD/OO5E1QzMeXi2PpfQpU5MVaWrPy7s/LP1z8OYSlsmeNGXEPe4egkP0+hEruF1EI1jJcHd
	2e/OkkoJ28MqTcniFC9w8ZvJHP1QSloGObN+E04pZk7gFCD41l2a2kupr2yWy3rI4wl/IZ1i2pU
	2Ng3nouDlbPLDpGBGeoub1Iff3egnFQtQQ+g4kiTLdOGk9PxDE/uRvDBKH2FglBsKQetluVZizM
	CPO7DU0YD11AvffFwBxMm6PfAiz0LZnUCQ9i9PPsSKCL7Xumeqv9YhIquVRD7sfafVqcYY7GcFi
	D2xraHMYURFdy84J3EOwUtXW3uDY=
X-Received: by 2002:a05:600c:3508:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc34d23d5cmr115581035e9.15.1797242404361;
        Mon, 14 Dec 2026 02:00:04 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd815efcf1sm81671615e9.4.2026.12.14.02.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 02:00:04 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH] serial: 8250: enable auto flow control for XScale UARTs
Date: Mon, 14 Dec 2026 10:59:59 +0100
Message-ID: <20261214095959.40902-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The XScale-type UART (PXA, MMP, SpacemiT K1, all registered as
PORT_XSCALE) supports hardware RTS/CTS flow control through MCR[5]
(UART_MCR_AFE). The legacy PXA serial driver sets UART_MCR_AFE whenever
CRTSCTS is requested (serial_pxa_set_termios() in
drivers/tty/serial/pxa.c), but uart_config[PORT_XSCALE] in the 8250 core
lacks UART_CAP_AFE, so serial8250_set_afe() never sets it. With CRTSCTS
the hardware then never deasserts RTS when the 32-byte RX FIFO fills
up, the port relies on software throttling only, and interrupt latency
longer than the time needed to fill the remaining FIFO space (16 bytes
above the RX trigger level, ~1.4 ms at 115200 baud) results in RX
overruns.

On an Orange Pi RV2 (SpacemiT K1), UART2 is connected to a Broadcom
BCM4345 Bluetooth controller (hci_uart, 115200 baud, CRTSCTS). There
this showed up as an RX overrun (non-zero "oe" counter in
/proc/tty/driver/) during controller setup, followed by
"hci0: command 0x0c14 tx timeout" and a failed setup, which leaves
hci0 unusable for that boot. In a series of 36 boots, 10 failed this way,
each with an overrun. With UART_CAP_AFE added, MCR reads back with AFE
set and 36 of 36 boots completed setup with zero overruns. The kernel
configuration and the device tree blob were identical in both series;
apart from this change the two kernels differed only in an out-of-tree
watchdog driver (a panic notifier), which does not touch the UART.

Setting the "auto-flow-control" DT property instead is not equivalent:
8250_of then passes UART_CAP_AFE in up->capabilities, and
serial8250_set_defaults() only falls back to uart_config[type].flags
when the capabilities are zero, so the port would lose UART_CAP_FIFO,
UART_CAP_UUE and UART_CAP_RTOIE. This follows from reading the code; it
was not tested.

UART_CAP_AFE only takes effect through serial8250_set_afe(), that is
when CRTSCTS is set, so ports without hardware flow control (e.g.
consoles) are not affected.

Testing: the series above ran on Linux 7.3.5 with Armbian's SpacemiT
patches and an out-of-tree Bluetooth device tree node (mainline
k1-orangepi-rv2.dts has no Bluetooth node). On this tree the change was
only build-tested (riscv defconfig, W=1, no new warnings). Not tested
on PXA, MMP or CE4100 hardware.

The problem was investigated, and this patch and changelog were
prepared, with the help of an AI coding assistant (Claude, Anthropic):
it analysed the boot logs and the 8250 code and ran the boot series on
the submitter's board; the submitter reviewed the result.

Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
No Fixes: tag: I could not identify a single commit that introduced this;
the XScale entry has never had UART_CAP_AFE.

 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237..293832c6a 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -149,7 +149,8 @@ static const struct serial8250_config uart_config[] = {
 		.fifo_size	= 32,
 		.tx_loadsz	= 32,
 		.fcr		= UART_FCR_ENABLE_FIFO | UART_FCR_R_TRIG_10,
-		.flags		= UART_CAP_FIFO | UART_CAP_UUE | UART_CAP_RTOIE,
+		.flags		= UART_CAP_FIFO | UART_CAP_UUE | UART_CAP_RTOIE |
+				  UART_CAP_AFE,
 	},
 	[PORT_OCTEON] = {
 		.name		= "OCTEON",
-- 
2.47.3

