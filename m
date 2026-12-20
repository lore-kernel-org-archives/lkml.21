Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797803638;
	b=HuL01kSLtUJy1x+DRnq6BDgkc+mYT3KOBarWvRSPuPiWHt4qaTs0NcQgIkjH9gimwElY
	 dGqP7dkNsGc+OSmCnkzUpkW4LLA5MLG7uN9meFm1IX055fR2jN8qRr7IhbKzFRnuRsoFz
	 6iGYRym0IczaEeF0yQ26AzCo7FiyzXtzFppCxjFV0iR60siJvNcw6jMv3VRBPChFeLHo4
	 HSEI7HADGrup3hxvgFjiWN2z/D3qnYjoF5Xrcgz/gv5GODJvld7zkewnzRf/Cr/rnyvl/
	 YDULt79uGvOWAlovprBbuDSorhw11wOdjddZu/XLD/XV9FVsW1itP4aJMBvONOA9Xcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797803638;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sF6HZczDCPMXPnTcEAeVe93VyYl9YZVj9IVy2UtOe3g=;
	b=yXwgZMUohYhSGfKfSiBzVNV3WrdNqXi0OYryadIpj5W3AG0gU9D2T8Q5tjzEmR8B47H4
	 4Zafgv824aHmKmnsCSuBq8V1Ir0ssF4a8QQvvHZAjWLoOs+FEmrG5gG7kOWUXmDhgfIYh
	 GjHCydF1YFb1uYb6Op9DVi1SmPEokZ26uOdq+HG5he+3GCY+3hAPQQjY+30w2k2GE5uib
	 iSfTwnTGJjWvs53trO1dkz7BZCxWIRo2K7DEt43gynnrTPuPDmEIHlQpP1Mq/cw7KWPDa
	 Z1N6xwHgM4AFRHT7fv77udV6b2fYSHyoCHI2i+AmJatnRvNmlKB6zOAseDjv0hDKzSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMKrXc7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F449606A31A;
	Sun, 20 Dec 2026 21:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMKrXc7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EC4E1F000D9;
	Sun, 20 Dec 2026 21:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797803638;
	bh=sF6HZczDCPMXPnTcEAeVe93VyYl9YZVj9IVy2UtOe3g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YMKrXc7HpBUJhPJYjBRe4305+tl8eCVAmnqUvahzdtm36BdRrnRF/ZCNPGadzTUNE
	 9Q30tlc4+OpjTxhe/D5k44EyWhTE2OmTvV64MQ5CG8dlwTJPJ/a82hPZ0xZ2UU/Ty9
	 soydGMOAB2stiPK1Y/2CRCgOoCYqfEQCUcONs6EujMiAJ1jh/4gRLSPl/81HDK9aAV
	 u1LgzRZuYFdBJNcIvBRS2vpuo97YUG+yDtB0ZZqhCbmXGTnxEySmmj9ViOfWwuNlYy
	 Rvm48vJbQtLuaTN1E10fzs+ROpWawNLlUg0n6IShBF9U92nt72P0I3hZC/nO2cCAgl
	 L2HCEKGQp269Q==
Subject:
 Re: [PATCH net-next] net/sched: etf: update parent backlog on expired drops
From: netdev-bot+sashiko@kernel.org
To: jbt24@mails.tsinghua.edu.cn
Cc: vinicius.gomes@intel.com, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 21:53:56 +0000
Message-ID: <179780363696.3147.13604181645767978683@kernel.org>
In-Reply-To: <20261216213921.569679-1-jbt24@mails.tsinghua.edu.cn>
References: <20261216213921.569679-1-jbt24@mails.tsinghua.edu.cn>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch adds a qdisc_tree_reduce_backlog() call to
  timesortedlist_drop() in net/sched/sch_etf.c.

--

net/sched: etf: update parent backlog on expired drops

The patch makes timesortedlist_drop() call qdisc_tree_reduce_backlog()
after it drops expired packets. Without this, ancestor qdiscs keep stale
qlen, backlog and drop counters when etf sits under a parent such as cbs
or prio.

