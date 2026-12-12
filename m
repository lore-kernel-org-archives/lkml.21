Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112968;
	b=ixdBkfpJTbK6mX4vCeHhCWQepMLkyQjM9DM8I5hGQjbscuwH6hf1jpg63lxSp7qnQp7S
	 LbqLNrBWCDnYgGKaY28+jFHHRdwtkZ1VDteud1213rjLRAFom//o5YBQbz0amywVhb5he
	 dSbalKbVGUCKKPYaF64Dqq5TMQ5qCyUu1bkAPervsVV5oQKutsLva6rF/LSdidZR3/Lqr
	 bim3M8/oITRVqgN9gXcrL1B/2XGIN0/vMlZO9KCObY8yT7gSZe55xDOWM9HNR/x73olSp
	 F5vRQfdhYoKh95mPBEor2FM8AQ7z+bPKWFJesMBluk6fulTm577ADnIRatGXE+W2iMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
	b=qypQk6f/SA//SgEskMuk66265HxkEjOqHSjDsGdjbIwo2iHX8qsd6YOUy3AmlWYlOeFi
	 YVU2byXCjQi3G1jwuKfGq2WOgfz6YZIr13vAUKIcqOBsxBFOWMEI85tifaJJSoVDywO6F
	 98iGV8et+bA2BkBf79CLSh+F4hyud/GxOxE17lHfPDjigSKT6NocclHf2nSwgPevTOkcE
	 OZROit4mwdoomCgOOZpS6r5h9ZfDI4evwVXwaz9KK4pDQCfzZuX4Ps3IpnZW/fFnSSD43
	 Ymca67CpqsK1OlQ9hwWbvTfuB5Xao//2ip38Ivpk9V7+a1Q2EZeVMs97Qh+4UVrbNfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa+DnBGp;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42273606A688
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42273606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa+DnBGp
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so4704575e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112967; x=1797717767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
        b=Pa+DnBGpg3lVMpgW5zMDaz41u50bIB8Y8rbF1brMf8jkzvjlT4YLkzjiBbjPc76aDA
         iSMyfJ2MlyJUyUwCiaNV5JHlDBszU3JI2eSNUFtzGL5PfXeaxs1oZx5X54nfb2aNzcCR
         80/1kzy111chQd9jznyUVqn1nxSDG/IO/BqD+38pWXnBit6Z+40ok8fu2L3pScPalUt3
         9iYJB9vKt8Y+sCTbEfIlv6qKh2HI75pTm+10R6Vwn0Sm9sCPGh/aVXR3Ee96A4fZqpAD
         OqW/0IEsIOIkr0WQJ4vQv01TLBx06j8orO5UUb6u2shUl8dqwKG+JplvIj2VAOmIAtDl
         nFrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112967; x=1797717767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
        b=aqvW+Tc61rVLR8kzKnTwouzg26kKseFH5eaaLMsgt0v0HPZqeoRk0U9sGijI7xwCmi
         jujw61LcFmL8mUodyppP2/tNcCpl8K0c11SUDA0zuygbfCiffOV/NkNO1yIvDzTEkzkp
         RqA9vmdM9bioTsoZmsv8Y7pMl3AkFFlolyPgBE45HY25SFji7KFuBmdoLzKrDmkLH9R5
         wQnJ2pv3aWFdTnovoDOfSD94i91PXWXqFwyjPhj4U0NVt/IeupPK0fmamVQgjIwB4j1Y
         JMBpunuHF1Ek2c0NrfMdjdvQQ1s2AVTfwdIxCc3cAGSqCF7wnWEnb/yDZt0WWA13l3NI
         xqMQ==
X-Forwarded-Encrypted: i=1; AL+hErE/bYd9biUaEMC8TNb1tq+RxnUWtFd2Y5QoAjHC08wT4SkEseI7nXMXZHris6UoXx2j8TOtdH4zJLwPWj0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gygCGbF6OEkPxX1deI/XH+WonFgwxEnpk92S/oAQ3/1WVdLbq
	IScuO16Lr4LXnYhTOEHRMmb9nW+IQFrVBM0PhMRIjpGPQZOwfdDUo7ur
