Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701140;
	b=OvtZn5iK7I+5AwPedfkZCKZuLcDKchXfJIdgm9WiIWJPyl9flATEdi1+fr9DS+L2zXWU
	 XYhvNvfUydOdrgtijFs3auL+XVW8EwpYyfJP3sbZ1VwGFGG72HxLnu6PgNAgcHOXdKOe6
	 hcxQt55I1qiSA9i9q7tVXPBDqfB2oEfUekxdU6HMWKyVAuVs3aaV1BzKd1jmkgd3OGW+5
	 1wo/5VdKl4SHnMEBvzEZD8GUA+t+WY214fkPzBly8bXdjWjY8Ia/qfpVigaRyyogPUTnw
	 Iov6JqYN+PFxooeOSrIzJRZ8qTy+934W7NTUSBvM7fpDOci3l0oRGn2JoVdyOyG75UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hx/hmkWteb24fAeCfnYNKQ4w9aYxRBfyK64LQsCm/m8=;
	b=chDmYDWaFex9csS79QQtVtRkSghl8N1AR6Mua2aCdCWlbHWyfQXu8KVvWSDDeduncIE/
	 OSiJD1FfrBJUjMzzNucMzFijy5gjGW66okvHPTbZKkWVHw11aftcc7bxkbk0Ny0l90AeK
	 QGNKHUjx+xO8rcPEoebjMA99j3Ey9yFwqqYcLmBQw+xTUHXscJTdnYrDQVPQ6fYoBbdDI
	 MdA4s4KdKSXSyBgdpd63W7ariRHotyxu6AOKUnJZo0XkTIUIBodwjnalbRdRNWAVlV6p4
	 xhwps5pMQO0bfEsRUzxA+h92y5nIUoOitepAtDN+xxUn8zxlh4XXZBp9s2SoWL1KJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFqwJ8nP;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9953606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9953606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFqwJ8nP
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so25302285e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797701138; x=1798305938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hx/hmkWteb24fAeCfnYNKQ4w9aYxRBfyK64LQsCm/m8=;
        b=JFqwJ8nP7/a0Oh2nJleLlBtPURhMXVrcVVrWenlzunYenNGvMs9TV/6kU75KIV7kZ7
         oj2hTqIysyX5efyyr9/uu9vdwkHGnaQgxdZMJd4t/ZX3Es+dnrVvsaLr07YrHBofmKLp
         9jRmwhS47b9w5cHAXSSLxcVOQQalt12EXXvSZwnh9lf08UJMZ6XQyI6b7fsz6mf+GcOE
         8ZIUPjzNlNzK+H8YDRMlfxx2+n112RXialvXLbW7U8kRgfVGY0JKDph86IZXsrseI2Ta
         NVPT1NswcjV3iDELVK4W4dwz4/Xzk0wPhA+IgjHeKPJ9al5nEGZ7lvuec2NL1+dm+Ubf
         xAdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701138; x=1798305938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hx/hmkWteb24fAeCfnYNKQ4w9aYxRBfyK64LQsCm/m8=;
        b=AEyawOK7zjjYP3cPIodH/hIq8BjvSagsws3m+QoW6hC1nGCj9vwA+p6LVrjJ/RJfuN
         N7DaXVgwlGj1ho/PZ46t7HDzKkPYnjFzGa2sJtxG+MU6KOCWxiJOrZskO+RNAYV+0UdE
         m3tJ4Px6JT4z/q0LbqAoo02GCV9dKMkkO/6pGoPBGCB49iLiuyjtuRUED4QHlSCdUpm3
         rVA9Tu1vMVXiC/rqoYhX04vyRwGGb5CeBKZ1bm5X/Y5BySPQArT+zR1QjnHjmsgoJQHM
         sszTdDAlugWkKc28q8P071qRxt6SZyFffNbNFeMq5px6uXwQqIoLRlU6pZjXhUmOg9fk
         eMww==
X-Forwarded-Encrypted: i=1; AL+hErHqjr/Sfgj/0BjAdYYCT/fe0Nb+3mcthITb007ynuE4FVvch1gIHYXOq9cgwAdRbDAQTsnbJjLjnA1Kg7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjuQKY4dSjU7YgLPaa5tlOEIz21+zrGtaq4Web0BOf88qYlyOi
	VeUA8ZOKsE91cEYUPCgRMS6twdFZ4pvU8kfM1W0seLNJX5V3Y432/jCV
