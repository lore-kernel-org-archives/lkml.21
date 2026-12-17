Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517669;
	b=FPMYBxb9HyqyUxgifwLvaILRYEp5SM2/iQ3yly06INcl9bMsYqswnsfVFjVJItoh280q
	 J1YbmSP67dZbKpHVSoL1ZUgW+mSkYQ2745iDXZZ96ut1uIE8Y/9wucIOoKunmMlxrl8be
	 nQ2fYwpfydOu1JgUrp+jbKMSrWIocjhkBU5QJwaLp7ao9uTORkq4gq8WPFWChd83H3CMQ
	 Cbrenc/MlwyO0vlEb6fNaeOWIIyjUBPBWask62iPcZ5LP0ntn4Juy9/fxsq6Ipfprw264
	 0tCgUyfo23pnVOgISfEcHgjPYmYZD8XyGut50vBTDPykhciDqyclhQpJCzDEtsLTogg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517669;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=co4sAsXEnDWasXFfekP9MlZzLsRkiHXENONii8bAZ8k=;
	b=RFDuV+/h22TQytCefTO5Q5RshCkmFWwQxaAwd5+gfMF9AVyr8hXZl80FuDmqVGo6uAFW
	 sFkiJjzfVr8hYRNObFd54dMh2OuP1oWp9GmnXdXt+XaJatWDBjAlGyemnA2cQjXCip61T
	 pcn7uhBhYpd7fBvRo0TxR3wTAaJhno/tfngKY8pW3Vw581LpXC9mk4GK2QPClQrBClOYH
	 Z22ECAKWtVLeSG5GRjWUtjarvMAONJDpzeaZKb5Tkmwcx2E0l4YYCu9r8on5JoPja3Q+t
	 WVYcArNh5DNhWe6M4Z5hRyeDTFdSKipnzaPZurP7kYG/MDyLbSMebZVtRh0L7D0We3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EzmgzXex;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0F56606A334;
	Thu, 17 Dec 2026 14:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F56606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EzmgzXex
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=co4sA
	sXEnDWasXFfekP9MlZzLsRkiHXENONii8bAZ8k=; b=EzmgzXexY344cvMk8XK+S
	M/pOws3p8SoFF4BZOhaNfZagxM0b4y7GtJ9TWIEhKBOy994Dzqxiq3Ez1d6X/lx0
	wln8qAKb5JbI2tUzjypzpEGkLhq6LBLgvXuOMQAxGXx0tmWqtLY2e/jl4spAmfDN
	BRJO9K3qoq4Hgk7sJxVMzM=
Received: from jbt.. (unknown [183.173.30.191])
	by web2 (Coremail) with SMTP id yQQGZQAXRGg48SNrkbK7AQ--.55687S2;
	Thu, 17 Dec 2026 22:27:15 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Simon Horman <horms@kernel.org>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: [PATCH net] net_sched: do not defer qdisc_dequeue_drop() when root is not running
Date: Thu, 17 Dec 2026 22:27:04 +0800
Message-ID: <20261217142704.839675-1-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yQQGZQAXRGg48SNrkbK7AQ--.55687S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCw48XFW5Gr1fKw45Aw47Jwb_yoW5GrW3pF
	1q9FyUKrn7XrWYvrWkZrW7Xw4xWwsxKwsrX3y0gr4rJwn8ta4Fqan29w15JFnrurWS9w47
	tFsru347CF1rCFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPj14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14
	v_Xryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8Jw
	CI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUrwIDUUUU
	U
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgEEDGsjyMcxVAAAsp

Commit a6efc273ab82 ("net_sched: use qdisc_dequeue_drop() in cake,
codel, fq_codel") deferred fq_codel dequeue drops via to_free, and
commit a6bd339dbb35 ("net_sched: fix skb memory leak in deferred qdisc
drops") gated deferral on root->flags & TCQ_F_DEQUEUE_DROPS. Both
assumed callers execute between qdisc_run_begin() and qdisc_run_end(),
where qdisc_run_end() drains root->to_free.

fq_codel_change() violates that assumption: when shrinking limit or
memory_limit under RTNL and sch_tree_lock(), it trims packets via
qdisc_dequeue_internal(sch, false) -> fq_codel_dequeue() ->
codel_dequeue() -> drop_func() -> qdisc_dequeue_drop() without
qdisc_run_begin(). On a congested root fq_codel (including a per-TXQ
leaf such as under mq/mqprio, where qdisc_root_sleeping(sch) == sch),
CoDel drops are queued on root->to_free when root is not running.
Since only qdisc_run_end() drains to_free, those skbs stay stranded
even across qdisc_reset() until a later qdisc_run_end(), and leak if
the qdisc is destroyed first.

Check qdisc_is_running(root) before deferring to root->to_free,
otherwise falling back to the existing immediate kfree_skb_reason()
path. Since TCQ_F_DEQUEUE_DROPS roots are never TCQ_F_NOLOCK, both
qdisc_dequeue_drop() and qdisc_run_end() run under qdisc_lock(root),
so any skb deferred while root->running is set is detached before
root->running is cleared.

Found by a formal verification tool under development, reproduced and
tested with a local in-kernel ARCH=um KUnit + KASAN test against
unmodified net/sched code without error injection; tc-testing
selftests were not run.

Fixes: a6efc273ab82 ("net_sched: use qdisc_dequeue_drop() in cake, codel, fq_codel")
Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
---
AI tools assisted with the local KUnit test and polishing the commit
message.

 include/net/sch_generic.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
index 1acaadb3e2..07fce01706 100644
--- a/include/net/sch_generic.h
+++ b/include/net/sch_generic.h
@@ -1244,7 +1244,7 @@ static inline void qdisc_dequeue_drop(struct Qdisc *q, struct sk_buff *skb,
 	rcu_read_lock();
 	root = qdisc_root_sleeping(q);
 
-	if (root->flags & TCQ_F_DEQUEUE_DROPS) {
+	if ((root->flags & TCQ_F_DEQUEUE_DROPS) && qdisc_is_running(root)) {
 		tcf_set_qdisc_drop_reason(skb, reason);
 		skb->next = root->to_free;
 		root->to_free = skb;
-- 
2.43.0