X-Gm-Gg: AZFdTZfMCSMlsFLEg2uT6C+nSqRRGVzyZ1kb536Bar3yRd+BcFjMh7Qy9E58BQD8UUP
	lw52Ey+bK6x1MrcQ5oUBxs1AqGGbLN0rW+u1MbTLqeYtRJrNBbcigqeNJLCG3qpCSvdbxLEbWeS
	fj4R0Mv/CAb55iNiIZGaVfWKNLQgi4ydQUde9lLBwkT8cIGqqqO7Ayr7Ss50Z7pFpNFgB0bah4Y
	Hd/1ca6whhQ4R9eXxO2gLQB4TkvSOtb+7fLVwMJ1Kmv9Mwzqk2il3l8I/5/cY5BOo89dS1GKHZb
	xtXzTsa0jE3OTeMsO0tzYrDpt+1I47FyNjkSqI4eT8w7yF3JtCGKI7LM+GmgCZv61Ru0hrk1Zr9
	kRB5OKQ2J51SljawsDQ/7DHD7HBugYBxcnnfur+Kk5cxC0BzstHmb/WPw6DeUUr1UNiVvXMUkYt
	jCQVNPfaz2bYUvUaePuwXgvMI0Abo/aFqCTEK5gVL9Hn7uRRZ+NVslauSRF2B+Ki19n1meaUV4e
	4LrC9pOjggIHpF+EFvYJom4LuftsII4gDa8WlSyjAZH1oCgmfGD9QYXZc01lzTUchgk7NUkevwu
	a2r2/aBSYwk2JOuJXHbr1UzTHSyCRmSJPxrhX4fyqIrTw0037A==
X-Received: by 2002:a05:600c:1989:b0:4bc:1525:74a7 with SMTP id 5b1f17b1804b1-4bc3507fd98mr46240945e9.35.1797112966581;
        Sat, 12 Dec 2026 14:02:46 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:46 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 07/16] HID: ft260: uart: enable flow control
Date: Sun, 13 Dec 2026 00:02:13 +0200
Message-ID: <20261212220222.26874-8-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

The FT260 is a full-speed USB device. Interrupt transfers poll at 1 ms
with a 64-byte max packet size, so the theoretical UART payload ceiling
is about 60 kB/s (~600 kbaud in 8N1). The chip advertises baud rates
above 1M and small transfers can work there, but large transfers are not
reliable above 460800 baud without flow control.

Stop forcing FT260_UART_CFG_FLOW_CTRL_NONE after termios setup. Honor
CRTSCTS (RTS/CTS) and IXON/IXOFF (XON/XOFF) when configuring the UART.

Tested at 1500000 baud both directions against an FT2232H with XON/XOFF
and with RTS/CTS (~2.9 MB transfers, no data corruption).

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 7c3245a76b89..412efa4ca84b 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -1860,8 +1860,12 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 
 	if (termios->c_cflag & CRTSCTS)
 		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_RTS_CTS;
+	else if (termios->c_iflag & (IXON | IXOFF))
+		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_XON_XOFF;
 	else
-		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_OFF;
+		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_NONE;
+
+	req.breaking = FT260_UART_CFG_BREAKING_NO;
 
 	ft260_dbg("configured termios: flow control: %d, baudrate: %d, ",
 		  req.flow_ctrl, baud);
@@ -1869,9 +1873,6 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 		  req.data_bit, req.parity,
 		  req.stop_bit, req.breaking);
 
-	req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_NONE;
-	req.breaking = FT260_UART_CFG_BREAKING_NO;
-
 	ret = ft260_hid_feature_report_set(hdev, (u8 *)&req, sizeof(req));
 	if (ret < 0)
 		hid_err(hdev, "failed to change termios: %d\n", ret);
-- 
2.43.0

