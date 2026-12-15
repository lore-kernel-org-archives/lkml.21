Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321650;
	b=B2f5MV5zCJ2qalPl60VYba8Xu4Hu1jDpafu3mGbJ2Yc1s7VyJpKPG2mAo0WgupEsTVzF
	 EdlWcpPK803LP54kd4Q6vAI4HAQBbvfEIYLfYZmmLVMDbmIwO5wvskAOXx8TPzJ6RwFoW
	 gCAM2cQnqXcu2mG9qXa5RrBDYXIc5fE4FhVGySSbfsCCumq2HHJKRBVX5veozuWzefQTD
	 yWHiYoicc7WxxL67FfH0lWxpps/NWQ3YFi1kDKXg9vINktj91/Gp1HO7ifLfrXty2szaL
	 q8l32yZaK1JJRx3XQPQMlF8cvsF3281joy5Dwx6gFHTUs4y7ldUBgcqYXLlDvig0QwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FZ4vZlJV/KbaopOBYDYnIYFTmgO/Qc8WXxWXfrPijfE=;
	b=Gcah+xDu6P3q6CVo0EszwFBEhIYtleJapwTQbt/kdZS9735apmSmjoaf2R6TtFu6gkOV
	 xwEz08cDTIvadIj1ddlJhu+WJCd6GEpKb6Rvs6aoxKP0Zp/0BS1nw4Y0NW4DVXb1B4cMg
	 oO1GKcwMQ2OZN6FUDVm8onPpNMY2Xzpg5hQDp/MJJZmPfw1U2Z01eqFouM4G7L6Xv8DaM
	 v+orR551tdAYmzDJBSpGlX4A6Jng5Hj+EA/jLyLtnEmlnbMO+sb0zlxwc1zYJPxDVav3s
	 yCmrek0NUKT9REYUc67VE5qB0CKc4DHf9mq/ZVq28R+KVfEU1IZrE8BRBaL3TwyBOHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfYTvZb0;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F23606A6AF
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F23606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfYTvZb0
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86473d9d91eso183236a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321649; x=1797926449; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FZ4vZlJV/KbaopOBYDYnIYFTmgO/Qc8WXxWXfrPijfE=;
        b=jfYTvZb0Ueph63GBXHx92LV/oOZAdKsL3k8WYqYjOYBRl9i7lWLcvi+D/UHtJ7TNe8
         sbaz1wrurdTcVd1dWy+gICZtmNQzcPAqHCu5BmLE0hKc0xWznJkCc7pK4aRkNlYF7wJ/
         Aao5ASgfnBSLRHU7JeGyJhd8ZXISzRLmBzqaPN4eLSEysFBEOeFKDhB3nLfnL9HG//Cd
         ss+dlYgpQmtNPDPxUkB2LHyWpMRuFkCpZQKVR0EjD5B/yciQMpVO20v5rIybrfDylS3q
         Zc+eCgvuzekMX64CGLwBFpN+AqDEMZeJxsa5CelNLJDhX1ATlDQ1JTSd6XMbuhTfvnSl
         ROlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321649; x=1797926449;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FZ4vZlJV/KbaopOBYDYnIYFTmgO/Qc8WXxWXfrPijfE=;
        b=oCBpG3KApkJSrmdWM0TlV6Tfq1VnM3NXrkep0WWJe4f46ETU6DhK7IxCuXxhpELVbM
         4cdTofsELgfLGdrRJqJOc8EPd5yh7hYc2dyzWdOPsykn4GJAGQdPjraNW+0fVJu45ZU0
         WR8svWCoRPpmi2z/ccmCfKsuu+rm0f75GTRYgeltCWrMabbV162ccr3ZA00zV71azpXE
         D1US77MKnbOL3UidEBy0+BSdt6BrZTvG8+r1v8pOht/UsjYdkfGX5NV5k9vsFd9N1Cc/
         yai4zFnyNqirjYhpUbV1c7T6CnBd8A9WCgmeWmj0psu8QBB/BKahtwqbmNXu6KNU9Ja6
         8ErA==
