Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049610;
	b=wX0NP3D81clCbLTbO7rXyPf0sZEBozxHncUcDTI2fqUBku6y97M1hnAqDNTYYmz1vvc7
	 jYnoSIf5vggTxEphZeTtTJnooqz3WwPMvG1r89/gKI009WnC3L8X08DQJGnzsXXPdxc3O
	 /l2shwRpIZDfi58u8l4Vjx7yWkhAjXQtNERa4uvz6SqzQkOONMQuWRPPmzpnvR45FQxEK
	 GKhZhqRMJCu/NQI1S1q9n9CGFs4XEljPy/QF3hPcaB+O2oE3Jd/WTdUA07IklvrxkeYeV
	 ojWvoTNvxySaARE88SFXHoqPM1Riq8w46vJyrHAr2EWr3343jRT3tIBgotZzk/Pv4Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049610;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yZ1xTuvYst6gRy1XQElgaNShfuF2yzSXYz1tKTWmJgA=;
	b=zKJM/JnVuHoCnPXY004WwgxIH8v1E6x+qygJ3+gTXGK86r+tc5zVI7nMbH9oCiXFTB+c
	 vty6my8Qwtm5gdHXMcG2ex8sYzW9CR2j3hZPDqOuFx0SgKfW/MPSXyYvN6ewb1RM7MyUc
	 jvqJigHlJx11ean0m17UxbXjpkH9XPSlyxx/9zgl18x6s37rguPNx7++DNcuQ68jExfrP
	 ueF11ObrvTfW1Vg8AxBZi1X21dry2kBKHKc4iNwpSUuD2RH7kOIkg+3RALWmtv0xAgxqo
	 h3h+uiD9ipmu+LDciIq8PKGbpBlvmT9AXsJj6+grkUxC7ZjyJ0/4zVW2TSy44P1Go/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gWOlUqDv;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B73A606A31A;
	Wed, 23 Dec 2026 18:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B73A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gWOlUqDv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=yZ1xT
	uvYst6gRy1XQElgaNShfuF2yzSXYz1tKTWmJgA=; b=gWOlUqDv9YsfLuOGnzBV6
	uzmgwjv0GPnLYKwrE8kIurhmX5Li074OgNSOZVG7w3JlH3p9Q8tXmByDVzelrM/W
	5fYVwvXMsXWI9BHGfevLKHaR5DA01nAxPRm8F8pPesTaQo1+MCcHeWMk+7RalzQ0
	1oF8eynSbZXHRThCnnRqJk=
Received: from jbt.. (unknown [59.66.220.228])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQCneT0iDyxrukceAA--.33146S2;
	Thu, 24 Dec 2026 02:13:01 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	cake@lists.bufferbloat.net,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH net] net/sched: sch_cake: only update tin_deficit in unlimited mode
Date: Thu, 24 Dec 2026 02:12:49 +0800
Message-ID: <20261223181249.372508-1-jbt24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:ywQGZQCneT0iDyxrukceAA--.33146S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCry5KF17GrW5KF4DuF4rXwb_yoWrCw13pF
	WDW345Kr48KFWIyas2qw13AFW5uFs5Ca43Jwn5Z340vr1qgryFqF1F9w4j9ayjkrsxG3ya
	yrnIk3s2yr4rCFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPY14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4
	vE14v_XwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUsF4iU
	UUUU=
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgYKDGsrqQtn7gABso

cake_dequeue() only checks and refills s32 b->tin_deficit in
unlimited mode (!q->rate_ns). In shaped mode, b->tin_deficit is
neither used nor refilled.

However, without checking the mode, cake_dequeue() subtracts the packet
length from b->tin_deficit on both the normal dequeue and the
CAKE_FLAG_INGRESS AQM drop path. In shaped mode, b->tin_deficit
decreases monotonically on every packet and underflows INT_MIN
after ~2 GiB of traffic on a tin.

If the qdisc is later switched to unlimited mode, the stale tin_deficit
causes scheduling regressions:

1. When tin_deficit is deeply negative, the DRR loop refills it by
   b->tin_quantum per pass. For the Bulk tin in
   diffserv3/diffserv4, each time only adds 64. This leads to tens of
   millions of iterations under qdisc_lock with BH disabled on a
   single dequeue.
