Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791844;
	b=SqgxtZJkED6ajoTGInIY5gmT00P47BRc204Lii3IgdpNS0inS/ID+/aFFjA+e96tpGND
	 zHi8crB1D/fKlVZ8fNdF6qKsrpJ2u4ueQ/XVVmY8u1RGG8fRnwpO8TEcJV3z3+CVWzMX1
	 GnifDXORAe4qBLI/MFNvMyHCuMNHLVrzmCtjMuoDTl1N1Y0saAb2t2nEF+zwF2W1R83ty
	 7TKTorXDB7OsXUl+InbdhIi6+cIuZJYohH8jenUFZURcrO2CmDx5ca3mqZ3M8Wj++kpnJ
	 UnUMQQE6jd5Bwan6b7nGVT3j7iKqIbhixra4zScI70HHeGvdJdrU6ASY6n64femceVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791844;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2jM+DVpYEObhB48u2VHafjkaADE0yPsSPysip2bbi/4=;
	b=s9I6mmwdii3+9ovQ+k98ugbCoJRwU7oLAPLF6HjbkGIUCNQqqWUL//stpi7dvrGSwlYE
	 h9q9osWko671rKrrAxJcVLR8MXvPpzL8MN9rawMc8eVtFY0Hi2onGX7OBcg4uNj6BbVUY
	 7sXrRsRiNV4Yr0LFy1fcCUOeow5S5aWVA57Un0qKWyO1eu87tivHckQlMwBEFhitgg5yF
	 Qg/UpqGV8AARNe/NJq2pXRkEGPxCmB7SpWF9bTCipZFApZF7jMJCywvho6mPzGK/6ZupH
	 wwBQzLu18ku6wy/EeqwSlyol5grG8o+WSZ1jOm5AuHtozxKzFQXt9HbYihN5Ms2ewcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Ph48+rvh;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F41A606A31A;
	Sun, 20 Dec 2026 18:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F41A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Ph48+rvh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=2jM+DVpYEObhB48u2VHafjkaADE0yPsSPy
	sip2bbi/4=; b=Ph48+rvhLIYstWh+WUFBAFPJWJxQhkLJQnSx2LNRp8DmBmPkAh
	tCHmKMFFBWCR4ubgWKJQA/UMAZV1Ep+nTe/WRbqfU6r4hYFiv7iR4rUviqvzGUWW
	jkG+S6aJy/wXTkwMD80NfxO12hMXtoc2N4H+7TCmEI6zo38mPwFjbmjd0=
Received: from jbt.. (unknown [59.66.222.18])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQAH3D9HIChrcsYHAA--.18438S3;
	Mon, 21 Dec 2026 02:37:05 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH net 1/2] net/sched: sch_htb: avoid signed deficit underflow in htb_dequeue_tree()
Date: Mon, 21 Dec 2026 02:36:53 +0800
Message-ID: <20261220183654.419829-2-jbt24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220183654.419829-1-jbt24@mails.tsinghua.edu.cn>
References: <20261220183654.419829-1-jbt24@mails.tsinghua.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:ywQGZQAH3D9HIChrcsYHAA--.18438S3
X-Coremail-Antispam: 1UD129KBjvJXoWxCr1fur48Aw18Wr4DAFy7Jrb_yoW5KFWrpF
	yjyr98Kw4DtFWxZ3Z7K347JF45C3Z3A3W3CFyrJw1vv34q9w4Fqr1rK3yj9F17CFWkG3yY
	qr1Yq3s3GF1jgaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUH014x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM2
	8EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxd
	M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
	C7M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW5
	MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JV
	WxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAI
	cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7sRiw05UUUUUU==
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAQQHDGsnAX-iJAABs7

htb_dequeue_tree() first dequeues a packet on a leaf class's turn
without checking the signed int cl->leaf.deficit[level], then subtracts
qdisc_pkt_len(skb) from it. If the deficit is negative, it adds
cl->quantum once and rotates to the next class. As a result, if packets
larger than cl->quantum keep arriving, deficit drops monotonically until
it underflows INT_MIN and wraps to a large positive value near INT_MAX.

