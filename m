Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908270;
	b=bCrBcX0MHBvE9BLSTP4B9NJbgExpRetOZCmCDfzMPNOXn/NfKcjQ2tB+dkfJXoGWKePs
	 a5ueI+q08hnmxAsuLlQ9d0GshZ5QCrSBA2a6ZDZEVG1p3IitGW0GKJYVtuyI+tPh5iOgm
	 SFD6if7nVzdUxv5silBs6skIy6k95FHZsi6Jkq+pLwv+oNOGyk5TBEYaTtMeyTg6ZLG16
	 DuR/A4aEtsH17tfXIy9XJXMCvsBtGWHT3OLm30qFPG9d3zQVqDH0doCNu0AA6Mtu711M5
	 oyrL5DZdHmW1UpLUYxD0doCJuuYna7EvvQ1eFdbXyEe0WPn6RQFpBL2SmAC4iF4MgMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908270;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=xhFXgjMxWkBGGKPmDItbyL5+BoD1O8p+BoQjB7O/YuE=;
	b=OcEg0wUGHp10vD2HfPqBEaSRXr0TBwTy8IU7CFMiAmfHQuZjM02a7w0EPe2hoGHXXj81
	 ss7zs31yurQarLF5YAG+zogLd90PTlhv8HQz4sPunpDo4O+YCF0jjAMHbc4Lre4xXlZau
	 mRYSeCGyULW1Wb8s2bPbVgSfDkb9+zUBg7RWR2UPnGUDSZTP+efqVTGb+YqJ/27V1kcWR
	 A7U/6dy3uszpO3OYh12KNX71Oexon9fo3PPKxFzysozKxOIIMD1NhwrLZkol6oOTw59+x
	 k0h5lHIxFO/5mpQ3VXvWyzmOXwo3FU0mr1W+QqrT6aQBsQB5ZDkQrNq5qt+IsZUjOow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE77B606A681;
	Tue, 22 Dec 2026 02:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE77B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S14;
	Tue, 22 Dec 2026 10:57:42 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Jon Maloy <jmaloy@redhat.com>, Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: [PATCH net v2] tipc: order bearer initialization before b->up publication
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806013.1290947.9229574274759559325@otcaix.iscas.ac.cn>
In-Reply-To: <DU0P189MB2369D0407FA3E06AE8758C26C6592@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <179782992660.3852368.13184417298145808980@otcaix.iscas.ac.cn> <DU0P189MB2369D0407FA3E06AE8758C26C6592@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S14
X-Coremail-Antispam: 1UD129KBjvJXoW7Zw1ruFWUCw1fZr1xtr48Xrb_yoW8AFW8pr
	W7Ka9rKrWkJr4qgwn29rWkXrWxCryYqFW3CFyru34rZws5KryfGa18WF1Y9a45CFWvvrWq
	v3WFg34furyDXFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv
	7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I
	0En4kS14v26r126r1DMxkIecxEwVAFwVW8JwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE
	7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI
	8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5
	JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJV
	WUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIY
	CTnIWIevJa73UjIFyTuYvjxUg9jbDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

tipc_enable_bearer() initializes the bearer fields and publishes b->up
with test_and_set_bit_lock(), which provides acquire ordering rather
than release ordering. On weakly ordered architectures, a concurrent
reader checking b->up can observe the bit set before seeing the
initialized bearer fields.

Found by static analysis and manual code review. Not triggered at
runtime and not tested on real hardware.

Add smp_mb__before_atomic() before test_and_set_bit_lock() on the
publisher side and use test_bit_acquire() on the reader side in bearer.c
and udp_media.c.

Fixes: 0d051bf93c06 ("tipc: make bearer packet filtering generic")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Target net, use full name Yang Wang, rebase diff on current mainline.
- Rewrite changelog in 72-column plain text.

diff --git a/net/tipc/bearer.c b/net/tipc/bearer.c
--- a/net/tipc/bearer.c
+++ b/net/tipc/bearer.c
@@ -395,6 +395,7 @@
 		return -ENOMEM;
 	}
 
+	smp_mb__before_atomic();
 	test_and_set_bit_lock(0, &b->up);
 	rcu_assign_pointer(tn->bearer_list[bearer_id], b);
 	if (skb)
@@ -714,7 +715,7 @@
 	rcu_read_lock();
 	b = rcu_dereference(dev->tipc_ptr) ?:
 		rcu_dereference(orig_dev->tipc_ptr);
-	if (likely(b && test_bit(0, &b->up) &&
+	if (likely(b && test_bit_acquire(0, &b->up) &&
 		   (skb->pkt_type <= PACKET_MULTICAST))) {
 		skb_mark_not_on_list(skb);
 		TIPC_SKB_CB(skb)->flags = 0;
diff --git a/net/tipc/udp_media.c b/net/tipc/udp_media.c
--- a/net/tipc/udp_media.c
+++ b/net/tipc/udp_media.c
@@ -384,7 +384,7 @@
 	if (!b)
 		goto out;
 
-	if (b && test_bit(0, &b->up)) {
+	if (b && test_bit_acquire(0, &b->up)) {
 		TIPC_SKB_CB(skb)->flags = 0;
 		tipc_rcv(sock_net(sk), skb, b);
 		return 0;

