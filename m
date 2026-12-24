Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112017;
	b=X/i1hWl4godPw6vBup+PQylPvWuYneyQ8VRoJDLcRgBw4lxRlNr/wuUexqUTEofvIgAa
	 gaaKUIAJxsS4nzEU8UCczMPmpmvAwLpJlrpQnjIhXc05XklvCHyWS8G+mD/Iu++OxYwnk
	 uc50FmGi4/LVvhrL6D+dDiJsW4cWxTq0v5kMKAJeeZJPJFLEPhP4jNeZVzqU3WmL7l7M6
	 JxD64UWSdk/3xn1LrmoBc4aZO84qx7lzAPysjdBf2XtUSdgGv53jY9/xiUick0FH4f84d
	 2IHD0BD1MxXXYjcg/8ZRSPudNkWLzYVVzFhorTk3nBpcCPeQcTFEd3ZlA6IC1SwoiTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=5oDAzGaCnk308ivzRzCeztZ/8n8RtBX0pxLGzRbphi0=;
	b=AyerhMWVyUD6JrK1lLGmvwt+bdzK2Et71KG4WG/7TXzgsNr9bmFFWSXjyCT5YggUcFY0
	 MZ+ANRlt+JhhHclM1tnxVfO3UhdXFrj0IAlXXOVM+a7XSzQ4gG4wrLzWPVcWGi50xWQ9R
	 9w/hSWAsP6QEqVJ89CC6iaWoLS/z7KXFf+MOQYIa6v6ayN3Ui9iX3z/d0y2yp0Eqz/iIf
	 txTMVgm9J5v6jr9GoWrlkCVaDXZ6ohPLuLDQAp11dIRlVYcDoWe7iEFnRhPIBR3rEAu1M
	 hLtB+/2ehad/OQ7LyEJxTThxicpuzq4zox0OgvxlvV0p4HIUuQcFyPPBwLJMrZ556aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2OejW7r;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15CD606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2OejW7r
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7309e15a4so24750995ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112016; x=1798716816; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5oDAzGaCnk308ivzRzCeztZ/8n8RtBX0pxLGzRbphi0=;
        b=M2OejW7r8DrSdhkBmt+O8toqOwF0lSaw4sLTcZYrwtPEeka+5YIJhgQ9p2cyaYKUiY
         4W9qYPgb+7aydC00gH3tWcd7wyfMMVjunMphsmsaUBs1D6s9bIAllOD30+4v1cLkVZWC
         DAsNHuUHbvF9vmSzZlKnk7OaqUqoxemKS8ZVIdgzd+dQEu+qTItYG+FTuQQCDWofZfO7
         wCDeb6Ta9kNIDfd1VlP4XiKrSpmx+Oyo/gYoCoORDL+2Jg/ndGX/tYFwD1EM0uRh6Fui
         8lLF3waANnU29Qe4KDxWqRh36P3JHxrjcX+lbGI4Tz21Z6mWP44bCx2C/GdDnRFzSJ48
         mSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112016; x=1798716816;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5oDAzGaCnk308ivzRzCeztZ/8n8RtBX0pxLGzRbphi0=;
        b=w8mzeCMZ3AgIZoAcXNVHWPyVsynWsTPVMsFmUu3LPSffX3aiuuo1Ut3puwD9bYhWGG
         2nLkuCF6U0JOoIntxYAlM3uaMaw6z2mbKFCOirHwL+06O57b0C/7uSBHQJfKIH9KhuB5
         WaSLPNATmhd/FJn0fheRH99TFZdhmBarqiBLb0hoj/hQL86OVU1yPEocmRcHnUGUgsas
         Y6uy6bx51A47JQSBsgckcwco2gs4fGZ4uQrQ/E73X9LfeEYQwjBmV0hI8vw/QWOb/505
         vZfVYqzWdy9n3m5z0tdqYg7lupieOnjhto0sA1wRkCxa39/4n6gpUrVjvntfJieybYi/
         lVqw==
X-Forwarded-Encrypted: i=1; AL+hErEZIr0ZlZ1oGk3EJkwuVkivKHjdQnF5ZjEf6rWS6ogd3+LZP12OIKZ9GZHCEp8RvUJxUy1TJhI7wQOcZao=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNiv7U6HxoYzUY/Q0nC6nXHXHpNCgvXKwQ85W+EvwR15h2xtXq
	ZiNpvEd2BHAPnf6+kxpmDBnfW4ugzs2MG1K81ofWwKmRpOxY+GflRJ71
