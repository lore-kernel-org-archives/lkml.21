Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378238;
	b=VqYtiVq1DTZugKh1/HfpgpOpu7SsA/o/Z6rK1P9Tl3wR5Cu+/1N/IfJlFJlc+cA6EMxj
	 1w9riPuyIpr8YHXWJK5aV6oL8dEwmPEztP+efp6iRJUyNHfiYKZbrd19P5LF36rdAsZlR
	 qbMHuRyCgzBPZUT7VQdv41XfZf3hjgdvQ9ZE02FA13WCzQqoeO0x/0w8m2vAGZRszJIt7
	 +BFV6+KIPVN8ivXvvptKgyIdfII776ew5q+fum8jKTEwcZ9EfmENzW/Hmt5/7pkZe/fgY
	 uE4hWV+Z7L0gVgOgRlyFsY84zL7EUmYIpFcpPQqGx5FOmWE+WqlBcabDDUhx3wBK3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378238;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9X1yeSRUJ+BLN0cJiEtRhSw4X7OYTiSl1QNArgFLU0s=;
	b=xxVxwnL4jDuYbPezuVscBEHWx5MGIDREIrHxvflJVzFS3FzAwIHBDf8KHfOTDNS3qcGG
	 weJIGIWyjKeIgrDJhv2iAX59dQateT8CjNfaqcLJ4occcPOxMKxvYJpGPv6vT6WWEdQhz
	 7I+IJ9deYoz9EfbkDtJowcQf11GdLK61oRPUck7+8rv6aG1ExLX2UpqszEIZrKs6EJF9C
	 tuViNnTIyu8uAhgprwFx2mEHujN2Si2SHwDZNhhd012jQNvKbqJ7BZ7nQdU6TBHoLDG+9
	 thQk2HMBD4S48hryddxARHZ64dbOdkFFu0kBhG+y7s2dfxaNBfz/QaazlzFkG7dlNQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqaMunhg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B01606A31A;
	Sun, 27 Dec 2026 13:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqaMunhg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA4B31F000D9;
	Sun, 27 Dec 2026 13:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798378237;
	bh=9X1yeSRUJ+BLN0cJiEtRhSw4X7OYTiSl1QNArgFLU0s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SqaMunhgu9fCOYxcQurnOPk5+mNq+Ojj4mEwKOQ9lXjMNezPRC1B8Htna7rN78CY7
	 P3ieKNoDtAUi2lJr3KZXmqBIsDuoOiFrcWuwZ4vDYYlE60aeU8ZQS8eNCuCvB+CkL/
	 WFidv0LLh4MzL4vOzKSv2lOljFdkDWtqpaA/2E0CamGjoA19uNBQLk354dCXFpvoBi
	 y/jLrlpvuxDnbD68ZLVn4NlDKUA1ZDnaqOmbMz0x+bNw3ogJrZteFFErZ0vpUGIA2p
	 jf5w8F5M53XtGNz/6Mt2ETzKuwPd6A6Kdv/+gGU/PWUzKH/XL60XJ66dER4T/Sx7q5
	 BuJfyzIAPh98w==
Subject: Re: [PATCH net] net/sched: sch_qfq: handle reentrant qlen_notify in
 qfq_dequeue()
From: netdev-bot+sashiko@kernel.org
To: pikaball@foxmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Jeremy.Jean@oss.cyber.gouv.fr
Date: Sun, 27 Dec 2026 13:30:36 +0000
Message-ID: <179837823646.179043.15692715250865878555@kernel.org>
In-Reply-To: <tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com>
References: <tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix covers only two of the three child ->peek() calls made
  under qfq_dequeue().
- [Medium] The two-class reproducer in the commit message cannot produce
  the LIST_POISON2 fault attributed to it.
- [Medium] The new checks in qfq_dequeue() take 'goto retry' even when
  qfq_peek_skb() returned a valid packet.
