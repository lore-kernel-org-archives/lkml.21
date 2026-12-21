Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829480;
	b=HrXhrVT6ia6tL1TXK4Twa+t4FrC5QOH55sEKvPFINy/GmnPwdSHkNV+9YnLq4jpW9Gsq
	 cP0cVIpFIx/JP6ITJgqqFK612Lfye/WcyPbFeFUhNmK45ZlZDnDFVpIq7OOHQvo8gXW3C
	 vTyG+oN67ed6JItDNy4XXbRSaxWZNSLVXhQtffWGtJi/a42oBw2sxOKyJn35D5BpfG2Vr
	 WjVJydSEht0fhg/jwvTGBRCUg5jMTrRf50W3kL9rZJBbd14vJYnImQHR4yuFjmodpmLZ0
	 yoy1jFGeawsOtaoPOROUpaijVKyqUfRm1tJwCep0TLJHcMmYVW8Sv8HghmtqGN0EOXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829480;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qq+m01nalYmZ62aoXs/88rIZG/XHIPm141kVuzjUtKk=;
	b=M6V/a795GDtrw12WBuDN0YdsxPGk2m+XuTC2G11SmhAXNmMJQDgUyPIn+SqTu0oZpq1K
	 nokvhWS27mxnvvaWpiqIgFeg+XYVSHfMtESI6UmKvxQwtGtscIvKsFSIqPY04ZnpsZeUy
	 UDTFML/Ef/cCGVyAyBdCtfMZ22tEWmJq78GW7KtSw7Lq+gMBBdxftPRwILi5U1Rva1wcz
	 nC0g0gwibjCmxP65o9LE0s5G4ZJSLeiAYkAvagfRHrMsW04zP1GhdSPSu+7N9ERy/fxZ8
	 Q7LjUM0jyr32D1iKG8PkSirJWgIVbVsX7x0V5wTefAHl8scYsIUoTJnFQKVI9EGI1QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A10606A31A;
	Mon, 21 Dec 2026 05:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S5;
	Mon, 21 Dec 2026 13:04:37 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Guo-Fu Tseng <cooldavid@cooldavid.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] net: jme: replace smp_wmb() with smp_mb__after_atomic() in
 jme_stop_queue_if_full()
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946957.3834726.2329080068939711782@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S5
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF1ftw48CF13uFW3uF15Arb_yoW8Ar4Up3
	9rGa4Ivwn3tw4rXa9Yva10qa43Wa1Fyas5Wrs3Za4fX3sFka9YyF10kF45CF1kG34kJrZ8
	tr4UA3sakwn8JF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUP2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0E
	x4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4
	vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWxJV
	W8Jr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUYjZ
	X7UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_wmb()` with `smp_mb__after_atomic()` after `netif_stop_queue(jme->dev)` in `jme_stop_queue_if_full()` (`drivers/net/ethernet/jme.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/net/ethernet/jme.c:2170`

```c
	int idx = atomic_read(&txring->next_to_clean);

	txbi += idx;

	smp_wmb();
	if (unlikely(atomic_read(&txring->nr_free) < (MAX_SKB_FRAGS+2))) {
		netif_stop_queue(jme->dev);
		netif_info(jme, tx_queued, jme->dev, "TX Queue Paused\n");
		smp_wmb();
		if (atomic_read(&txring->nr_free)
			>= (jme->tx_wake_threshold)) {
			netif_wake_queue(jme->dev);
			netif_info(jme, tx_queued, jme->dev, "TX Queue Fast Waked\n");
```

Analysis:
Dekker TX-queue wakeup defect in `drivers/net/ethernet/jme.c:2170-2173` (`smp_wmb()` after `netif_stop_queue()`).

Verification:
`herd7 7.58` AArch64 litmus verification: both `DMB ISHST` (`smp_wmb`) and `DMB ISHLD` (`smp_rmb`) allow Dekker store-load reordering (`Sometimes 1 3`); replacing with `DMB ISH` (`smp_mb__after_atomic`) yields `Never 0 3`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/net/ethernet/jme.c b/drivers/net/ethernet/jme.c
--- a/drivers/net/ethernet/jme.c
+++ b/drivers/net/ethernet/jme.c
@@ -2169,7 +2169,7 @@
 	if (unlikely(atomic_read(&txring->nr_free) < (MAX_SKB_FRAGS+2))) {
 		netif_stop_queue(jme->dev);
 		netif_info(jme, tx_queued, jme->dev, "TX Queue Paused\n");
-		smp_wmb();
+		smp_mb__after_atomic();
 		if (atomic_read(&txring->nr_free)
 			>= (jme->tx_wake_threshold)) {
 			netif_wake_queue(jme->dev);

