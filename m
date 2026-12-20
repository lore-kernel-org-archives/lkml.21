Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791844;
	b=IFrd1kKN6BIfTWTk7ENodSZkniAd02svTo5H8m8pbJSYnuN3KjcxPy+DoOzDrzLsoFJc
	 Tx87DpVkZsoZOfPRZ5LBBPEbT1PnX1keii4P488/Z2p92ISQ6fhrYBbrWzRUfeK2YSbFu
	 IqhwBIqXlB3k6zSIWiN8FESkwK4HDyaR7Pr7qSZFEBi1yskR9YtGgjwn641jY0v9HwcZX
	 Dqgza2VB5Hf4HHghJ/spiKEIV1pfalnGqM8fsJJ3JbqewyOSNPmRTBDhM6jrYf6ijpIFw
	 huUAlHmFOQ2iWNwjba3GjrJCifOuIW3t7VpdUaCRqQX0nGAjVyATmDMyv/enqZs+4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791844;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=SUevmatsBGSB3VhTOgvNu0t3F7kJjOvkCw38vid04Jk=;
	b=DhwiRcGRHEDd46zQkjD/gkbPv0Dd4fplXYoGuwNr8SZ/znLr/I9AoT9enev9MFMhdKAE
	 rIh9wW777/0HA/uVuJEODiDIOSdSABcshZGbqt6XGFnvyqPHi/0wCQ+4mUpvDxOn2kopM
	 OLrBglqi6IKTFZa+Puxkpzuxw3fq51KeUrTcBBziCxSmAQMPzyriwsmSz3tlYMhfO1pni
	 hxJiB3xqzSIdLZJ9AotsGbwf4afXL0MZBb0UVydMpB9IGYkw11dBbYBZghpQjAk2j3uhT
	 HGBbzjyUsSpRwXl/wpZMV4MyWQ04JVRlTx2yOnByscpV1xS841YROyYxqfMWRzNfFQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=L+wj6lQ+;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAE58606A332;
	Sun, 20 Dec 2026 18:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE58606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=L+wj6lQ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=SUevmatsBGSB3VhTOgvNu0t3F7kJjOvkCw
	38vid04Jk=; b=L+wj6lQ+miNx+7i+x+D7SQuAw6xRiZGYeLIXl/UBA2KMwBfktX
	7hYfXVrPgdEkhbmNY4GTxQGw+nDu3exIMWHUUaDrsKIVf5PINoyd8N0EcyvnfFPd
	Dkr7InWXogtozcb9coviC6bJOAw4ZBI3j41bfXIRMHrmD4C75hZtz2y4Y=
Received: from jbt.. (unknown [59.66.222.18])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQAH3D9HIChrcsYHAA--.18438S4;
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
Subject: [PATCH net 2/2] net/sched: sch_htb: reject quantum above INT_MAX
Date: Mon, 21 Dec 2026 02:36:54 +0800
Message-ID: <20261220183654.419829-3-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQAH3D9HIChrcsYHAA--.18438S4
X-Coremail-Antispam: 1UD129KBjvJXoWxCFWrAr4UJw1kJry8CF4fuFg_yoW5AF48pF
	WqyrZ8K3yUKF4xCas2ka4DGFWruFn3Aa13GF1rt340yryvgF4FqwsYga4j9w43CrWkJa4U
	tFWaqwsIkF13AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUH014x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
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
	cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUUHa0JUUUUU==
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgYHDGsnAq-aogACsU

htb_change_class() assigns the userspace __u32 hopt->quantum directly to
the signed int cl->quantum without an upper bound check, while the
auto-derived path (!hopt->quantum) clamps its result to [1000, 200000].

Any hopt->quantum > INT_MAX therefore becomes a negative int. When
deficit drops below zero in htb_dequeue_tree(), adding this negative
cl->quantum decreases deficit instead of increasing it, keeping deficit
negative and rotating the class after every packet. This inverts
borrowed-bandwidth sharing and causes tc class dumps to report negative
quantum values.

Reject hopt->quantum > INT_MAX with -EINVAL early in htb_change_class(),
before allocating or modifying class state, and report the error via
extack. This keeps cl->quantum in [1, INT_MAX], avoiding signed wrap to
negative values.

Found by a formal verification tool under development and reproduced in
a QEMU/KVM guest without kernel changes or error injection:

  Q=4294967295
  ip netns add t
  ip -n t link add d0 type dummy
  ip -n t link set d0 up
  ip -n t addr add 10.77.0.1/24 dev d0
  tc -n t qdisc add dev d0 root handle 1: htb
  tc -n t class add dev d0 parent 1: classid 1:1 htb rate 500kbit \
    ceil 500kbit burst 1600 cburst 1600
  tc -n t class add dev d0 parent 1:1 classid 1:2 htb rate 1kbit \
    ceil 500kbit burst 1600 cburst 1600 quantum $Q
  tc -n t class add dev d0 parent 1:1 classid 1:3 htb rate 1kbit \
    ceil 500kbit burst 1600 cburst 1600 quantum 10000
  tc -n t filter add dev d0 parent 1: protocol ip u32 \
    match ip dst 10.77.0.2 flowid 1:2
  tc -n t filter add dev d0 parent 1: protocol ip u32 \
    match ip dst 10.77.0.3 flowid 1:3
  ip netns exec t ping -q -f -w 1 -s 1000 10.77.0.2 &
  ip netns exec t ping -q -f -w 1 -s 1000 10.77.0.3 &
  wait
  tc -n t -s -d class show dev d0
  ip netns del t

Before the fix, Q=2147483647 lets class 1:2 take most borrowed packets,
while Q=4294967295 shows "quantum -1" for 1:2 and inverts sharing so
sibling 1:3 takes most borrowed packets. After the fix, tc class add and
change reject quantum > INT_MAX with -EINVAL. The fix was also verified
with local tdc tests along with the existing tdc htb selftests.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
AI tools assisted with the reproducer, local tdc tests, and English
changelog; I reviewed the fix and verified the reproducer above.

 net/sched/sch_htb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/sched/sch_htb.c b/net/sched/sch_htb.c
index 1fc69e5ab1..5186739d92 100644
--- a/net/sched/sch_htb.c
+++ b/net/sched/sch_htb.c
@@ -1800,6 +1800,11 @@ static int htb_change_class(struct Qdisc *sch, u32 classid,
 	if (!hopt->rate.rate || !hopt->ceil.rate)
 		goto failure;
 
+	if (hopt->quantum > INT_MAX) {
+		NL_SET_ERR_MSG_MOD(extack, "quantum exceeds INT_MAX");
+		goto failure;
+	}
+
 	if (q->offload) {
 		/* Options not supported by the offload. */
 		if (hopt->rate.overhead || hopt->ceil.overhead) {
-- 
2.43.0

