Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908265;
	b=z/LOcvsuzqXXn7dawE5S00DR+sDsotoj1eOl1qB/5cdsgHa8OB5PYkz0bG31QGCwJgNz
	 zVHKfM7Th/Cdg5rHTuY2tQST6cVA9SAtzCHN/qgMEbinGeZpL7Eu9A/G/RJgSEXzKvvJ7
	 aeSbVqM9cfgwQoyO6k+q9ssflOoAL+hQCqlhY4vLSptG1NH1/Pw/2yHzVSl7ednCBm7BG
	 JKW8itz2NGC41iwNdkC7t45qzOdpar+cBH3Hosx45dV89bRewGgBcTZd+8IS5rQ+hv0O8
	 MmwOe5KiRyD1wfiKJ9qoLpXD0pchISJcOsuumUG8NmO5f49vSA5+R0C2fsCQWSepznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908265;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=6XP5z7A0YjbJWeNB50IauiVr3lOW5JNncmFsvxnNfL4=;
	b=DBe/umt4er5/MRWZHADotCf2uIK4Cdf811BGPHlyq5durj1z30zzwH6htWmzmRkn83XD
	 Rtd3Q23NM7eJuquYKE6qGPzTpChcMHi+DP88FBaBgi4jfMNEpqDgrh5bU3SwAfTaZyEOu
	 YqApGRqVi+yGQc/DGYjxbgrGDtdoBk7/fFL3YMbJf6wF6K2aBB2ZnrQ31lAYDZE/NWuru
	 1VcXJn3hqhmSJNXfOVgJxOJI2IPBGfmn/VMcAzXQv1LdrhcrSHTR4QLpqJ6u7rneSVjdV
	 Y5vBn4XipDJYnwOOfvym7MzJLSqBKEPZIelgxxbEgoT4o57Rr+JGRhEFcD0lM9V1YMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED96606A33F;
	Tue, 22 Dec 2026 02:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED96606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S13;
	Tue, 22 Dec 2026 10:57:41 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Francois Romieu <romieu@fr.zoreil.com>, Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: sis190: replace smp_rmb() with smp_mb__after_atomic()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn>
In-Reply-To: <PH0PR11MB59027BCD57E54E92FE0BBDD1F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn> <PH0PR11MB59027BCD57E54E92FE0BBDD1F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S13
X-Coremail-Antispam: 1UD129KBjvdXoWrury5AFykKF17WFW3CF45KFg_yoWkArXEkw
	48Zwn7Aan0k34a9FWkCr4jkF9093yDZr1fCrWxtrWYqrZ7Xr1fAaykCFWkCr4xJwn5WFZr
	Gw17Ka93Aw4UCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbqkYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
	vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj
	6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4
	AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07j0
	q2NUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In sis190_start_xmit(), the queue-stop check executes netif_stop_queue()
followed by smp_rmb() and a re-read of tp->dirty_tx. Because
netif_stop_queue() sets the stop bit via an atomic RMW while the
following read is ordinary memory, a store-load ordering barrier is
needed rather than smp_rmb().

Replace smp_rmb() with smp_mb__after_atomic() to match the standard
Dekker queue-stop protocol.

Found by static analysis and manual code review. Not triggered at
runtime and not tested on sis190 hardware.

Fixes: 890e8d0a3ded ("[PATCH] sis190: resurrection")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Target net, add Fixes tag, wrap to 72 cols, drop section headers.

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

