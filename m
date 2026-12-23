Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012397;
	b=5p7g6q/lB2nbaZAqd3fA/YqYkiaREmCaBeqR0FTph5CVbKqbJdogz08tucbop6edGgtM
	 +5mbZpZOe/uTmgXEQ0gTwruYsphJTs6PwCevPcerT6dmzlhiLQE9z3GvkGy/v5GVgjoh6
	 hfUl/nSdUnHsW1KDsOSqvO+LBls97wRFLsdvcukwuVJoNJUfctRCvtL2y/CeEXkrk+arR
	 J5TsSShMOnaZ8Xzv6PsIAihBLmxJm7y1Ytf23UaKBFG9SiQ+OEjj1S3MIvBahSoRY1vcs
	 B6gn2846WNWkLNJ8weNcrzWkg+0ELYBB4khm80+PKvUIk5RxaXoJ5GwmiEY4h/vnkbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=9Jn6YOXuC7QtYOadVhUKapESEXHvI0CIdOv2i8a8CXI=;
	b=hXd3SENJFu8DrQkPvVtI6SaCKLMRTcLhaefTd+JqbKUmugy9aMNyfSr7zz2uz83+IMld
	 VF0tRlSe9er2Hg2DZs9OiQoBXtugQzYvK8IxmCykl/HGfScgLaj1ZveaI+g/dlnxGvkvm
	 wzuFMCBWB51RnBJNBxaTa4olHp1at1khrlcZUEApD5CIN4PR/a6N4I4CALLhSBIa8WuRr
	 mqE8AfX4Lkoe9Qjo1rC2Dlzj1dy81uH4gDbziykkiKWJj/5ysRiTjqlslgmc0ZbgVqLl5
	 z6QqhDTjPhH2ZZsjT9Enn9ItdCazI84NxUK8FqN81DEnHkGnEh0zdbf6C3NemBHfVSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3PcvTpd;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924EB606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 924EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3PcvTpd
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so1004197a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012396; x=1798617196; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Jn6YOXuC7QtYOadVhUKapESEXHvI0CIdOv2i8a8CXI=;
        b=q3PcvTpdEYaeaWFoiHD4FSpL0n94KCpEwsHULDphfNC+F/gjcbH83oF+RQntqxis/g
         Q+guQXePwIFwJuVSXqih/LgNK7MY/XcI0qjuep+PskEq/mMAV+K5SrJOS9omtQSthiyE
         r626xzE6rRHbZK+LZXj2ugWuyuZnsfXpplVXgYAdnjXlcL4FZeknlLi+HQ6Yt5UuR04O
         tJCAuZ1+rl9sOgeIATXusPwRb/JVRDQOL8RcV5aaHB+dJ6Y8mc6iBPFEeGGwEyk201ir
         HpGD+G+SUwdrJlr/y+nJB11cH7tlMkHNa3Suv3Gguodo6aifJY5v4/qmk3LfrAlfXiMq
         Gs5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012396; x=1798617196;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Jn6YOXuC7QtYOadVhUKapESEXHvI0CIdOv2i8a8CXI=;
        b=rplB66ZbJRZF4ssKxbQ6a0fv9z6b45o+7p4ItJ1CuGALizY5kCNVIzTIM4INeYPywo
         DAbJ/BfFDiGyi6tP/9uUfIxVh2zrDgDmRHKEZXviBq2I2zAGdz4Pu6gonQ4+ltl8I9zg
         jGx6MouOgiH/qwHheZLofVZ2wHrOsz/vo28Vyk0YX2k1AVrdtWXUuPa+C7gufvLe0m+5
         nzGZ9xskgayT9cp4VXvBU1XMN2Ayawk8C7vn1udtYufChqAnmMxRhqltfPwpMix17oTr
         PAQ6elBSb0VaMmG9SZZzUu/UQI8/vJ+6UZgUa8gbMvVlBe3NqXlVKIM5aYCQ8yMNvTPN
         ++jQ==
X-Forwarded-Encrypted: i=1; AL+hErEqeyS+WwccX14n7hx9U1KLSOlVEm/cPI6ZGkxiZMAH1URlQ7+7J35tVdM8pvcf7vjEgqtNQlKsnG0C7mg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg6IyMtH4/jZFnEQiECLilG6lF7jZEzm/50W/SGP1NHx6hqU8j
	GqnYM/vG67rURqlQio2aPeAlgm9Px+rzi2TbotMb1ZclFpmFtKAvTGOt
X-Gm-Gg: AZFdTZdhAQ/ivkUhCiBQMnYfMjFbZSwheMv1UKkTe3IfIpwgBBtPRZdhCkIsVLYr3sy
	b5Exj3oFtpdjBS5PaMV1tkEPdY85POTutwzk4X6liJ7mJdSv+jfB5bbSviX8A/2dCLceqFYMfJy
	5fwaHG3Zcs2iED/VwjFM8vivaZTXzVs3ytyvSjg7n+83D6Q7FMOUyELSCPwDJaCm/gzfvALs6wF
	OTKuUTi1QAGCJNQIXL4egcjQ6fZQqvys9FUDfOk5VHgFVShg++KFvItUeymzAGoj/wkZBtAWp+Q
	1+IRXnc/vwgb7fIaZpdyPoxkAxlDjh9RdB4RlKVNXYmO7HGoEl3wb24dDJqTUpmeClgY0mPbQCO
	hddFOmR4+AtAF69UHNE/wttxBVmp4qmgUoH2RX+gCRigkfBIj4HkOXsJdjwbucjVxvzrcHN4pzO
	NUObP/Hg+QnAoln83wF4z9Qbzv07lj4+QnEu3cUrK68wlVMRdDMJCYq8DBmbqhf6LBtsddp+GM2
	b5vYT0MIuFxwX2Y+qlPSSe8Z6f2PbQaY10LROZ8iYLB4ayVAV/3+RfONdYIayJZuJcjEiGUU+0b
	8RJIJUyM/FBN3wfiubomQUECHc8NczNTt0OMjRtqXQ4ZIWCwLy5Y+4lPmR6ubA==
