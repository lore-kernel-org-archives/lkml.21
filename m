Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818159;
	b=R9m6Q0uA2Cp7xdhZXj/GEhRsgx2lgL7X93NLLDNj9rb6s8ldS+DnLwn0dKMbsHzarUwd
	 wQ1ysseoZO2u84cynwn9iCoLmnRktiR7q74N/HCeZxm7cZKE0oHduc5mGmhQllpJF3Lvb
	 HVW+LnTcwll19znMMcdwTPgwUoiUQNFifgikq342F8SzOIjGVM2LnGVAS+dbA9h8qfLRC
	 I5vd16cCI5QB8UlWPd7Wdf4xyTW+mtg+eb3CHTrRm6NHreUExPMgXRvxxKfIwk/yU46Lu
	 hVvUmnxfXme7ltwVnpguHLZeev2D0IkYcm9HBOO1ZQkPt4vlphngWQkA0x3lcNiMYrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818159;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=DfKnSwXDw8lZYOsnJM2rsTdSxJzA/0QJkmi6UEmhit8=;
	b=FqjKegGYe0AoOGTNRUT52YaAnw4pPKr/XExl2vL+4DlQiq/LkRUlOPmDyXdnQdjkrxIZ
	 UU8wrmHodOHJhd50Lmr8IoJq5Km9HkHm2/Ga+/Dc0/qySS1BV6ZKZYf1DNCQZkKC+3Khp
	 I1ZwafaPoKLxgeJruke/4kAGMP8s4Chlc6ihho1VhiZIMnxRJeSC6iQOSiwrEylzU1enL
	 Wi6auajb2ahKPHJSErTJjnBveIcwAsf7QSPfSt3KNi/R29ySFKmqeGmBoxtLe1gwOpcXV
	 Ev7ecw7UTdaPqNf/r9MtEUsz0m8XxeGYTjKKXfPIkGEvqrv6QxQGfEm4mCFnEZIhi9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32CE606A31F;
	Fri,  1 Jan 2027 15:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S5;
	Fri, 01 Jan 2027 23:42:33 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: willemdebruijn.kernel@gmail.com,davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com
Cc: horms@kernel.org,netdev@vger.kernel.org,linux-kernel@vger.kernel.org
Subject:
 [PATCH net] packet: order f->num_members against f->arr[] in rollover fanout
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814713.715276.4496738437057441745@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S5
X-Coremail-Antispam: 1UD129KBjvJXoW7ZFy3KrWfAF15Xw15XFWxtFb_yoW8KFW8pF
	WDKFWUJFWkXw1jqws7KFWDuF4a93yrtas5C3y8G34SkFs8tryFyFyjkr4fWFyqyF18A3y5
	trWDJry7Ar1kAFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r1j6r4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7
	AKxVWUAVWUtwCY02Avz4vE14v_XrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUydWFUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In __fanout_link(), rcu_assign_pointer(f->arr[f->num_members], sk) is
followed by smp_wmb() and a plain f->num_members++ increment. On the RCU
reader side, packet_rcv_fanout() reads num via READ_ONCE(f->num_members)
with no paired smp_rmb() or smp_load_acquire().

Hash, lb, cpu, rnd, qm, and bpf modes derive the array index from num
via arithmetic, creating an address dependency. PACKET_FANOUT_ROLLOVER
and PACKET_FANOUT_FLAG_ROLLOVER instead call fanout_demux_rollover(),
where the wrap condition (if (++i == num) i = 0;) provides only a
control dependency from num to f->arr[i]. On ARM64, RISC-V, and POWER, a
reader observing the incremented num when a second socket joins an
active rollover group can read NULL from the new f->arr[i] slot and
dereference po_next in packet_sock_flag().

Publish f->num_members with smp_store_release() in __fanout_link() and
load it with smp_load_acquire() in packet_rcv_fanout().

Fixes: f98f4514d078 ("packet: read num_members once in packet_rcv_fanout()")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb and checked under an
AArch64 ordering model (before: reader sees num==2 with f->arr[1]==NULL;
after: prevented). Not reproduced on ARM64/RISC-V hardware.
diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index a62fb07..faa2079 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -1500,7 +1500,8 @@ static int packet_rcv_fanout(struct sk_buff *skb, struct net_device *dev,
 			     struct packet_type *pt, struct net_device *orig_dev)
 {
 	struct packet_fanout *f = pt->af_packet_priv;
-	unsigned int num = READ_ONCE(f->num_members);
+	/* Pairs with smp_store_release() in __fanout_link(). */
+	unsigned int num = smp_load_acquire(&f->num_members);
 	struct net *net = read_pnet(&f->net);
 	struct packet_sock *po;
 	unsigned int idx;
@@ -1559,8 +1560,8 @@ static void __fanout_link(struct sock *sk, struct packet_sock *po)
 
 	spin_lock(&f->lock);
 	rcu_assign_pointer(f->arr[f->num_members], sk);
-	smp_wmb();
-	f->num_members++;
+	/* Pairs with smp_load_acquire() in packet_rcv_fanout(). */
+	smp_store_release(&f->num_members, f->num_members + 1);
 	if (f->num_members == 1)
 		dev_add_pack(&f->prot_hook);
 	spin_unlock(&f->lock);