X-Gm-Gg: AZFdTZcv+HpPERizxQwfDmboWfUGDaVYoSTU880WheQvKO0tBAsBa2SLwenvRv385jU
	dLv1eVglGnUFfONg6Ez/FGHCSEFZJpts4q7Z/yDANVx00mq1RDilXiMTKlcolAq7I1He9VlkdAw
	i1ZUvf87G8fhWyOw2YHN9Xw47TFGBqw4gCQZsnykRiYKTQjvggk6kH/AQS9TT+sl/dgfeZIXXID
	R6VjJXWlUOK5QLCut4+6KO9vbIKeXSJ9tiKvg/joJfmgzmH7DOMDZNJCUnJBnE0CdxEa7eV5a6B
	bSGd7H7r4B/ytKwuZIj23ZHjfrZ4YAsji31YSnR964bPlB21HOgLkwxkRpik2U3Q9VTCh0J56A5
	OvEzHqmyhQq4wiFCrHe/4Ale3ULsB1cWvNqYahS5+Z6qHaKSjvBCj85JBrAlsPuPZeoZh1xf+2C
	UUYi8TtiNvPGxRxrpm2dkGKxTBMjsxq7Ggg8nici5SsR0Dn9500oyR53Cw662Xemt0nO/TwOHaj
	6u0PgWyoaQEoPQQ9qKfDt3WHxX0Jh/nOXu3Mb7bbR2R8cK5ToT54sfDl9IUwaUMdARAsi6n0bvm
	5td19kqMQ2cXFaTWQk4xgUUg3WwRkGj9wNFVQ45S/7dbVAC3Jqi5Bc7SrP3TBzp0bO0IpEqy
X-Received: by 2002:a05:600c:3e8f:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdb2567e72mr36030325e9.19.1797701138292;
        Sat, 19 Dec 2026 09:25:38 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm60728285e9.0.2026.12.19.09.25.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:25:37 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] mmc: sdio: Don't warn about PC Card CIS tuples
Date: Sat, 19 Dec 2026 18:25:36 +0100
Message-ID: <20261219172536.1359286-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The SDIO CIS uses the PC Card format, and some cards still carry PC
Card tuples. The SDIO interface of the Espressif ESP32 chips is one of
them: its CIS is in ROM and has a CISTPL_DEVICE, a CISTPL_CONFIG and a
CISTPL_CFTABLE_ENTRY. The firmware can't change them.

The core warns about each of them on every card init, so at every
boot and every resume:

  mmc1: queuing unknown CIS tuple 0x01 [d9 01 ff] (3 bytes)
  mmc1: queuing unknown CIS tuple 0x1a [01 01 00 02 07] (5 bytes)
  mmc1: queuing unknown CIS tuple 0x1b [c1 41 30 30 ff ff ff ff] (8 bytes)

These tuples are standard, not unknown. Add them to the table of known
tuples without a parser. They are still queued for the function
driver, like CISTPL_FUNCID, but without the warning.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/mmc/core/sdio_cis.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mmc/core/sdio_cis.c b/drivers/mmc/core/sdio_cis.c
index 0b818cb478cee..9a8adb3daeb54 100644
--- a/drivers/mmc/core/sdio_cis.c
+++ b/drivers/mmc/core/sdio_cis.c
@@ -232,7 +232,10 @@ static int cistpl_funce(struct mmc_card *card, struct sdio_func *func,
 
 /* Known TPL_CODEs table for CIS tuples */
 static const struct cis_tpl cis_tpl_list[] = {
+	{	0x01,	0,	/* cistpl_device */	},
 	{	0x15,	3,	cistpl_vers_1		},
+	{	0x1a,	0,	/* cistpl_config */	},
+	{	0x1b,	0,	/* cistpl_cftable_entry */},
 	{	0x20,	4,	cistpl_manfid		},
 	{	0x21,	2,	/* cistpl_funcid */	},
 	{	0x22,	0,	cistpl_funce		},

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.53.0