X-Received: by 2002:a17:90b:2641:b0:3bb:8bdf:e30c with SMTP id 98e67ed59e1d1-3bbbb48d88emr4151580a91.14.1798012395883;
        Tue, 22 Dec 2026 23:53:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm10136410b3a.18.2026.12.22.23.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:53:15 -0800 (PST)
Subject: [PATCH net] net: smc91x: do not rely on jiffies in
 SMC_WAIT_MMU_BUSY()
From: Alex Guo <alexguo1023@gmail.com>
To: Nicolas Pitre <nico@fluxnic.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Linus Torvalds <torvalds@ppc970.osdl.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:53:10 +0000
Message-ID: <179801239067.3134561.8037707108889034808@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

SMC_WAIT_MMU_BUSY() spins while the MMU busy bit is set and bounds the
loop only with a jiffies deadline. The macro is used in smc_rcv() and
smc_tx(), which run from the hard interrupt handler smc_interrupt() with
the device spinlock held and interrupts disabled.

On a single CPU system, which is the usual setup for boards carrying
this chip, jiffies cannot advance while interrupts are disabled. If the
MMU stays busy because the chip misbehaves or goes away, the timeout
that the comment says is there to avoid deadlocking the system never
expires and the CPU spins forever with interrupts off.

Poll with read_poll_timeout_atomic() instead, which counts the elapsed
time with udelay(). The 20 ms timeout matches the longest wait of the
old two jiffies deadline at HZ=100.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - smc_interrupt() drivers/net/ethernet/smsc/smc91x.c:1193 (hard IRQ,
      spin_lock(&lp->lock) with IRQs off)
      -> smc_rcv() :399 (SMC_WAIT_MMU_BUSY at :435/:463/:485)
      -> smc_tx() :695 (SMC_WAIT_MMU_BUSY at :738/:742)
      -> SMC_WAIT_MMU_BUSY() :221-233, whose only exit while MC_BUSY stays set
         is time_after(jiffies, jiffies + 2).
    - Also reachable through the netpoll controller with IRQs disabled.
    - Trigger: MC_BUSY stuck (faulty, removed or misbehaving chip) on a CPU
      that is the only one advancing jiffies (UP ARM/SH boards: PXA, SA1100,
      OMAP1, i.MX, .). Result: hard lockup. Rare.
    
    Similar fixes:
    - c92d6089d8ad net: cadence: macb: Fix a possible deadlock in macb_halt_tx.
      (jiffies-bounded poll with IRQs off on a UP board; replaced by
      read_poll_timeout_atomic())
    - edccdd1eb947 net/mlx5e: IPsec, fix ASO poll timeout with read_poll_timeout_atomic()
      (jiffies-based poll loop replaced by read_poll_timeout_atomic())
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/smsc/smc91x.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/smsc/smc91x.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/smsc/smc91x.c b/drivers/net/ethernet/smsc/smc91x.c
index d16c178d1034..8fa8952a0ee6 100644
--- a/drivers/net/ethernet/smsc/smc91x.c
+++ b/drivers/net/ethernet/smsc/smc91x.c
@@ -59,6 +59,7 @@ static const char version[] =
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
+#include <linux/iopoll.h>
 #include <linux/irq.h>
 #include <linux/errno.h>
 #include <linux/ioport.h>
@@ -216,20 +217,19 @@ static inline void PRINT_PKT(u_char *buf, int length) { }
 /*
  * Wait while MMU is busy.  This is usually in the order of a few nanosecs
  * if at all, but let's avoid deadlocking the system if the hardware
- * decides to go south.
+ * decides to go south.  This runs with interrupts disabled, so the
+ * timeout must not rely on jiffies.
  */
+#define SMC_MMU_BUSY_TIMEOUT_US	20000
+
 #define SMC_WAIT_MMU_BUSY(lp) do {					\
-	if (unlikely(SMC_GET_MMU_CMD(lp) & MC_BUSY)) {		\
-		unsigned long timeout = jiffies + 2;			\
-		while (SMC_GET_MMU_CMD(lp) & MC_BUSY) {		\
-			if (time_after(jiffies, timeout)) {		\
-				netdev_dbg(dev, "timeout %s line %d\n",	\
-					   __FILE__, __LINE__);		\
-				break;					\
-			}						\
-			cpu_relax();					\
-		}							\
-	}								\
+	unsigned int smc_mmu_cmd;					\
+									\
+	if (read_poll_timeout_atomic(SMC_GET_MMU_CMD, smc_mmu_cmd,	\
+				     !(smc_mmu_cmd & MC_BUSY), 1,	\
+				     SMC_MMU_BUSY_TIMEOUT_US, false, lp)) \
+		netdev_dbg(dev, "timeout %s line %d\n",		\
+			   __FILE__, __LINE__);				\
 } while (0)
 
 
-- 
2.43.0

