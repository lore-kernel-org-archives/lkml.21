Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068246;
	b=YSPEGzJlrrveS+ZQyLiU6Ft6KM+qHCMxh98upcsEFc09GLX0f1OoTeqMFOZ+/sfcqvGA
	 EJeAHc6LBOduxBY4eMl/RHunjCTrYHjkBH02Nk4pcAX02uFmtWydhoem22WqdxDiGv6xE
	 p3rUwh68Mpr5+UGBbM2iKeOtS+cYCTi12pwBXv1M+iS9HllpQ4ugejB+J+WX+Y8bUrJgo
	 IF/Hr0BLD/0dnJ+WIA3ikJaMb6lQyKOd/kQ+afQn1SlfJit1PCCRfjkhswCYjXY0RJSjl
	 9Ua/1LE3b8rHGXZABAbZfPIDrjBZkwZjUlAWyURQ0IuLCXBPL1Xg7qSIfe5YAbnjUBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QLRZRj9qrpg2zBsllVsmo1aClQS5aLEHgI9wiierlFo=;
	b=pLj9X7ZL3Huwo6nTLRM9LnD3Fc4SdEEY8Bf5ANaMvRfGlbsMvR35HsoS/fi4vLdYQj+c
	 gJflZcgKXu9ZMTXl/Hwr+Hwf5Smi3SuLY5+V6YhsiFTN10K49zur41y3xstmbo9OX1gN/
	 G3FIROIaOS4TBLhgHMoOnaoNaKas40p/iO6KJr0GpaB5cRJ0+qaCRHSgMiIS238ccUdVP
	 GIhFwcjbX+l1N9YkQ12UgQjT4cK7IY10jwHnrkB5i2H5EtTBb+9m2y6MFg6dDQWjEgH+I
	 F2wWD0Do9rdpJwkNQWCVqpMnVFbZZ/yPvulfdwSi0vwI/7xc2+SWGHG2G04CAjMYZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=SJXQGM0H;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485C2606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 485C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=SJXQGM0H
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so3107770eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798068244; x=1798673044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLRZRj9qrpg2zBsllVsmo1aClQS5aLEHgI9wiierlFo=;
        b=SJXQGM0HzWeoRu1uiB1nKwXt9x9gPvSWc1LscFEeVsq3JizNGwOOSI/V/EH4JUWxGP
         Gq4qBNIJ0WTqPQILRS5V20AxbM5Bu0kumLmgg55nUr3uQW0elCVLYyIivQYTiXUyFr6s
         eJOIAOn2g0BReQf0a22MQw7YOOm7aZ0V27IWM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068244; x=1798673044;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLRZRj9qrpg2zBsllVsmo1aClQS5aLEHgI9wiierlFo=;
        b=W+oXkwiF/y9VkpKqDO6RIO1aqaL4wbcPe1KJCYXUVjnO9WW8vRgqsc+egBvccFMmyQ
         eBDUgg44+qRteSXbKuEKFE33zRRqtdsXlLI+v3zpIpq4vD+bJ4BQHMuq8Tj13KqMR2Vd
         AgoV7mrGS8OloyQg2mFrdW65SC67DlWsSXNItLCyCNqPercsX5iY/9dXHkP5Mcv4drMM
         H0LkWqVYz1YbxK0VngqXwjEznYZwBXNeirX/bP8DA/gUY5J6oKhQdrdID3bbKj2B2uZc
         0VbGrTBlF3tj9SOtEvAGzT88rEBFolbAtD/+zUSQGPS1w8wyI3XUrYrTz/qNDw9NbiLY
         KlbQ==
X-Forwarded-Encrypted: i=1; AL+hErEIIn4VjDvwhmxU3GonbLtZrCFT4ob9pSLp77sjaJk/CZFV6GJocBEGe9bsnK1LQPRDHYp4bZybhFvG64A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLaxTZfCbTRruOYgcN8JWC6U+HTN8I7QC53s3m8TQRpQFNwrBG
	8A/1ctisoFWwXW0OFFeWDZ9j3cimQTHkVpkvCZejNYhCUHznUBaedS8Pmv/dnIqLmA==
X-Gm-Gg: AZFdTZfQuzes+HXwO9HSKfGGVP2BfJTKsir8+8Pkoh2GPQJiPyk68a15Xj1/RA3/Oyk
	DNI2pq4N5mVZTMt4yPXPqBGB84f2QGE6JAZsLF+4KmNBkTrfKg0dhDQWgF9G+fRurQ3OmnIsFKF
	nUKKwuXvzjuORyuq8jHtUlPCO1u3tbsNUscj2GN3cNxaypxpYSX3XeI7MYUkCDKhtxQtdJ1QQnC
	aPkBe2Ce4iFESCL67mx9fYYHuHycHfDldCJfqKB7f/KKqxd2EgCVmytDyq6/hYeNLGosvXjSkkD
	QAE2G2hHVHIZdK6HypmQdqikZscUFyXcjoYpD2lP1LPcM5oOMGlQ+hsfZXkBQjU6wV6pzHrEf4f
	tkQuKTyvX/CgX+eKr4sZ73Y6HjEEIzA49RzdwTJEdXAG/qUJIV0GwZz3xLYHTgi7FIyZTPD3fcQ
	KrZa4vkNqETjhbPyctWPe/8feDf7boD1qeY//e3jSWg/V6ot6sSKO+P7sfAhXc4i1guLN9XX7sK
	bUxY8PMWwH40JZ2B6Yn6lmEUvtk64EUkTvfV8KwTHnrl6CK8c50jiept6q2W2/yiqV+mt8DLESK
	z55x02y1CjfHn2Xp24/dCUH8Nt269toVTTgKNiOaYl8thKIJjYpdp6KeuaFo
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr9231465eec.30.1798068244273;
        Wed, 23 Dec 2026 15:24:04 -0800 (PST)
