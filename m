Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388014;
	b=kSydscrqnqhEkyXIGGLLLDnUONVOmkKNyCtgPpoN6rYY12Vy84VEHqTh++EmNUDgxeJa
	 SP+QM1ddjCLiBqNmsZevHILJlulvKcT7UEmr+rWI7GE8SucZ/sEgOgXFjl36I7KfjVM7f
	 fqo/vtLquF0+P6P3kJKd25v0qg99u2HIMZJBpqEZypWG2Dm4W87kUETq9fBznoIVppl2J
	 lgxMsfE513u++83ApaP2/wCpsA1ljszuDx9qBNUiKlNvE22ajap6C9aJHpecM+h5RtvF2
	 ahb/bhW3vU10VYfQurqUvoe7kkTxLrjlCtTkIOstgBr9pA5+AaFbm8FOoya6TV56tUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=g6QwwMyT6LJeic5RAjKVkDVo0He4TJIw6rk54p1k/+4=;
	b=pq4U9FtD/r2UyN0o+9ymSoA7/Mekw5bJuGqrqYZ/JnkhKtFeKeE4rD10TQKgrtjiP4qO
	 k+94Y3IkuayU+vbIMYecrJjBjhRddZEOwNCPoTbTyPTlpbs+guaJmgHXwDqLyIL1MknBX
	 9gR9chutliaSrVEEVO4kcJEEIhmSZG0MgCN7yyXodyQ65EQbot0UkxjtbMIFKy6M7ZtWv
	 8aymVnFOaBYDLiQxeOz2XIplHr1uY9bN1GkPFJSN8SbCsRW/ks+T8slvhhRUAxpztS1g4
	 AJgxnb5kq+/m/SXOTlhWg/+roUF99bRHAVD0fCeTVL0y4FtcU7Zg+du6IUyTuOUDfcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPulG3qh;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1A9606A693
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1A9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPulG3qh
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86473d9d91eso721013a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388013; x=1797992813; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g6QwwMyT6LJeic5RAjKVkDVo0He4TJIw6rk54p1k/+4=;
        b=xPulG3qhh5rGXHg2BbXAZ8pR0antQu+nnyNjk0nwtFd8LqV5At92Bkkkn4xO8dcheX
         JaEjFJFyA1kZMUqo3EzFPWywQFLTxdziBB/8L6Wr4frt3zL+RJwNUl7Ng4cUhd/LvBd9
         fqqki3s3r5TA9dupF5bmpHfsbo+01ag7rfHusXJRdWkY3jnq8c/hzw0Z0y/YDQvotGLi
         ERAyTa38+W4CW6mwDkl9lrGgI6zkE9CX81fAG3YhpTq8de+Eg5PModxPmTo1oBEQnR6y
         lkuv/feuxBHaa7DdFmBBshsVLolCSoT3I5p7ZYG16cq3/FokFNa5S+NYdVn1ftzqalax
         69qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388013; x=1797992813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g6QwwMyT6LJeic5RAjKVkDVo0He4TJIw6rk54p1k/+4=;
        b=HxjLMVlb5MVg3jrCYLR469Izbk/Pbawl7oYjncd0aanolHI3dGyMX06aGDBw8agw2G
         +0rkuMjqSOCdzaHvV+JSzpABFimuMfAsKrTuLHI404oBdOqQmvg3+g9YF8umjdBaJfuq
         /IASzOUuy3M385js3M8ibdX88PdgD4WOYN31rcrmQQHYF7sAfD1U79xyyK6X3WkLsllH
         lgBkv6XSLxoDGfm5g0UMn3dvUZuMVPbVPA3CoPdHu+9/HAalh+azKh7ZQqC0YcFE8sS/
         bhBbcIZxSbR9qHkShfCXj9p8vnDc4b8Q88Ds0EdVDMI5rMm24c7ogf/S96byjFMnE9WI
         UguQ==
X-Forwarded-Encrypted: i=1; AL+hErE5c/KlZtqRiyT6GoyCbJnS3nbgh8Y3UCKChw1opAMDUVEN91Tln5Hyqonmq/1QdodHaJCfAYWzon7KPkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDtO3mGRSxdInM7gGkqI7xIHGk8IAZIvCZ6bDLLKb/kFnTNq0o
	UQEhduMKt4rFmBrxHJVXXWD+M5xCQdi36Xn+gSWR33BHwjQKlIIiF/SS
X-Gm-Gg: AZFdTZf9zJXcyYsF1K/Ylz8xHu888jS8pNacjMbbT4vCT5qHXkw22/9vviBMrqnpyS2
	LwuQeYNHz1OPL6aR8pI/qPlwmLW3v7yWLPtVLN+f9IEa9warWjlUnISaClVYlxlbajTFxltna5H
	eAF5VkG2XvLQ7FNsqU24jG3H0FgGitQZtQR29yko8g4PMU3TvD2RLTq1r3P/t29zfNyjYmolj2l
	Cl3YGA0qz+EV2qmhiM9sZUNjQx00USTHQXa18Z2p/+zN0Iup+WkuTo4ubvufWAoa2Na5bvDkaXV
	KjtXt5KTF9widCFE2XxFMxG4WtRa6MHrkm8ddpLbXSotXAk1mgwJtQ9OmJAMEwhlqOwjS9p1wXX
	EPDLwVaETPJ88eUN4AiVgKcCVgLMQbeuas1R9wbXk5Fi8nieHpZdzfkOltEglX0oFhiyr11kcEz
	kcpDUL5IDujbZH6MC52B3Jxc1WAAuK7TiZVf4L4sMd+Pe2hwwuKVV4dtLZ3VvJwF8mXym1SX5Kx
	0kexxXmp0VHyw1KRsoyLHq2e95ZemJ96MJU5JGKUKhiJj3NA+eXYWd5XrtrpPZGWIDDEr2HbMEg
	iHBBBajLYCViEV1EkhFI6je1QpMOY5MJriAbkApJRV+d1hgLyriMTwiUNjHrcHmZmmYwtlnTwbl
	ch5H++pDRig4ugLvaTHegkXL/DJFc1t1kNCRvIQ6izYGBPnzlrqIpJggDaI2Ob/poSlYrn5FNBt
	YquZI9miCBAwUjc66KrxNGqRodyh7p9TW5a4AmSz0H4XT8c+CzvT+mmZcoxX97isl7ApruedeT+
	qI=
X-Received: by 2002:a05:6830:719b:b0:864:52bf:5824 with SMTP id 46e09a7af769-8661cccd773mr626912a34.30.1797388012820;
        Tue, 15 Dec 2026 18:26:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:42 -0700
Subject: [PATCH v2 05/16] serial: 8250: replace both RX trigger callbacks
 on registration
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-5-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
index a052b0917dcd..2b221cfed8e0 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -833,10 +833,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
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