X-Forwarded-Encrypted: i=1; AL+hErF3ALvbDDRD3PrCr9++rbSr85VSmXXIe8AqfWTQI/yXJ0HntWbJkE7zb1O7nr1v2H7nYc0w0NRgxuxFnt8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UO6qivADbMVH+OtYBJeyQp4saK8zTDk+PB3ux8ZWFxymtF5r0
	EjgP1y7C7QN875UGrq/+obqDenxuMRyVLCYALk6E0u38HGhnfLtlJmXc
X-Gm-Gg: AZFdTZc1AIVklkTMyHCsqsfug9dqxi7MnVbBKBKn/g0hytSqNYwOP6mA0gA1vBU8cwA
	MeCQh0JigceLYUD4MNgTWkByuiBqpQ3Wt8Rm2IZprDUAK1GZGnCxgKoOVKdr8fh+YZxJZDJ2Wk1
	BmOpY1590fbBOsneFNN5rC+AR7tbkE8RSceXvIulMVqNzda3CFeiQ71rX5tdKvfpbWK4RxXbt10
	s912NKLRxpkA4tTLr8kmqTn4pBdPeqb7IEXNih28pEbuG/Ep1kbnQbFdabxBaV/9Nrc1WNqG208
	By3Y+Q5VnwZ488irfuYDzRNucie11O+3W5MiMTwdLhPxhbw9hPw9V41Cx+kX3KiQE+FLW3qSAe4
	/iMKzPEShSj0Urc4m6ZRBjWvpHBJ2ujTwEMYIW5JXk3pSH3koJ2jApXIhym4GxUWV5ZMh62qjMU
	f5FPD49DV635dN4ofIpHY+eOKpBzM+sklh8fDwHlzfbMEDBLvgniWpfyNcPPm1vxDmFSvS3YNLU
	PquVqpHQR0G5tU9qBYBj+xkcA/hprs2M2Quk2MkG2H2Yw/U+JtNK9FxdSh6sN3VwcVXbPJ/vPVc
	8CIXhI0L6XKfXZPFHLA3YB0X/F+N+7jk0D6umZBCMAArEgVdy0cOmexyO6RvCIMmJZ5TgQTNQ9s
	lqiE6jtqemxOSOuSHFKC0Gx6sJ43KXZoKoULOt2br+78dOowXF5HxN/XYCU0no+tsvWBm3nEb5X
	LkFhAxULHYTByzLMkFo1NNlF22bAvn0ENJTTVvLNFdhDUeNzxbYvu4yCK7P6oONSRdOVXjc6P6x
	Ptl
X-Received: by 2002:a05:6820:628:b0:71b:82fc:ad97 with SMTP id 006d021491bc7-71c623ca455mr8486228eaf.54.1797321648634;
        Tue, 15 Dec 2026 00:00:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:30 -0700
Subject: [PATCH 05/16] serial: 8250: replace both RX trigger callbacks on
 registration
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-5-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

When a driver registers a port over a matching slot, rx_trig_bytes
can invoke the old driver's callbacks with the new port's private data.

__serial8250_register_8250_port() removes the old port directly with
uart_remove_one_port(), bypassing serial8250_unregister_port(). It
then replaces only the callbacks supplied by the new driver, leaving
any others in the slot.

Copy both callbacks even when NULL, so that the generic handlers are
used for operations the new driver does not override.

Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_trig_bytes handling")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f47a31dd58d4..78ce89668474 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -821,10 +821,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.set_mctrl = up->port.set_mctrl;
 	uart->port.get_divisor = up->port.get_divisor;
 	uart->port.set_divisor = up->port.set_divisor;
-	if (up->port.get_rxtrig)
-		uart->port.get_rxtrig = up->port.get_rxtrig;
-	if (up->port.set_rxtrig)
-		uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.get_rxtrig = up->port.get_rxtrig;
+	uart->port.set_rxtrig = up->port.set_rxtrig;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)

-- 
2.53.0