Even under the default HTB configuration, a low-rate class gets the
minimum auto-derived quantum of 1000 bytes, which is smaller than
standard 1500-byte MTU or GSO packets. The deficit is also never reset
when a class goes idle. Once wrapped, the class stops rotating and
starves same-priority siblings for ~2 GiB of traffic.

Perform the deficit update in s64 and bound the result from below at
INT_MIN before storing it back into cl->leaf.deficit[level]. This
prevents the 32-bit counter from underflowing and wrapping positive.

Found by a formal verification tool under development and reproduced in
a QEMU/KVM guest without kernel changes or error injection:

  ip netns add t
  ip -n t link add d0 type dummy
  ip -n t link set d0 mtu 65535 up
  ip -n t addr add 10.77.0.1/24 dev d0
  tc -n t qdisc add dev d0 root handle 1: htb
  tc -n t class add dev d0 parent 1: classid 1:1 htb rate 1000gbit \
    ceil 1000gbit
  tc -n t class add dev d0 parent 1:1 classid 1:2 htb rate 1kbit \
    ceil 1000gbit
  tc -n t class add dev d0 parent 1:1 classid 1:3 htb rate 1kbit \
    ceil 1000gbit quantum 200000
  tc -n t filter add dev d0 parent 1: protocol ip u32 \
    match ip dst 10.77.0.2 flowid 1:2
  tc -n t filter add dev d0 parent 1: protocol ip u32 \
    match ip dst 10.77.0.3 flowid 1:3
  ip netns exec t ping -q -l 35000 -c 35000 -w 2 -s 64000 10.77.0.2
  tc -n t class change dev d0 parent 1: classid 1:1 htb \
    rate 500kbit ceil 500kbit burst 1600 cburst 1600
  ip netns exec t ping -q -f -w 1 -s 1000 10.77.0.2 &
  ip netns exec t ping -q -f -w 1 -s 1000 10.77.0.3 &
  wait
  tc -n t -s -d class show dev d0
  ip netns del t

After the 35000 large ICMP packets pass through class 1:2, both leaves
contend for borrowed bandwidth from class 1:1. Before the fix, class
1:2 takes all borrowed packets and sibling 1:3 sends none despite its
larger quantum. After the fix, sibling 1:3 takes most of the borrowed
packets. The fix was also verified with local tdc tests along with the
existing tdc htb selftests.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
AI tools assisted with the reproducer, local tdc tests, and English
changelog; I reviewed the fix and verified the reproducer above.

 net/sched/sch_htb.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_htb.c b/net/sched/sch_htb.c
index 1ba67b121d..1fc69e5ab1 100644
--- a/net/sched/sch_htb.c
+++ b/net/sched/sch_htb.c
@@ -925,13 +925,16 @@ static struct sk_buff *htb_dequeue_tree(struct htb_sched *q, const int prio,
 	} while (cl != start);
 
 	if (likely(skb != NULL)) {
+		s64 deficit;
+
 		bstats_update(&cl->bstats, skb);
-		cl->leaf.deficit[level] -= qdisc_pkt_len(skb);
-		if (cl->leaf.deficit[level] < 0) {
-			cl->leaf.deficit[level] += cl->quantum;
+		deficit = (s64)cl->leaf.deficit[level] - qdisc_pkt_len(skb);
+		if (deficit < 0) {
+			deficit = max_t(s64, deficit + cl->quantum, INT_MIN);
 			htb_next_rb_node(level ? &cl->parent->inner.clprio[prio].ptr :
 						 &q->hlevel[0].hprio[prio].ptr);
 		}
+		cl->leaf.deficit[level] = deficit;
 		/* this used to be after charge_class but this constelation
 		 * gives us slightly better performance
 		 */
-- 
2.43.0