> diff --git a/net/sched/sch_etf.c b/net/sched/sch_etf.c
> index aaafcf640bc7e..338baa6493f44 100644
> --- a/net/sched/sch_etf.c
> +++ b/net/sched/sch_etf.c
> @@ -201,7 +201,9 @@ static int etf_enqueue_timesortedlist(struct sk_buff *nskb, struct Qdisc *sch,
>  static void timesortedlist_drop(struct Qdisc *sch, struct sk_buff *skb,
>  				ktime_t now)
>  {
> +	unsigned int prev_backlog = sch->qstats.backlog;
>  	struct etf_sched_data *q = qdisc_priv(sch);
> +	unsigned int prev_qlen = sch->q.qlen;
>  	struct sk_buff *to_free = NULL;
>  	struct sk_buff *tmp = NULL;
>  
> @@ -227,6 +229,8 @@ static void timesortedlist_drop(struct Qdisc *sch, struct sk_buff *skb,
>  	}
>  
>  	kfree_skb_list(to_free);
> +	qdisc_tree_reduce_backlog(sch, prev_qlen - sch->q.qlen,
> +				  prev_backlog - sch->qstats.backlog);

[Severity: Medium]
Can this tree walk read the wrong qlen when QFQ is the parent of etf?

timesortedlist_drop() runs from etf_dequeue_timesortedlist(), and by then
the parent's ->peek() has already returned the expired head.
etf_peek_timesortedlist() hands that skb back without dropping it:

    p = rb_first_cached(&q->head);
    if (!p)
        return NULL;

    return rb_to_skb(p);

For a tree such as DRR/HFSC -> QFQ -> ETF with SO_TXTIME packets that
expire while queued, the call chain is:

drr_dequeue() / hfsc_dequeue()
  qfq_dequeue()
    qfq_peek_skb()
      etf_peek_timesortedlist()     <- returns expired head
    qdisc_qlen_dec(sch)             <- QFQ qlen is now T-1
    agg_dequeue()
      qdisc_dequeue_peeked(etf)
        etf_dequeue_timesortedlist()
          timesortedlist_drop()
            qdisc_tree_reduce_backlog()

Here T is the number of packets in QFQ before this dequeue, and n is the
number of expired packets etf drops. When the walk in
qdisc_tree_reduce_backlog() moves from QFQ to the grandparent, it
decides whether to notify using:

    notify = !sch->q.qlen;

At that point QFQ's qlen is T-1-n, not T-n.

If T == n, QFQ's qlen briefly wraps to UINT_MAX, so the grandparent never
gets a qlen_notify for QFQ going empty. Under DRR, QFQ's class then stays
at the head of q->active. Each drr_dequeue() peeks QFQ, gets NULL, hits
qdisc_warn_nonwc() and returns NULL. Can sibling classes stall like this
until QFQ receives a new packet?

If T == n+1 and the one remaining in-time packet is not dequeued,
qfq_dequeue() restores the count with qdisc_qlen_inc(). By then the walk
has already seen 0 and sent a spurious qlen_notify. Under HFSC,
hfsc_qlen_notify() makes the class passive and removes it from the
eltree. hfsc_enqueue() only reactivates a class when this is true:

    first = !cl->qdisc->q.qlen;

That never happens again while QFQ still holds a packet. Would a
link-share-only HFSC class over QFQ then never be scheduled again? Under
DRR/ETS, the leftover packet would sit there until the next enqueue to
that class.

codel_peek(), fq_codel_peek() and dualpi2_peek() drop packets and call
qdisc_tree_reduce_backlog() inside ->peek(). That happens before QFQ's
pre-decrement. The other qdiscs that drop at dequeue time use
qdisc_peek_dequeued(), so they also drop during peek. As far as I can
tell, etf is the only child that now reaches this window.

Before this patch, the same tree was not in better shape. QFQ's qlen
stayed inflated with no active aggregates, so qfq_choose_next_agg() could
return NULL and qfq_peek_skb() would be called with it. Still, the commit
message describes the fix as covering any etf that is "not root and lacks
TCQ_F_NOPARENT", and that includes this topology.

Would either of these close the window: dropping expired packets at peek
time, as codel_peek() does, or moving qdisc_qlen_dec() in qfq_dequeue()
after a successful agg_dequeue()?

>  }
>  
>  static void timesortedlist_remove(struct Qdisc *sch, struct sk_buff *skb)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216213921.569679-1-jbt24%40mails.tsinghua.edu.cn
