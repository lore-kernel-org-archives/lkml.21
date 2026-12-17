Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509373;
	b=fqzcjipgxPWOMeG7roOAVUnLe8fA80c8J9uNhbcjxQ8fSGkvC69Y/NRMEJDpK+wTKaKS
	 1a0lxRBxbioi+Y2Iq7yh7zHTryUmo1VAN9SOYNjeUlexHvxgP9/v+fA/EfksMxpY3LGjq
	 5rqB2GflMzICuENRj6+qkcTtL8U7Jc083QrOxOYovYiwNtwNAq2JP1NwT0Dg2MlQ1AWHX
	 BNZRI6EqaCPS+W0graZ4QKVeBVKyiKc2ZuhKmB68Yz1kxa9PMPOfVNBRbtlaUAavl+SgP
	 MgClEPjgFSycP6+0asqwsHsAf+tQ2OXRqKgDELcgwcq5aG00Lk98fm0O0mj9+vSrrsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509373;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fPjGbRDXwpCYkJD1GNKtKk4C0gTt1tKmk9t9yWf4n/U=;
	b=WxRedsf+YCZXnrddzSFBvD3B4NkWo1oGkn2MeXwRf2iddPOAuyBFIhcfS2tQJK54RHHq
	 +1bhuLbOk7htVtPHHsp3Dz+L7Q3dKC1I9yFcwUCCrmp2hmtq2d1Yk9r7EDdwxJWcup2Vz
	 TNTCIYqp22t6ZC4dsfk2yFWbTxFA2RpByUsE3MkNTCcK6D6xOMJwmL5lJry0/21M3+QrV
	 etxDU9pFbILJMkLtzRfSu++CnjeWw4aeUfa19+sdLARqHIxX+0+HaiIlXdtjX0N3Cd8U6
	 7lsuAa6rQcSq/R/+PnKYX3QqX1/E2HuuwUFu+/fKMRFEX7EN6aMz3S0PzTZnL8u0a2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pdeJEmP2;
	arc=none smtp.remote-ip=95.215.58.68
Received: from mta1.migadu.com (out-68.mta1.migadu.com [95.215.58.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7607606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7607606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pdeJEmP2
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0vzVfFvx5WHAy52qmS9K6G2f3du/qTPqeE3OKoqUrRw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797509369; v=1; x=1798114169;
 b=pdeJEmP2whmO/O4Awdp6OS+qIUhefWvtmBtirNpGNCOwedyakuKFkPQPAazoBSaMds3TxImG
 n7/D9jzXwDfLmX7T5l2D73yoTVd0b6IrS7W85sMUwvwdNUxZq6+jouTuuUMven1ll5p9Hxdabrm
 Nu8bKkPmNjs+q9D4B7CIksLQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ab7b91929d90ba7d;
	Thu, 17 Dec 2026 12:09:29 +0000
X-Mizu-Trace-ID: ab7b91929d90ba7d
X-Migadu-Flow: FLOW_OUT
Message-ID: <e8656602-d579-46b9-8ba2-aacf2d3aaa44@linux.dev>
Date: Thu, 17 Dec 2026 20:09:18 +0800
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
Subject: Re: [PATCH 04/13] cgroup: Add css_task_iter_clear_cur_cset()
To: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>,
 Zhan Xusheng <zhanxusheng1024@gmail.com>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-5-tj@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261215205342.1042564-5-tj@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/2026 4:53 AM, Tejun Heo wrote:
> css_task_iter pins the css_set it is walking and links itself on the
> css_set's ->task_iters so that a leaving task can be skipped. This is undone
> in three places: where the iterator moves on to the next css_set, at the end
> of the walk and in css_task_iter_end().
> 
> Gather them into css_task_iter_clear_cur_cset(), which also clears
> ->task_pos as it points into the css_set. This will make it easier to
> separate the walking of css_sets from css_task_iter. No functional change.
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> ---
>   kernel/cgroup/cgroup.c | 33 +++++++++++++++++++++------------
>   1 file changed, 21 insertions(+), 12 deletions(-)
> 
> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index 7d2f08887118..5268f430bf37 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -5326,6 +5326,24 @@ bool css_has_online_children(struct cgroup_subsys_state *css)
>   	return ret;
>   }
>   
> +/**
> + * css_task_iter_clear_cur_cset - Drop the css_set a task iterator is walking
> + * @it: the iterator of interest
> + *
> + * Unregister @it from the css_set it is walking, if any, and unpin the css_set.
> + */
> +static void css_task_iter_clear_cur_cset(struct css_task_iter *it)
> +{
> +	lockdep_assert_held(&css_set_lock);
> +
> +	if (it->cur_cset) {
> +		list_del(&it->iters_node);
> +		put_css_set_locked(it->cur_cset);
> +		it->cur_cset = NULL;
> +	}
> +	it->task_pos = NULL;
> +}
> +
>   static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
>   {
>   	struct list_head *l;
> @@ -5392,18 +5410,13 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
>   
>   	cset = css_task_iter_next_css_set(it);
>   	if (!cset) {
> -		it->task_pos = NULL;
>   		/*
>   		 * The walk is over. Drop the css_sets now as the iterator may
>   		 * stay around for long, e.g. in an open cgroup.procs file
>   		 * which was read to the end, and would keep them from being
>   		 * freed.
>   		 */
> -		if (it->cur_cset) {
> -			list_del(&it->iters_node);
> -			put_css_set_locked(it->cur_cset);
> -			it->cur_cset = NULL;
> -		}
> +		css_task_iter_clear_cur_cset(it);
>   		if (it->cur_dcset) {
>   			put_css_set_locked(it->cur_dcset);
>   			it->cur_dcset = NULL;
> @@ -5426,10 +5439,7 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
>   	 * walked and making css_set_move_task() advance iterators whose
>   	 * next task is leaving.
>   	 */
> -	if (it->cur_cset) {
> -		list_del(&it->iters_node);
> -		put_css_set_locked(it->cur_cset);
> -	}
> +	css_task_iter_clear_cur_cset(it);
>   	get_css_set(cset);
>   	it->cur_cset = cset;
>   	list_add(&it->iters_node, &cset->task_iters);
> @@ -5600,8 +5610,7 @@ void css_task_iter_end(struct css_task_iter *it)
>   
>   	if (it->cur_cset) {
>   		spin_lock_irqsave(&css_set_lock, irqflags);
> -		list_del(&it->iters_node);
> -		put_css_set_locked(it->cur_cset);
> +		css_task_iter_clear_cur_cset(it);
>   		spin_unlock_irqrestore(&css_set_lock, irqflags);
>   	}
>   

LGTM.

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

-- 
Best regards
Ridong