X-Gm-Gg: AZFdTZdmjgZd/MPi3kFMl0u4Wx/BQuhyMPuchmdqtWF00Cqkz/+l40E5OXqV8XIg7Bl
	nU6X3C3izq2/IxAOGDyYNmHpQVCvlISwLL7eB2kvIiBSxt6wU96hjYjmh68jKK2IfEjWgf9ssRh
	emvqAI2zj+ANC/H60rdKE564yLZvE35sphOwTD65sOEO08JzZpUvHlXxCxKUwtX62/Yitwr2vDS
	3rRBTPtPatn7sh76FGdBi/ymUS2PBGKMWkGFeHScSzO6sXFoX4lVyJxXq4CVlHWa6ed7s6NfoJv
	wyiPXFBUdbXNlt9wMEi7+xKZJWxxuZb1IHLLcxV5quxF8kVQSdwXEux2MDEFJOQnIoDtf0aRXnL
	BH00cazF/0fXlEdd2lx2lpCeouNuSB83kpqY6cdSH6e39iRNwUYGEZY3a3PfUPa4nFsPfT+xGyB
	ntcJHni8bkW94O6mPVGk6sfIo1sBET8YTcr0EOTTi27c2CF5U4BN/vWEKudMk3cDtFMjZOe4L3H
	uRHuP4NY5pajArr96XqzNMtGgKhX4fvZ6bfJ03kmQuBK2XnRXTkFiX+WLx394AKYH+Gy783yIvZ
	vFKVjzUPvA8T77Z6JxivtNs9C2uNSzH89D/sTNhCtc3VDZzrHFVHaAm/T4L6BQ==
X-Received: by 2002:a17:902:cec9:b0:2f7:649d:2aa7 with SMTP id d9443c01a7336-2f77238f317mr87022365ad.53.1798112015876;
        Thu, 24 Dec 2026 03:33:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm60808325ad.18.2026.12.24.03.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:33:35 -0800 (PST)
Subject: [PATCH] i2c: ls2x-v2: Generate STOP and disable interrupts after a
 timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Binbin Zhou <zhoubinbin@loongson.cn>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:33:31 +0000
Message-ID: <179811201139.3891902.17128781965439826554@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

loongson2_i2c_xfer() sets CR1.START and then calls
loongson2_i2c_xfer_msg() for each message, which enables the event and
error interrupts and waits for the completion. When the wait times out,
loongson2_i2c_xfer_msg() just returns -ETIMEDOUT. It neither generates
a STOP condition nor disables the interrupts, unlike the error path in
loongson2_i2c_isr_error(), which writes STOP on an acknowledge failure
and always disables the interrupts.

A timeout happens when no event arrives in time, for example when a
slave stretches SCL longer than the adapter timeout. The controller is
then left in the middle of the transfer with interrupts enabled: the
bus stays busy, so the next transfer can fail in the SR2.BUSY poll, and
a late event interrupt can run the state machine on the old message.

Disable the interrupts and generate a STOP condition on timeout.

Fixes: 6d1b0785f6d5 ("i2c: ls2x-v2: Add driver for Loongson-2K0300 I2C controller")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): timeout path did not generate STOP, leaving SCL low.
    - 98f2e9e6d6f9 ("i2c: iproc: reset bus after timeout if START_BUSY is
      stuck"): controller left busy after a transfer timeout.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-ls2x-v2.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-ls2x-v2.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-ls2x-v2.c b/drivers/i2c/busses/i2c-ls2x-v2.c
index f99af3fb8a96..7e4e34b2d3f8 100644
--- a/drivers/i2c/busses/i2c-ls2x-v2.c
+++ b/drivers/i2c/busses/i2c-ls2x-v2.c
@@ -381,8 +381,13 @@ static int loongson2_i2c_xfer_msg(struct loongson2_i2c_priv *priv, struct i2c_ms
 			   LOONGSON2_I2C_CR2_ITEVTEN | LOONGSON2_I2C_CR2_ITERREN);
 
 	timeout = wait_for_completion_timeout(&priv->complete, priv->adapter.timeout);
-	if (!timeout)
+	if (!timeout) {
+		/* Stop the transfer so that the controller releases the bus */
+		loongson2_i2c_disable_irq(priv);
+		regmap_update_bits(priv->regmap, LOONGSON2_I2C_CR1, LOONGSON2_I2C_CR1_STOP,
+				   LOONGSON2_I2C_CR1_STOP);
 		return -ETIMEDOUT;
+	}
 
 	return l_msg->result;
 }
-- 
2.43.0

