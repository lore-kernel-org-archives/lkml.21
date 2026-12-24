Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112264;
	b=XVtqTrHI/hCJagvhrZhe5ccSOZfv0Ax5zKbpWXr6pXeaXO30wetsIzpe60QHIluZ66PB
	 AnRu+Q9VusVwGjIn108S7w6PBnKx//O6o9g5ihh+1wuMi2KWZ+P62xcgHS0sLbBRx2vjc
	 Pxdh6FZdO0oBvRFep8sVLZDquBaoN3d7c3/w0l/V84QaZO86aPZVuLhyBNcsvQurr1pB1
	 G5wBCgUwMK95e5rBaH5YTva+FLZqg8gjFh/Va/zHeiRUFOjZg9SKq1wz4aFY8C9EQR6ky
	 AcDD4LtJkOd5H6K0iJP84M32cysAExHF3B+I7zWGGPF3SjN2SIJOW4z877Iu7EdhowQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=1Od94xy/I7LXj/OEFabehiEdXUxVfgrAQZeHdA0TN5Q=;
	b=vcPr38tWkM9Pxlf1xMZTlsBmUfa9ElOk7neBmyeVRZzZlrpXm6nLvX/5ZeP0guIe7SOh
	 GCTzfL2j+j6GUUuaGQQ8KpDFpD4i1pP7YIQdMk0Lq2X/kvr3dl2riA2ay/A0Fkpy7Pvho
	 bu3crg9gM80a4qKAMbUi6rSVvWe0p2IlKJtzkyhUWjUqn0Dr4/DhBrrsJ6xy2j2a7l7lb
	 O/L1TkoJ+GgxIWExpmhrIqW0YJcwGaSCzQHfWk8FIbkeCjMGT5ldRq+IhRATFl/aB1fmc
	 pmaAaCjP7xjyyuRV+6WO5dRSt6E9NpmO+3o3NXfDVlwZG6T1zEbREG/utb3mcv/BjwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viajhp3K;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A683D606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A683D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viajhp3K
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1345429b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112263; x=1798717063; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Od94xy/I7LXj/OEFabehiEdXUxVfgrAQZeHdA0TN5Q=;
        b=viajhp3KKI16wE+rCuEJ7u9AJGQg1TMkfdpUoXl0+dueZo4iXyFkSIm6QKDF/M9Bb4
         I6pdUp0hBTtb/hU5GrIExwvThxkbQxqEwwk5OQW+YkbrawrkauhmIaoG3+OXbjpqb452
         Vl3s/sXofLQskCltNYzFmSeo5UDBy3Ccg2x03XbeO9BIfl3Wgzte2F80slLKcJGl1a/7
         Wh5c4FTCwAoYpRTjQrmQO+uPppIycQv9a+A0z6TSEuImjAWj7707EncbZmezenh/+ML3
         +xCu4HtpjYo6EM+TQqPY1imfjn4XMdwJqzL9VZrZ9rg2hb3K47dCoJFRY7poH7OF9F3o
         P0xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112263; x=1798717063;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Od94xy/I7LXj/OEFabehiEdXUxVfgrAQZeHdA0TN5Q=;
        b=Eq8cwbESZUuvd0A92ym9/OaPKiLVCURLD9R8X3ECc7rY8AwGvWOouxGqikwfsM16T8
         zKyQAqeGV4XpPxAj691q/t2mbmYMnDHZbfUE0dQJCNxSvazbpHo4rfriAJRFaPSlhBX5
         Zwin1rtuTevnLEmB9fpc+UMQ5cuRK+Af34o9YsfIZGA7DwS3dEhkpC3zQ3oG9tFR4era
         C2X8FsvADv/Ltl6tvjBDdtYMLMce3NeEZ5JTT4Ck0l/x/5e+CWiRlsJVqP+ORhFLP0IL
         +TaRHBbMMpc2RKOr7WX2zx6EKmuTkPHLXMgX/jr+HpjpTGERTex5oSk/bDrjwH8lzG4U
         nKrw==
X-Forwarded-Encrypted: i=1; AL+hErGaa8TdfdV3Ho/33YEmK6mhdP1qEWrO4j+jNUs3utsVZNY/Fry2V4jCr1PHxxdXVFU96xUQF3+EuPePI8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQpCMizNyq31/rJvIPS0S+2uwAmAS64D2kDHyaq0p4EBCDVyZ0
	GpgXAWstAa6MyVm8G+ypr/s0vlvwM51ddjcXG0HL0sz5F6RVCIEH/esC6q9sNGjG