- [Low] In qfq_dequeue(), the retained comment above the second
  qfq_choose_next_agg() call says 'If we get here, there are other…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the comment on
  'len' in qfq_dequeue() ('0 means no more active classes in in-service…

--

net/sched: sch_qfq: handle reentrant qlen_notify in qfq_dequeue()

A child qdisc can drop its last packet during ->peek() and re-enter
qfq_qlen_notify(), which changes q->in_serv_agg while qfq_dequeue() still
uses a stale local copy. The patch reloads q->in_serv_agg and retries when
it changes or the peeked class becomes inactive, and returns NULL when
qfq_choose_next_agg() finds no eligible aggregate.

> Discovered by an AI code review agent and reproduced in QEMU (KASAN) on
> an unmodified kernel without error injection: attach a root qfq qdisc
> with two classes on lo, place sch_netem (delay) feeding a zero-limit
> child pfifo under the first class and a normal pfifo under the second,
> enqueue one packet into each class, let the delayed packet expire on
> peek, and delete the second class.
>
> Before this patch, deleting the second class faults on LIST_POISON2 in
> qfq_deactivate_agg().

[Severity: Medium]
Can this two-class setup reach the LIST_POISON2 fault in
qfq_deactivate_agg()? This is from reading the unpatched source, not from
running the reproducer.

If the two classes are in separate aggregates A and B, with one packet
queued in each and A in service:

unpatched qfq_dequeue()
  qfq_peek_skb(A)
    netem drops the packet
    qdisc_tree_reduce_backlog()
      qfq_qlen_notify()
        qfq_deactivate_class()
          qfq_deactivate_agg(A)
            q->in_serv_agg = qfq_choose_next_agg(q);   <- takes B
  sch->q.qlen is still 1, so the "no aggregate to serve" exit is skipped
  qfq_choose_next_agg()                                <- returns NULL
  qfq_peek_skb(NULL, ...)

That is case 2 from the commit message, and it oopses in the dequeue path
before the second class can be deleted.

If the two classes have the same weight and lmax, qfq_find_agg() puts them
in one aggregate:

	if (agg->lmax == lmax && agg->class_weight == weight)
		return agg;

The active list is then not empty after the drop, so qfq_deactivate_agg() is
not called and nothing faults.

The quoted qfq_delete_class() trace seems to need at least a third active
aggregate, so that the second qfq_choose_next_agg() returns a non-NULL
aggregate and strands the first choice.

Could the recipe and the "Before this patch" sentence be corrected,
including the need for the classes to differ in weight or lmax?

> diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
> index 3e2b40bea6686..bdade1373ba7b 100644
> --- a/net/sched/sch_qfq.c
> +++ b/net/sched/sch_qfq.c
> @@ -1104,17 +1104,24 @@ static void qfq_schedule_agg(struct qfq_sched *q, struct qfq_aggregate *agg);
>  static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
>  {
>  	struct qfq_sched *q = qdisc_priv(sch);
> -	struct qfq_aggregate *in_serv_agg = q->in_serv_agg;
> +	struct qfq_aggregate *in_serv_agg;
>  	struct qfq_class *cl;
> -	struct sk_buff *skb = NULL;
> +	struct sk_buff *skb;
>  	/* next-packet len, 0 means no more active classes in in-service agg */
> -	unsigned int len = 0;
> +	unsigned int len;

[Severity: Low]
This isn't a bug introduced by this patch, but is the comment on len in
qfq_dequeue() accurate?

qfq_peek_skb() only writes *len when the child's ->peek() returns a packet.
len is therefore also 0 when the head class is still active but its child
returned NULL, for example netem holding a packet that has not expired yet.

The block comment before this test omits that case too:

	if (len == 0 || in_serv_agg->budget < len) {

With this patch, if the first peek ran and this test is reached with
len == 0, the class is still active, because a deactivated class goes to
retry. Could both comments be updated to cover this?

>  
> +retry:
> +	in_serv_agg = q->in_serv_agg;
>  	if (in_serv_agg == NULL)
>  		return NULL;
>  
> -	if (!list_empty(&in_serv_agg->active))
> +	len = 0;
> +	skb = NULL;
> +	if (!list_empty(&in_serv_agg->active)) {
>  		skb = qfq_peek_skb(in_serv_agg, &cl, &len);
> +		if (q->in_serv_agg != in_serv_agg || !cl_is_active(cl))
> +			goto retry;
> +	}

[Severity: Medium]
Can this goto retry in qfq_dequeue() strand a packet when qfq_peek_skb()
returned a valid skb? The same question applies to the second check, after
qfq_choose_next_agg().

With a nested QFQ child, the peek can deactivate the outer class and still
return a packet. From reading the source (not executed), take:

  outer QFQ class -> inner QFQ -> prio
    band 0: netem delay, holding P1
    band 1: netem delay feeding a zero-limit pfifo, holding P2

with both packets delayed at enqueue and expired by the next dequeue:

outer qfq_peek_skb()
  qdisc_peek_dequeued(inner QFQ)
    inner qfq_dequeue()
      qdisc_qlen_dec()                  <- inner qlen 2 -> 1
      agg_dequeue()                     <- removes P1
        qdisc_peek_len(prio)
          prio_peek()
            netem in band 1 drops P2
            qdisc_tree_reduce_backlog() <- inner qlen 1 -> 0
              outer qfq_qlen_notify()   <- outer class deactivated
    P1 is stored in the inner gso_skb, inner qlen back to 1

The outer qfq_dequeue() then has skb == P1, but cl is inactive, so it goes to
retry. If this was the only active class, q->in_serv_agg is now NULL and
qfq_dequeue() returns NULL.

P1 stays queued with sch->q.qlen non-zero and no active class, until another
packet is enqueued to the same class.

Before this patch, the same sequence delivered P1 when the aggregate had
enough budget. Should a non-NULL skb from a deactivated class be served, or
the class reactivated, instead of retrying unconditionally?

>  
>  	/*
>  	 * If there are no active classes in the in-service aggregate,
> @@ -1151,7 +1158,11 @@ static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
>  		 * choose the new aggregate to serve.
>  		 */
>  		in_serv_agg = q->in_serv_agg = qfq_choose_next_agg(q);
> +		if (!in_serv_agg)
> +			return NULL;

[Severity: Low]
This isn't a runtime problem, but the comment above this
qfq_choose_next_agg() call in qfq_dequeue() still says:

	/*
	 * If we get here, there are other aggregates queued:
	 * choose the new aggregate to serve.
	 */

The new check handles the case where no aggregate is queued, which happens
when sch->q.qlen is non-zero but q->bitmaps[ER] is empty in
qfq_choose_next_agg().

Could the comment say when NULL is possible, or describe the check as
defensive?

>  		skb = qfq_peek_skb(in_serv_agg, &cl, &len);
> +		if (q->in_serv_agg != in_serv_agg || !cl_is_active(cl))
> +			goto retry;
>  	}
>  	if (!skb)
>  		return NULL;

[Severity: High]
Is a third ->peek() under qfq_dequeue() left without revalidation? Right
after this point, qfq_dequeue() calls agg_dequeue(), which peeks the child
again through qdisc_peek_len():

net/sched/sch_qfq.c:agg_dequeue() {
	...
	else if (cl->deficit < qdisc_peek_len(cl->qdisc)) {
		cl->deficit += agg->lmax;
		list_move_tail(&cl->alist, &agg->active);
	}
	...
}

A drop during that peek re-enters qfq_qlen_notify() ->
qfq_deactivate_class() -> qfq_deactivate_agg(). That charges the aggregate
and replaces q->in_serv_agg, while agg_dequeue() and qfq_dequeue() keep
using the old one.

There look to be two outcomes, both from reading the source rather than
running it.

First, when the peek returns NULL (for example netem feeding a size-limited
bfifo), charge_actual_service() computes agg->F before the current packet is
debited. This line in qfq_dequeue() then updates an aggregate that has
already been charged:

	in_serv_agg->budget -= len;

Is the service for that packet ever accounted for?

Second, can a deactivated class be linked back into an unscheduled
aggregate? Take cl as the only active class of in-service aggregate A:

  outer QFQ class cl -> inner QFQ -> prio
    band 0: pfifo, holding P0 and P1
    band 1: netem delay feeding a zero-limit pfifo, holding expired P2

outer qfq_dequeue()
  qfq_peek_skb()                        <- returns P0, new checks pass
  agg_dequeue(A, cl, len)               <- removes P0
    qdisc_peek_len(inner QFQ)
      qdisc_peek_dequeued()
        inner qfq_dequeue()             <- takes P1, inner qlen 2 -> 1
          agg_dequeue()
            qdisc_peek_len(prio)
              netem drops P2
              qdisc_tree_reduce_backlog()
                outer qfq_qlen_notify()
                  list_del_init(&cl->alist)
                  qfq_deactivate_agg(A) <- replaces q->in_serv_agg
      returns the length of P1, not 0
    list_move_tail(&cl->alist, &A->active)

The last step runs if cl->deficit is smaller than the length of P1, for
example with lmax 1500 and two 1000 byte packets.

A is then neither in service nor in a group slot, but cl_is_active(cl) is
true, so later enqueues never reschedule A and the class is starved.

Deleting the class afterwards would go through:

qfq_delete_class()
  qdisc_purge_queue()
    qfq_qlen_notify()
      qfq_deactivate_class()
        qfq_deactivate_agg(A)
          qfq_slot_remove()
            hlist_del(&agg->next)       <- A was already unlinked

qfq_reset_qdisc() reaches the same hlist_del() through
qfq_deactivate_class(). Isn't this the same LIST_POISON2 fault that the
commit message describes?

The agg_dequeue() code predates this patch, but should the fix also
revalidate q->in_serv_agg and cl around that peek?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_2E5E2B621ACC42565CE3B660BF47D5777505%40qq.com
