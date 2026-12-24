Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112437;
	b=Zu/gfleerFTpInfUsZWeXIUmwvUN43GyPRAqR2j1CKhz9D4SyqeSbT5YNoU9i6hzEP1M
	 +1ooS6G21N3ckpJ4381+WoqGl7ZwHPJQUe7vxDEPn9rgkvp/zo0+j3YUXXVRdHbt7j9On
	 mWSXjgxS77C0GsfX+OW6Mi9ggbDXUGU9hk7hLNuvoeBgECzdXBV8hJvNcNx4LF7q6tAcD
	 DWlTx82C46maX2wxpD360fMuUf40Tx4Mp2e+PJhs9TLy6f6I2w14byR9+6HPfxI7Tqnj1
	 lfSGbHXxtD82V63IaptPKPzNruoDXNuVizRRl+Movnlf9unF9uy8Wp8F5OPtsrRJxaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=ML3uPa9tq97YkbOA1M8nCykt4LJqnjpjo0dEmQkaG3o=;
	b=X1caFhub7WAHJZ5FB52FdVgyjU00U+jL0tCidDLk4WOBgAXZoyMRzfDFORMuA2fLVDGl
	 ieZ7NA+qt6JtpZ72w9Xvb20rjqw6Il7umcx5LVle1q3uLBbZXE8KIS4tvpBeU6bEhc/Mx
	 HVKFJbj9KhGglsGrOGjTPE+EfZ9wcuwbMKfM4Mn3T0C/murwPu2plZvgAgArSh9O9/R48
	 Hbu+uMZC4fpgKyWFmYp6dOOpwjUqBmWS98r6wNDfKP+pF5CQ+wGga67T5o9PfXeQH87Nm
	 n7X1i4xSLzC2nFSAAhiM8ZYmfQsKXUYBfdqVrtw5en/K5N5r31DcxIikBdyx1Ty1Z3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8tTgmnN;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C931606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C931606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8tTgmnN
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f156ce1844so1590691b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112437; x=1798717237; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ML3uPa9tq97YkbOA1M8nCykt4LJqnjpjo0dEmQkaG3o=;
        b=B8tTgmnNcqRN1XetquKsNX2VEOBSnQ+nKVkvaS05mR7J6+SPC2O/vGErKGmSDPW/tT
         +KfybrOsOsFJ0CxWQUPYcfbjfq0EfvUiyCO8Ghs3qU8TrH2pDStSa/Vr0KEU7v9OjHqs
         0ySeZHVYrfyzp3ZyyBuHV1bqm/pQ2sQtLmAvsmKeXY8XhRxs/TpdKnctR4vmDTL8EZn5
         mW66cbVGnIRdpjqxkXanawYxZjiL+Tm+dwJmWvpVH5JSCLc8it/jmkdtCHH3+yay+VrT
         9fdaCOU8FBRTWoeFsCV+rwOflIMEL8hdqx+Hkpwhb9WcsgCl6y0IxeF1jGC3ZqiX8hYs
         I9eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112437; x=1798717237;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ML3uPa9tq97YkbOA1M8nCykt4LJqnjpjo0dEmQkaG3o=;
        b=TGNjsOPP9FchgDZs+lmTCQGQe+ZkLX2uxzUkXwDF7u9zrs0rmseYn1+PhaVNuR3ouk
         vfpL63HA6eSlZWPfogq3OWyh+4LPVe5gTa1UHscfmTTyMeizuQv4D8KatVLOgbDPrEe6
         xSutqL6JASZLSIq4KmCvYNEeYazSUiHLlT89aO/E6X5wal8Bfx1PVrE4fCOWei7WOwv4
         vT3uTFIAfaTjA37DMl2+78CdDW+IOGCpAJ5Wwe/VVWkQZnebGcU+orUQP8D0+st1hNLE
         N7Sc3PZgV5+QNmbLF+BTRopMOgc83uA4HAOy0AR2VRv9DAyCQfIadhmPs4FT0aNGBmxW
         d4yA==
X-Forwarded-Encrypted: i=1; AL+hErHsNFLXgdQ6dj0xWMDXZRPi7zEWgi1IX9v1eM5hLRI7QRhZd+plUObzqUULSzlOq2aPZ1XGK2NR7XHpV44=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH+dDSvib5YHnHxtMrYQC4wOkSi1hQAqCy75tTpX8kVAjXpHkM
	HwqlNQhBiCWCJScKDh8RRPaSsfUPd8fLHNoeC1MKR5fJ8FQVigE6n0Ue576U7GWR
