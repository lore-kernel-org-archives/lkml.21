Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855121;
	b=QIjpkGQ2raGS2zMw/McczYASEjobVDCqTVbajeSAWQjVOya0WW2+IL70jYKKMI8QOxQb
	 mLjFKzOR9zRwJt3F1LbpxIX9LHGkPJdYs3NVPTi0wLvPW/qg3GC6H2IImrDY8bp9O3WcB
	 TPflGwJTxxZJ7sGj+BhQ/05rfZkk4CHMZkvIiNGwZMN0y3AT2XGDZtNTCK2q+kr5CiVDk
	 MTiiCaafQN30Yf/RBFHLrBqP84AlLTHLo7h89YXcnO2sJuyJJFgReJut9G5JRaxG6siCe
	 p7cV2MVmO2kuKQPWHQd4jeIu/fOQbh4ulLiMTwi0R3iVEbw1dRcQRNqaTXyW8i3k+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O/H8BzLCy+SiBTu1LmIUsUIqSeOXeRYAPRUFY9s2S34=;
	b=yhS5ANqoA5iWm0P6I0uD8oGgz3fYthi1XbPXcsKX4oa0u5IWOC2E3jLfY6I4qXwkcyW1
	 NsW8Mibiep7v0oRRaErhjbJVyQrNjqsdQTFv1Y0v6Nf1cs7nRTSgPCWDy/oKczRgVEHKN
	 +dykv33/+fCSFAFsRFMtdgI5B3RsIGHMzj7GYHCpsqbh/IHRd6BbxSobLlAO1ubw3k4i6
	 VF/6CVL0GnlvSt1DHDtR0klXuQcTnOeis3OGNZy0Y63KGER1Esm97/iFK6ynSDd1+TCCh
	 fLyxjmCVg89PEH2hNjqd5z2kcjSlyfud4AQuPs7EuWmRpEWJQjbEVw36q4IzTXHUn3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfrPJZnl;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00477606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00477606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfrPJZnl
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso2915304eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855120; x=1797459920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/H8BzLCy+SiBTu1LmIUsUIqSeOXeRYAPRUFY9s2S34=;
        b=AfrPJZnlpQe4rVkKY4uT1ZSENdfImma907I4mNXmPC9RI9r9kl2718GXxBnAi6g+Bg
         cdoJSPvrkAKMwsWSL877Ixcp1tvF3X7H4+lZCbSd5BDbgPbpjW9HQV87hUr/gsq9DDqm
         7r3ECs4lq0rb1CWHbJq1faAxoUw+dwLg92rcb3Jsc5F6foGWHCjlpokU8Wy4Y2pHVGF7
         jSn87FPx46hL0fGEXsaM3041d+sasJ13E4tJyBd6cXZXHGpBlPpZNqCNWYLdpnDg6yvs
         Tqj+qdQbC9LjOoA0c86y+leOIdG03Q7QOHr38dA/THuAJ+4ZFWT90jANeGZygr6LPmkp
         l+Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855120; x=1797459920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/H8BzLCy+SiBTu1LmIUsUIqSeOXeRYAPRUFY9s2S34=;
        b=hA1j9Z5jJM8FIzeEq3uW0GZ2RmPMb1HlGSNxPXWeNCzhZsjkAdAZx0THyt96Q4JCHG
         +puu7gPVnNhgIXtwgCpLjBbQ60zpbOo0nMBHidWYJVIf8fWYJ+LTJgpaBBg6kiIpiEEC
         R1pgjDg6bkXgIKhhOrAVvV/SBXZ+DRX4YMJjZ4860R1aPMWuKjaXlbM8TzToGVx5D9Qj
         ClCkB0lU2SekWhOSRApHqlWRWOsNthX6XnN0kZUrCVCoibaUMrhV8yR+Vx5ARiJgantx
         Qlu5zhmOfS7aE7ltId9f68Tk9y0i0PkcUe/0CqUg2ZGHS3FnB28WZvuh+jYVCsFOaKv8
         9jFQ==
X-Forwarded-Encrypted: i=1; AL+hErFa0ANajR/apAsdB7eKl35VO1ymOqcD6vN4oFYVZylYxevRFs1TgyhE1/Swmc6hhUta2WH8h5Tm0UZmTqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoKgQKm9GAp9q1w/wnKQNEiPvAFqrO8YXH778nrkjCaBy/hzF+
	bY2FaTGtL/E8Ac4hbkqKZK59IdmatCFCyB4nvZPb7RrnyKGEx5W5wEvD
