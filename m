Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829486;
	b=OFiC6khdLwrVa28f9bhKyufIlTrGl6foLQXEgtT6puDC6HJuFZNZVEx+sORGe3Dolbdv
	 t9z5B1Cj9lmmFvXek7dUk92NKrBPLuCu2EKrQqpLlTqnI1MAVYIM9F6BRPhSRMmRUy8hY
	 G+Dw711JROs/wm7aYQnF4MI4s6pmYEE20TcKlxjQlRzs9BLbyZ4NU1pFHrOUawLR6wkQQ
	 jHFGrMNaxr4AcXQq7OjIk0cm/st5uxpRF4b3Vo2yGw5dHGkpTe8/uw7kRj6tZ48SezBF+
	 iPmvyLJTYRRsSVj41nKSoeHS1D9VuPNz973mrbHGAcchR7Wg8oalfj4ZtiaFbrSkTKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829486;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=NsS5uvbulE+C31w8xkfO8tEnZpWzvkSojP0QcgAM3ZE=;
	b=NzML5+/DO+bp2wnew4BrlqRpHwDcIYVYHR6Efoga/QOHF1qJKKiIUBHDvKd/XodbENx0
	 n4+vebJigyAt4N66ItesZDXaF1trHCNzDr/MXs1iM1vCv0e3+l7lBk0HotLhHsexrUUU1
	 Ub4rc8I+JUbuSljJhmN6UUbRpjzRsIu+A6X8KE8BwQbMErbDsUAmCe/iffl4zNec5OWC9
	 MqWGW7J9RxxSmd+ds+Xz1n01MUzR/XU1MFR+eBBeHwKYecEEbtV40cjPqT+gjEr3SnKhl
	 iSSOHLxT9lkqI/UZbEm0QXAheE+9vElymc1E0n+KuAw7WLy9ZayOPpOdP3DIU2qIpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96864606A337;
	Mon, 21 Dec 2026 05:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96864606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S7;
	Mon, 21 Dec 2026 13:04:42 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Kevin Brace <kevinbrace@bracecomputerlab.com>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] net: via-rhine: replace smp_rmb() with smp_mb__after_atomic()
 in rhine_start_tx()
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946958.3834726.11712716810685720988@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S7
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF1ftFy3urWrAw15GFyUZFb_yoW8Wr17p3
	yUJa4xZFn3t398Ja4ft3WxWFyagan8KFyxWr9a9ws5uas2yFy7Jr10kF45KF4kAF9rZr1a
	vr45Aas7uFW3Aa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jryl
	Yx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02
	Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
	x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r
	17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
	WxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7I
	UYjiiDUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_rmb()` with `smp_mb__after_atomic()` after `netif_stop_queue(dev)` in `rhine_start_tx()` (`drivers/net/ethernet/via/via-rhine.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/net/ethernet/via/via-rhine.c:1870`

```c
	iowrite8(ioread8(ioaddr + ChipCmd1) | Cmd1TxDemand,
	       ioaddr + ChipCmd1);
	IOSYNC;

	/* dirty_tx may be pessimistically out-of-sync. See rhine_tx. */
	if (rhine_tx_queue_full(rp)) {
		netif_stop_queue(dev);
		smp_rmb();
		/* Rejuvenate. */
		if (!rhine_tx_queue_full(rp))
			netif_wake_queue(dev);
	}

```

Analysis:
Dekker TX-queue wakeup defect in `drivers/net/ethernet/via/via-rhine.c:1870-1873` (`smp_rmb()` after `netif_stop_queue()`).

Verification:
`herd7 7.58` AArch64 litmus verification: both `DMB ISHST` (`smp_wmb`) and `DMB ISHLD` (`smp_rmb`) allow Dekker store-load reordering (`Sometimes 1 3`); replacing with `DMB ISH` (`smp_mb__after_atomic`) yields `Never 0 3`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/net/ethernet/via/via-rhine.c b/drivers/net/ethernet/via/via-rhine.c
--- a/drivers/net/ethernet/via/via-rhine.c
+++ b/drivers/net/ethernet/via/via-rhine.c
@@ -1868,7 +1868,7 @@
 	/* dirty_tx may be pessimistically out-of-sync. See rhine_tx. */
 	if (rhine_tx_queue_full(rp)) {
 		netif_stop_queue(dev);
-		smp_rmb();
+		smp_mb__after_atomic();
 		/* Rejuvenate. */
 		if (!rhine_tx_queue_full(rp))
 			netif_wake_queue(dev);

