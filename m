Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457198;
	b=VEml9/chsjt9BKxFwlnLPZNJMnJABDVFKtg5RMhAHNgP6Zz02jxQVhNd/8SOsWS5Qqac
	 9F1/meshRTmxRNI2sviLtVu1mNfVMKQQi1ShWwZGOtmDgTpLCW+x1L80meUoIUwQGxBpf
	 BGqjNx/IVlPakUoO91PreGr45p5rdyXXghuqQif/hoN1JSROUjjVUYGtcPg8b/+e4ydSE
	 p32nHTBm4X8awPoLSAemaN24kD4xPZLzgqeLvqqtyoVT3SjWEpX/jhPUBvyThpZtnDKtG
	 ZQynP6uIxJTUH3HxVFyVoVyjhv2FLSVsuSgNlVqNKxYDNZzO1qXcHEPluoTiohiNdsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457198;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2+o7l3y6+pOsSLlwATpXqiTFRjs5+DbTu4tFWMGzgo8=;
	b=rleIn/ec9KIUfiEP5dgnxS4+7mvy2BZ2Bz8Ee7fE3GxqgifIe3YdCw4rV3QpoeBoy7zb
	 HPkaCICXDko0SDr5BatPssuMPn1r7RvCTSIoYxODaOtjeK/yLgShU7DBcF5LyZLcPCG3F
	 LR/FQvYQcno9r83rI6KkiMURE+9vp6pZ4OH3qBNmybs+1s+3Tn7sHsYdZCm1FBxVF345i
	 CI22ED0/LatvDFqvfpFa76jnbJjgLr4XhseXRcCNw0BvFmD/Q25dn5QtzOR22bRwqCBRp
	 dhTJ43gaX0oTRKsnnaJL0qRcihPiuolVeMSaeuDGSYjFALOUcoVH/EkH25KnBaV4LAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KFpdh0KU;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E35FC606A33B;
	Wed, 16 Dec 2026 21:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35FC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KFpdh0KU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=2+o7l
	3y6+pOsSLlwATpXqiTFRjs5+DbTu4tFWMGzgo8=; b=KFpdh0KU2XP1OaQSXJg8E
	XgDhkUfLIUn07swjU1pxJM1GGW1yog1nHlxT6Y+jlcE/pudiJNCaP75k5Y86qhan
	OrPKRs37Co6JL5qk+uBwbOFt5fHdRdXBVx99XyRuqZKkLvsuoMHDsDPOINm+xVqC
	H9mLAQBfjfwNlFjUS0Ir9A=
Received: from jbt.. (unknown [59.66.223.33])
	by web4 (Coremail) with SMTP id ywQGZQC3cgALBSNrpZHOAg--.18938S2;
	Thu, 17 Dec 2026 05:39:33 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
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
Subject: [PATCH net-next] net/sched: etf: update parent backlog on expired drops
Date: Thu, 17 Dec 2026 05:39:20 +0800
Message-ID: <20261216213921.569679-1-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQC3cgALBSNrpZHOAg--.18938S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kr4kJFWfGr1xAw4UXF1UJrb_yoW5JF1fpF
	ZYga17Gr4v9r1xJ34FyF18GFya9w47Xa43ury8KanYyFnIqFyFqFy0gFWayry5uFn5Ww4a
	yF4qq3y7Wr40kaDanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQ014x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAaw2AFwI0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx
	0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwAC
	jI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI
	0_Jw0_GFylc2xSY4AK67AK6F4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67
	AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8I
	cVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI
	8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v2
	6r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU1BMNUUUUU
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgYDDGsiRc78kAAAsl

When etf_dequeue_timesortedlist() drops expired packets via
timesortedlist_drop(), it updates sch->q.qlen, sch->qstats.backlog, and
sch->qstats.drops locally but does not call qdisc_tree_reduce_backlog().
When etf is not root and lacks TCQ_F_NOPARENT (e.g. nested under cbs or
prio, including mqprio -> cbs -> etf), ancestor qlen, backlog, and drop
counters fall out of sync with etf (for example preventing
cbs_enqueue_soft() from resetting positive credits when the queue
becomes empty).

Snapshot sch->q.qlen and sch->qstats.backlog before the drop loop and
call qdisc_tree_reduce_backlog() after kfree_skb_list(to_free), matching
other qdiscs that batch drops on dequeue (such as sch_codel and
sch_fq_codel).

Found by a formal verification tool under development, reproduced from
userspace on an unmodified kernel with tc (cbs -> etf) and SO_TXTIME
without error injection, and tested with a KUnit + KASAN reproducer.

Fixes: 25db26a91364 ("net/sched: Introduce the ETF Qdisc")
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
Targeting net-next without Cc: stable as direct root, mqprio, and taprio
setups hit TC_H_ROOT or TCQ_F_NOPARENT on etf and this dates back to
v4.19. Also checked against "[PATCH net-next v18 0/4] net/sched: cap the
accounted backlog before it can wrap" (no hunk overlap in sch_etf.c).

AI tools assisted with the local KUnit test and polishing the commit
message; I reviewed the scheduler code, the fix, and the test results.

 net/sched/sch_etf.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/sched/sch_etf.c b/net/sched/sch_etf.c
index aaafcf640b..338baa6493 100644
--- a/net/sched/sch_etf.c
+++ b/net/sched/sch_etf.c
@@ -201,7 +201,9 @@ static int etf_enqueue_timesortedlist(struct sk_buff *nskb, struct Qdisc *sch,
 static void timesortedlist_drop(struct Qdisc *sch, struct sk_buff *skb,
 				ktime_t now)
 {
+	unsigned int prev_backlog = sch->qstats.backlog;
 	struct etf_sched_data *q = qdisc_priv(sch);
+	unsigned int prev_qlen = sch->q.qlen;
 	struct sk_buff *to_free = NULL;
 	struct sk_buff *tmp = NULL;
 
@@ -227,6 +229,8 @@ static void timesortedlist_drop(struct Qdisc *sch, struct sk_buff *skb,
 	}
 
 	kfree_skb_list(to_free);
+	qdisc_tree_reduce_backlog(sch, prev_qlen - sch->q.qlen,
+				  prev_backlog - sch->qstats.backlog);
 }
 
 static void timesortedlist_remove(struct Qdisc *sch, struct sk_buff *skb)
-- 
2.43.0