2. When tin_deficit underflows INT_MIN and wraps to a large positive
   value, the tin gains ~2 GiB of DRR credit and starves other tins.

Guard both b->tin_deficit -= len updates with if (!q->rate_ns) so
tin_deficit is only debited in unlimited mode.

Found by a formal verification tool under development and reproduced in
a QEMU/KVM guest without kernel changes or error injection:

1. Before wraparound (~1.97 GiB shaped Bulk -> unlimited):

  ip netns add t
  ip -n t link add d0 type dummy
  ip -n t link set d0 mtu 65535 up
  ip -n t addr add 10.78.0.1/24 dev d0
  tc -n t qdisc add dev d0 root cake bandwidth 1000gbit diffserv3 \
    no-split-gso
  ip netns exec t ping -q -Q 0x20 -l 33000 -c 33000 -w 3 -s 64000 \
    10.78.0.2
  tc -n t qdisc change dev d0 root cake unlimited diffserv3
  time ip netns exec t ping -q -Q 0x20 -c 1 -W 0.01 -s 64 10.78.0.2
  ip netns del t

Before the fix, the final single-packet ping stalls while
cake_dequeue() spins to refill b->tin_deficit. In a QEMU/KVM test,
it dropped from ~290 ms before the fix to ~50 ms,
matching a fresh unlimited qdisc.

2. After wraparound (~2.03 GiB shaped Bulk -> unlimited):

  ip netns add t
  ip -n t link add d0 type dummy
  ip -n t link set d0 mtu 65535 up
  ip -n t addr add 10.78.0.1/24 dev d0
  tc -n t qdisc add dev d0 root handle 1: htb default 1
  tc -n t class add dev d0 parent 1: classid 1:1 htb rate 1000gbit \
    ceil 1000gbit
  tc -n t qdisc add dev d0 parent 1:1 handle 10: cake \
    bandwidth 1000gbit diffserv3 no-split-gso
  ip netns exec t ping -q -Q 0x20 -l 34000 -c 34000 -w 3 -s 64000 \
    10.78.0.2
  tc -n t qdisc change dev d0 parent 1:1 handle 10: cake unlimited \
    diffserv3
  tc -n t class change dev d0 parent 1: classid 1:1 htb rate 500kbit \
    ceil 500kbit burst 1600 cburst 1600
  ip netns exec t ping -q -Q 0x20 -f -w 1 -s 1000 10.78.0.2 &
  ip netns exec t ping -q -Q 0x00 -f -w 1 -s 1000 10.78.0.2 &
  wait
  tc -n t -s qdisc show dev d0
  ip netns del t

Before the fix, Bulk dominates the 1-second window and starves Best
Effort. In a QEMU/KVM test, Bulk sent ~90 new packets and drained its
backlog, while Best Effort only sent ~6 packets with backlog still
queued. After the fix, Best Effort takes its normal share, sending ~88
packets and draining its backlog while Bulk sends ~16 new packets.

Fixes: 046f6fd5daef ("sched: Add Common Applications Kept Enhanced (cake) qdisc")
Fixes: 7298de9cd725 ("sch_cake: Add ingress mode")
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
AI tools assisted with the reproducer and polishing English
changelog. I reviewed the fix and verified the reproducer above.

 net/sched/sch_cake.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index c1652c0506..32a1683ccc 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -2247,7 +2247,8 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 			len = cake_advance_shaper(q, b, skb,
 						  now, true);
 			WRITE_ONCE(flow->deficit, flow->deficit - len);
-			b->tin_deficit -= len;
+			if (!q->rate_ns)
+				b->tin_deficit -= len;
 		}
 		WRITE_ONCE(flow->dropped, flow->dropped + 1);
 		WRITE_ONCE(b->tin_dropped, b->tin_dropped + 1);
@@ -2274,7 +2275,8 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 
 	len = cake_advance_shaper(q, b, skb, now, false);
 	WRITE_ONCE(flow->deficit, flow->deficit - len);
-	b->tin_deficit -= len;
+	if (!q->rate_ns)
+		b->tin_deficit -= len;
 
 	if (ktime_after(q->time_next_packet, now) && sch->q.qlen) {
 		u64 next = min(ktime_to_ns(q->time_next_packet),
-- 
2.43.0