Received: from ?IPV6:2804:14d:5c54:4d67::1c9d? ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm45142623eec.27.2026.12.23.15.24.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 15:24:03 -0800 (PST)
Message-ID: <94da4943-d87a-4170-99a4-3d25a5a79da8@mojatatu.com>
Date: Wed, 23 Dec 2026 20:23:59 -0300
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/sched: sch_qfq: handle reentrant qlen_notify in
 qfq_dequeue()
To: pikaball <pikaball@foxmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
References: <tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com>
Content-Language: en-US
From: Victor Nogueira <victor@mojatatu.com>
In-Reply-To: <tencent_2E5E2B621ACC42565CE3B660BF47D5777505@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 10:17, pikaball wrote:
> qfq_dequeue() caches q->in_serv_agg in a local pointer before calling
> qfq_peek_skb(), which invokes the active child qdisc's ->peek()
> callback. A child qdisc may drop its last queued packet during ->peek()
> (for instance sch_netem feeding a zero-limit child qdisc) and call
> qdisc_tree_reduce_backlog(), synchronously re-entering
> qfq_qlen_notify() -> qfq_deactivate_class() -> qfq_deactivate_agg().
> 
> When that occurs for the last active class of the current in-service
> aggregate, qfq_deactivate_agg() already charges it and selects a new
> q->in_serv_agg via qfq_choose_next_agg(), unlinking that newly chosen
> aggregate from its group slot with hlist_del() (setting pprev to
> LIST_POISON2) and advancing grp->S.
> 
> Once qfq_peek_skb() returns NULL (len == 0), qfq_dequeue() continues
> with its stale local in_serv_agg pointer and invokes
> qfq_choose_next_agg() a second time:
> 
> 1. If another aggregate is eligible, the second qfq_choose_next_agg()
>     overwrites q->in_serv_agg and strands the previously chosen
>     aggregate: it still holds active queued packets, is no longer
>     q->in_serv_agg, and has already been unlinked with LIST_POISON1/2.
>     Subsequent class deletion, qdisc reset, or netns teardown enters
>     qfq_slot_remove() and faults in hlist_del() on LIST_POISON2:
> 
>    [    5.827915] Oops: general protection fault, probably for non-canonical address 0xfbd59c0000000024: 0000 [#1] PREEMPT SMP KASAN NOPTI
>    [    5.830230] KASAN: maybe wild-memory-access in range [0xdead000000000120-0xdead000000000127]
>    [    5.832782] RIP: 0010:qfq_deactivate_agg+0x1a3/0xc40
>    [    5.842289]  <TASK>
>    [    5.842538]  qfq_qlen_notify+0x1b8/0x260
>    [    5.843489]  qdisc_tree_reduce_backlog+0x13f/0x440
>    [    5.844013]  qfq_delete_class+0x24a/0x530
>    [    5.845912]  tc_ctl_tclass+0xf5e/0x1230
>    [    5.851647]  rtnetlink_rcv_msg+0x37a/0xab0
> 
> 2. If no further aggregate is eligible on the second call,
>     qfq_choose_next_agg() returns NULL and qfq_peek_skb(NULL, ...)
>     dereferences a NULL pointer.
> 
> Reload q->in_serv_agg and retry whenever q->in_serv_agg changes or the
> peeked class becomes inactive across qfq_peek_skb() (bounded because
> each deactivation removes an active class and reduces sch->q.qlen), and
> return NULL when qfq_choose_next_agg() finds no eligible aggregate.
> 
> Discovered by an AI code review agent and reproduced in QEMU (KASAN) on
> an unmodified kernel without error injection: attach a root qfq qdisc
> with two classes on lo, place sch_netem (delay) feeding a zero-limit
> child pfifo under the first class and a normal pfifo under the second,
> enqueue one packet into each class, let the delayed packet expire on
> peek, and delete the second class.
> 
> Before this patch, deleting the second class faults on LIST_POISON2 in
> qfq_deactivate_agg(). Tested against the reproducer in QEMU after this
> patch, confirming clean packet delivery from the second class and clean
> class deletion and qdisc teardown; tc-testing selftests were not run.
> 
> Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR cost")
> Cc: stable@vger.kernel.org
> Signed-off-by: pikaball <pikaball@foxmail.com>
> [...]
>   net/sched/sch_qfq.c | 19 +++++++++++++++----
>   1 file changed, 15 insertions(+), 4 deletions(-)
> 
> diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
> index 3e2b40b..bdade13 100644
> --- a/net/sched/sch_qfq.c
> +++ b/net/sched/sch_qfq.c
> [...]
> @@ -1151,7 +1158,11 @@ static struct sk_buff *qfq_dequeue(struct Qdisc *sch)
>   		 * choose the new aggregate to serve.
>   		 */
>   		in_serv_agg = q->in_serv_agg = qfq_choose_next_agg(q);
> +		if (!in_serv_agg)
> +			return NULL;

Nit: can you add a DEBUG_NET_WARN_ON_ONCE(sch->q.qlen) before the return?
Hitting it with packets still queued means a child notified that it was
empty while still holding packets, which means qfq will stall until that
class gets another enqueue.

Also please add a tdc test for this one.

cheers,
Victor