X-Gm-Gg: AZFdTZe/ni8YRjfo5mKyonvDW3waSnmrwlNSIVfsqeRTm8AZdsFgY8F14SvTUdspot4
	PcBi35t17AJDp4S4RIUMBE0NHJgnNaTu7qx6yTVjqlsr4Fu2OI5f/cp43M3AxFcTI+sYl47IbXp
	kUG0P2yaKF7qCZiG07P7LMJ7CXBTyyYEYf1VPSlZP30iuGFy6j+fCerZ+f/1HszC4RWZqSETMd6
	SD/Qv0D/laOGL+jlpPHALecUUncjs4/AqG9X9NAbuZ+NMP+murScVEpNooY3IfzKMn7zGOWJMgZ
	dAjGF9RFdPgiMhyXmaDeSHR/ZkCLuSHhHsbK/l9cbw3QAp9zzBCO8w5rBE6zvx29LCeb9CkNEC4
	uUdfGm6LMo5SVU3Yi3Nu8GUTvebjCsNDyVKJWDprMJseAu8iniWE0Hx0VRJZ5zG0c+3Jt1Ri0lr
	XZAMzVTFrK+Mbv7FjvmFV9UE4BPdMVG7rlRJi17qJ6eB8VJrIAOjrOsqTptzsYPQRSvrKB5/Tbi
	V535YLXZJ1BYASVIGRlBgQ86ihRlX14l1qcwLSPXvOVGazys8G+WF7p0y8L1pFWLP4iMGPH87E+
	7qCFCmXe1aGjQj/IGI1JDzC7AG2YQvIBQbYjkYDKOzBahVz4cvrfXgD3zYV/hw==
X-Received: by 2002:a17:90b:5906:b0:3bb:9913:8d72 with SMTP id 98e67ed59e1d1-3bbbaeb5614mr6728166a91.2.1798112436521;
        Thu, 24 Dec 2026 03:40:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm11658541a91.13.2026.12.24.03.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:40:36 -0800 (PST)
Subject: [PATCH] i2c: viai2c-zhaoxin: Stop the transfer on FIFO mode timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Hans Hu <hanshu@zhaoxin.com>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:40:32 +0000
Message-ID: <179811243231.3895161.2239576132741644856@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

In zxi2c_xfer(), when the FIFO mode transfer does not complete within
VIAI2C_TIMEOUT, the function returns -ETIMEDOUT right away. It neither
writes VIAI2C_CR_END_MASK to make the controller end the transfer nor
clears VIAI2C_REG_IMR, unlike the byte mode branch of the same function,
which does both on -ETIMEDOUT.

A slave that stalls the transfer or a lost interrupt then leaves the
controller in the started FIFO transfer with the FIFO and NACK
interrupts still enabled. The next transfer can fail with -EBUSY in
viai2c_wait_bus_not_busy(), and a late interrupt can run
viai2c_fifo_irq_xfer() on the message buffer of the transfer that
already returned.

Let the FIFO timeout fall through to the common exit, and issue the
END_MASK write for -ETIMEDOUT from both modes, so the timeout is
handled the same way as in byte mode.

Fixes: a06b80e83011 ("i2c: add zhaoxin i2c controller driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
      f8160d3b35fc i2c: ocores: generate stop condition after timeout in polling mode
        - same shape: one timeout path did not generate a stop condition,
          leaving the bus blocked; fixed by sending the timeout through the
          same stop/cleanup as the other path.
      The byte mode path of zxi2c_xfer() itself is the in-driver reference.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-viai2c-zhaoxin.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-viai2c-zhaoxin.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-viai2c-zhaoxin.c b/drivers/i2c/busses/i2c-viai2c-zhaoxin.c
index 9ba37a8f1aa1..98e9f64a3b11 100644
--- a/drivers/i2c/busses/i2c-viai2c-zhaoxin.c
+++ b/drivers/i2c/busses/i2c-viai2c-zhaoxin.c
@@ -167,9 +167,9 @@ static int zxi2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 		viai2c_fifo_xfer(i2c);
 
 		if (!wait_for_completion_timeout(&i2c->complete, VIAI2C_TIMEOUT))
-			return -ETIMEDOUT;
-
-		ret = i2c->ret;
+			ret = -ETIMEDOUT;
+		else
+			ret = i2c->ret;
 	} else {
 		/* enable byte mode */
 		iowrite16(tmp, base + VIAI2C_REG_CR);
@@ -179,9 +179,11 @@ static int zxi2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 		iowrite8(VIAI2C_ISR_NACK_ADDR | VIAI2C_IMR_BYTE, base + VIAI2C_REG_IMR);
 
 		ret = viai2c_xfer(adap, msgs, num);
-		if (ret == -ETIMEDOUT)
-			iowrite16(tmp | VIAI2C_CR_END_MASK, base + VIAI2C_REG_CR);
 	}
+
+	if (ret == -ETIMEDOUT)
+		iowrite16(tmp | VIAI2C_CR_END_MASK, base + VIAI2C_REG_CR);
+
 	/* dis interrupt */
 	iowrite8(0, base + VIAI2C_REG_IMR);
 
-- 
2.43.0