X-Gm-Gg: AZFdTZf6PDqlbO1EnHxWc7NQ5Kzeoq5eMHDtQZR09Bb1GonJow+1JH9Z+L/9K6wjFNB
	Bw5Z8kat6YoyY9BYokHpXq4+JarzWXcSYO5MgisT+i32DdyKbXdBLPnJF/ySbV9fgUaZwqLirfH
	nPBgqGS1wmVbAUtp+OKs+bVnATSDuEFzmS4AzqPbNdqyLe0hoy3LuzxWIHH5xw5tv8H/MksmX0k
	+q3z9E/1u2GAN/QjEiDe4utICxulqXWCLu+ySU/l01T7uDebDJlOrOalrxmM3cBKw1LRL1zMr7p
	G8WhKzYS0gQjGcwuEFS93NsXwJSSPFZ0TjDGDF6nE5NdBX7GVYM1hznhTEKFwpZgRIwG0Cm7tR1
	81K5yNvp+5P8BINFHIXc8tzIczB2Mwo/Oca4o5ZDiA4i+2tGtBbpNGf4ErucK27sXeAKDRveGxM
	NP761T4wPWhYFiKTVNpzilZjGxSDEsj52mL2UangRL/RQBKZPx/4r7+8447BXH2NYJaOE24oDd7
	CxbsfSipekTHQhB2sKwRwcXSBExvx3W0xE8OlYckzEOHxyGCbDhZ++WUBFsCsXrzWetqSsnLGIc
	/dZfEu3zgp+KUZ7TL6plrBl8f/5n6Hiut8nzZq8oGLDxySFGwkvpGNz4ow4Qx7jHxqowCNu7Kmb
	kCElQaXNKZe3kpi10+tWVskOiIGtdarNK6NLa2pK2pYsZgPHA1/OSSrDAplgwE5Ui5tpoLq/We4
	xaRg==
X-Received: by 2002:a05:7300:f585:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-389bc565bafmr3679938eec.13.1796855119778;
        Wed, 09 Dec 2026 14:25:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm10702460eec.20.2026.12.09.14.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:25:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-serial@vger.kernel.org
Cc: Vineet Gupta <vgupta@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-snps-arc@lists.infradead.org (open list:SYNOPSYS ARC ARCHITECTURE),
	linux-kernel@vger.kernel.org (open list:TTY LAYER AND SERIAL DRIVERS)
Subject: [PATCH v2] serial: arc_uart: Use platform IRQ helper
Date: Wed,  9 Dec 2026 14:25:17 -0800
Message-ID: <20261209222517.14081-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Avoid calling irq_dispose_mapping() by letting the platform_device
machinery handle it. Also enable possibility of handling -EPROBE_DEFER
and other errors. Handle as early as possible to avoid doing unnecessary
work.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 v2: rebase
 drivers/tty/serial/arc_uart.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/arc_uart.c b/drivers/tty/serial/arc_uart.c
index 55526de22e4a..b25039c0267c 100644
--- a/drivers/tty/serial/arc_uart.c
+++ b/drivers/tty/serial/arc_uart.c
@@ -30,7 +30,6 @@
 #include <linux/tty_flip.h>
 #include <linux/serial_core.h>
 #include <linux/io.h>
-#include <linux/of_irq.h>
 #include <linux/of_address.h>
 
 /*************************************
@@ -571,13 +570,17 @@ static int arc_serial_probe(struct platform_device *pdev)
 	struct arc_uart_port *uart;
 	struct uart_port *port;
 	void __iomem *membase;
-	int dev_id, ret;
+	int dev_id, irq, ret;
 	u32 val;
 
 	/* no device tree device */
 	if (!np)
 		return -ENODEV;
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
 	dev_id = of_alias_get_id(np, "serial");
 	if (dev_id < 0)
 		dev_id = 0;
@@ -609,7 +612,7 @@ static int arc_serial_probe(struct platform_device *pdev)
 	}
 	port->membase = membase;
 
-	port->irq = irq_of_parse_and_map(np, 0);
+	port->irq = irq;
 
 	port->dev = &pdev->dev;
 	port->iotype = UPIO_MEM;
-- 
2.56.1

