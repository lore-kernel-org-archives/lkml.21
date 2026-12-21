Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829483;
	b=U97zWlWilzSxy6VCBCR/zTQPud2AMmn/xUib8nNRges4gG3Xv3Z0bl5UQZl/8e+VcWbb
	 SI9c32wEVJaZ5z5N2sOugNFzwiQ8Bs5JcGLk3OCBrJgDOfIrfR3b8do2jJDLUEw8SXSs6
	 o/6jAaq/JSO7H5ygFoChv2crcrS3txeIT/2io5XxIgyQZfwGTxxozUMVxjKmyNY/HDRon
	 c4+qBIWmgAOfdC06u7/N5B11djodtYLZHyPn48NDehtEI5frD0uEkFrkEo6VpksOxjZAV
	 ojnqNV/Dpv5M2BPMzdgz33HVFZh5WpRBsbQ7VK4OPgj8w7n50mBSQkrpbBxRLMnWLOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829483;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=1llGVrp1fv52ISMy0DahJiL7iUgzi3/3iP3NjnoPFWw=;
	b=wja5xRg/bJzIGWyJP1H+kRTw0Yt7/zin7T0FBt2V811gArwSqsVJgvD74hPwR8upDmfc
	 qKoTEOoO9aGMi6VswaQ10h+WdwatTb9oMwWgl7ompstHP9f2GO4T78LDhoSdYKuUmEosV
	 bmMn5ThopvCVhhgrxXaaj7wzpgy+7fMPHz8DIWm8S8Lmkno0dJfIshCYP/mYEjIc3Fxtv
	 QtQYLT1IB3l8L4VKbfwxiXXK4Y3Kr1pJZp1NTirl7fD7R3LfcfidFRFA43gnXpT2G5Ynb
	 k8wz6p6YM1ySB1z6svHwWchifJuz+kkCG2sXSGSB5lvaPbCMwPXks/jzedpcx+NMLuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A636606A332;
	Mon, 21 Dec 2026 05:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A636606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S6;
	Mon, 21 Dec 2026 13:04:39 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Francois Romieu <romieu@fr.zoreil.com>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] net: sis190: replace smp_rmb() with smp_mb__after_atomic() in
 sis190_start_xmit()
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S6
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF1fXF1rGFWxZFy8Zr48Crg_yoW8Xr4rpa
	18Ja4I93Z7Xws8X34fJw48ta1YqayftF95urWSywn5X3s2kFy3ur1jkFW5Wr4kCr1DCryS
	yr1UAwsak3Z8AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jryl
	Yx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02
	Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
	x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r
	17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
	WxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7I
	UY1SotUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_rmb()` with `smp_mb__after_atomic()` after `netif_stop_queue(dev)` in `sis190_start_xmit()` (`drivers/net/ethernet/sis/sis190.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/net/ethernet/sis/sis190.c:1244`

```c
	smp_wmb();

	SIS_W32(TxControl, 0x1a00 | CmdReset | CmdTxEnb);

	dirty_tx = tp->dirty_tx;
	if ((tp->cur_tx - NUM_TX_DESC) == dirty_tx) {
		netif_stop_queue(dev);
		smp_rmb();
		if (dirty_tx != tp->dirty_tx)
			netif_wake_queue(dev);
	}
out:
	return NETDEV_TX_OK;
```

Analysis:
Dekker TX-queue wakeup defect in `drivers/net/ethernet/sis/sis190.c:1244-1246` (`smp_rmb()` after `netif_stop_queue()`).

Verification:
`herd7 7.58` AArch64 litmus verification: both `DMB ISHST` (`smp_wmb`) and `DMB ISHLD` (`smp_rmb`) allow Dekker store-load reordering (`Sometimes 1 3`); replacing with `DMB ISH` (`smp_mb__after_atomic`) yields `Never 0 3`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/net/ethernet/sis/sis190.c b/drivers/net/ethernet/sis/sis190.c
--- a/drivers/net/ethernet/sis/sis190.c
+++ b/drivers/net/ethernet/sis/sis190.c
@@ -1242,7 +1242,7 @@
 	dirty_tx = tp->dirty_tx;
 	if ((tp->cur_tx - NUM_TX_DESC) == dirty_tx) {
 		netif_stop_queue(dev);
-		smp_rmb();
+		smp_mb__after_atomic();
 		if (dirty_tx != tp->dirty_tx)
 			netif_wake_queue(dev);
 	}