X-Gm-Gg: AZFdTZfPZ6vQo3t1nsiGZSrFHWxsZypqcaQAos3+/mtRc+15GmnRPBuuuzR7bOx/vzP
	s0AW83zT7kgi19Nr/9yqdJV41/lLqvMdmHTjI/LLoa8QKHJLhnNlzy6aAYS46NYXspP0DuGKnNi
	dLR43B4Y2cDT1QIImf+HClF8adzmh+DIlgqIa9WXUaOu08oMAOodqJL9zFMU6X1pw72GWWUcFkX
	oP+O9qsuhpbj1/670yok6rGutJpLWuFmTlZCwzM7zEEFT7mVBRE7PTLNhV9xTbjvJAsGyk+bCB5
	a+GTwCoWUb2K5+0v33g/cAN1qm/POqkYFulO16mlBQgEXpZkxevgasM+zz9c5GANkfJtwbnBJZh
	KVxzjcGNRkkoH7c5/T+K0YWGekLExX+NhNAl4s6K35AWrBrnhwYquStMupdCXP/Rp3KesKyM7MM
	GqY38Hik8YlZ4ZPv7oHFLjVR6eSyBKN0FtPTf9XR4/byL/eWux+rNZl2dywhQ0afoizxSehicxw
	EGTYXg11I+bJQN3drCk8WL48iz+kVmD33gx5id9zYKJ1OV/oDaQhCyEtZvo8scybI503VkYQFXT
	+E3Kwuz/M6lpNHWwozKIt66CdH+cTRSeDYQZIKWgvGySMQLkMcvM/mX5zQEquQ==
X-Received: by 2002:a17:90b:4ecd:b0:3bb:a3ae:9d1f with SMTP id 98e67ed59e1d1-3bbbb451699mr7610868a91.12.1798112262879;
        Thu, 24 Dec 2026 03:37:42 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm23002919a91.1.2026.12.24.03.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:37:42 -0800 (PST)
Subject: [PATCH] i2c: pxa: recover the bus after a timeout in polling mode
From: Alex Guo <alexguo1023@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:37:38 +0000
Message-ID: <179811225892.3893601.9895985945747741274@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

In interrupt mode, i2c_pxa_do_xfer() calls i2c_recover_bus() when the
bus does not become free before a transfer and when a transfer times
out with an active message. The polling-mode twin does neither:
i2c_pxa_pio_set_master() only gives up with I2C_RETRY when the bus
stays busy, and i2c_pxa_do_pio_xfer() only clears the ICR command bits
via i2c_pxa_stop_message() and returns I2C_RETRY after its 5 second
loop expires.

If a slave holds SDA or SCL low during a polled transfer (used with
"mrvl,i2c-polling" or platform use_pio), the bus therefore stays
stuck: every retry and every later transfer fails at the busy wait,
while the same condition in interrupt mode would be cleared by bus
recovery.

Call i2c_recover_bus() at the same two points as the interrupt path.
If no recovery information was set up, i2c_recover_bus() returns
-EBUSY and nothing changes.

Fixes: 7c9ec2c52518 ("i2c: pxa: implement generic i2c bus recovery")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc i2c: ocores: generate stop condition after timeout in
      polling mode (polling path lacked the timeout cleanup the IRQ path
      had; same shape).
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-pxa.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-pxa.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-pxa.c b/drivers/i2c/busses/i2c-pxa.c
index bbc5a6141b0b..58a2ff372789 100644
--- a/drivers/i2c/busses/i2c-pxa.c
+++ b/drivers/i2c/busses/i2c-pxa.c
@@ -1186,6 +1186,7 @@ static int i2c_pxa_pio_set_master(struct pxa_i2c *i2c)
 		show_state(i2c);
 		dev_err(&i2c->adap.dev,
 			"i2c_pxa: timeout waiting for bus free (set_master)\n");
+		i2c_recover_bus(&i2c->adap);
 		return I2C_RETRY;
 	}
 
@@ -1230,6 +1231,7 @@ static int i2c_pxa_do_pio_xfer(struct pxa_i2c *i2c,
 out:
 	if (timeout == 0) {
 		i2c_pxa_scream_blue_murder(i2c, "timeout (do_pio_xfer)");
+		i2c_recover_bus(&i2c->adap);
 		ret = I2C_RETRY;
 	}
 
-- 
2.43.0

