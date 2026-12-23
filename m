Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028415;
	b=oMP26QSnE/4tM2pkw2tdL9PqzuKN27J9ijs0Y3LGK/fQROCmm1RTZjWtAl4Z+tcMkBUV
	 gbq6JHtcUL2bI8lAPw+e/Q6S3gApz8D9w1rkqw+BvvalpGCJjaSAx4k3NbiYah02oGNCf
	 CSha//Kl2ngLVlgbp8lQ0QhQgWYxlfqk4GPOSg1GSc3vWeidpt+M+7icf5Yp7l5Z5uQJS
	 4A3whUlRbcUyHfAxatR6BsrPmSBiigiHoykqDPDESDzMdmSNdOts0a+FXH3rVDzoC1iZm
	 2PULmLKOl9oqKTrOHlW1TXsx7+yJggSE99GfjzFXTeVCjC8okf+26AhjJ2JBAF3CgLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028415;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2a1gvktN473RYngjgad2BTRE/lnINR40TYGoENdehPA=;
	b=HDcMxPRJF1niZNCIZ2h4ugpbaexhETMLzkBdMes+B0zxvx44cE3K6oOeHtzTw9uMyQEA
	 7YpvlHSx2Zl0p/2GnDSiwBF27B2KANniHPUhmBHWxaRKZUkTMArLNIv3Z8bMbxikrQgfT
	 qTilH1nEI/+XlWK+fBzxztMQW/ChMFboA7oG7RLRcxDEvB3Weclym4tsSYRwT8vpw2JPW
	 p9ooSTYR70RBXD8qN+zkY+yDmhTBdMjeHxq2xwc+6rsnP3v4KFtspFRA3+scLTRXiRSnq
	 e31+d4oVtfMZiZQddvQ7dzzO3AlzxzZkaag+YOfeu/N/rSElJMcHLzfZ9hNeQOVErdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YTO/ITr+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B7F606A31F;
	Wed, 23 Dec 2026 12:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTO/ITr+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18E91F000D9;
	Wed, 23 Dec 2026 12:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028415;
	bh=2a1gvktN473RYngjgad2BTRE/lnINR40TYGoENdehPA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YTO/ITr+lNGfTu68KvQgCXpY26Xt/hjGuxECk2Zaepj6zHvt0e2E7B/aghrH36VaO
	 7SHR/APu9vw2wd8PDnyoO+Y2Sg1UMiEirj4QVXjH8zKDen9S2dZuChHhDzeX9+OZVa
	 l94NKiN277v6412cRtGqe+aZHPljslteyMw638k2z3b0JXL11Osxc9Lu8UNKyQlSdR
	 lslYuOHA7zOtCfJkyHDlLf35HOV634HARdfSt2u66ESL3v7oK0egexUbrRSvd7HYq9
	 AscXPHKGxyystp2cEZtFHOaiqcLci/Ilurej/kSuWGyl/kAAtJ1D+VkblMuOHgmkgR
	 PPfCYXHV4R8kQ==
Subject: Re: [PATCH net] net/sched: cls_api: prevent tcf_block UAF on
 concurrent chain detach
From: netdev-bot+sashiko@kernel.org
To: xy@heapracer.io
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, vladbu@nvidia.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:20:14 +0000
Message-ID: <179802841455.179043.18304370179260657894@kernel.org>
In-Reply-To: <20261219191604.112025-1-xy@heapracer.io>
References: <20261219191604.112025-1-xy@heapracer.io>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves a new tcf_block use-after-free in the race it
  targets.
- [Low] Two comments no longer match the lifetime rules.

--

net/sched: cls_api: prevent tcf_block UAF on concurrent chain detach

This patch adds a block->putting flag. When __tcf_block_put() drops the
last reference and chain_list is non-empty, it sets the flag under
block->lock so that a concurrent tcf_chain_detach() does not free the
block. After tcf_block_flush_all_chains() returns, __tcf_block_put()
clears the flag and destroys the block itself if chain_list is now empty.

> diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
> index bd0d635fe3fed..4e4b8903f3a5c 100644
> --- a/net/sched/cls_api.c
> +++ b/net/sched/cls_api.c
> @@ -565,7 +565,8 @@ static bool tcf_chain_detach(struct tcf_chain *chain)
>  		block->chain0.chain = NULL;
>  
>  	if (list_empty(&block->chain_list) &&
> -	    refcount_read(&block->refcnt) == 0)
> +	    refcount_read(&block->refcnt) == 0 &&
> +	    !block->putting)
>  		return true;
>  
>  	return false;

[Severity: High]
Can this still lead to a tcf_block use-after-free, with the roles of
the two threads swapped?

Before this patch, a false return here meant that something else kept
the block alive: either block->refcnt > 0 or other chains still on
chain_list. In the new case, chain_list is empty and refcnt is 0, so
nothing holds the block once the caller drops block->lock.

The only caller, __tcf_chain_put(), keeps using the block after it
unlocks:

net/sched/cls_api.c:__tcf_chain_put() {
    ...
	if (refcnt == 0)
		free_block = tcf_chain_detach(chain);
	mutex_unlock(&block->lock);

	if (refcnt == 0) {
		tc_chain_tmplt_del(tmplt_ops, tmplt_priv);
		tcf_chain_destroy(chain, free_block);
	}
}

For flower, tc_chain_tmplt_del() ends up in fl_hw_destroy_tmplt():

net/sched/cls_flower.c:fl_hw_destroy_tmplt() {
	...
	struct tcf_block *block = chain->block;
	...
	tc_setup_cb_call(block, TC_SETUP_CLSFLOWER, &cls_flower, false, true);
}

tc_setup_cb_call() reads block->lockeddevcnt, takes
down_read(&block->cb_lock) and walks block->flow_block.cb_list.

Take an explicitly created chain C that has a flower template and is
also referenced by a goto_chain action:

CPU1 (__tcf_block_put)
  block->putting = true
  tcf_block_flush_all_chains()
    drops the explicit ref on C, flushes C, puts the iterator ref
    (C is now held only by the action)

CPU2 (tc_filter_wq)
  free_tcf()
    tcf_chain_put_by_act(C)
      __tcf_chain_put()
        tcf_chain_detach() returns false because putting is true
        mutex_unlock(&block->lock)
        tc_chain_tmplt_del()
          fl_tmplt_destroy()
            fl_hw_destroy_tmplt()
              tc_setup_cb_call(block, ...)

CPU1
  mutex_lock(&block->lock)
  block->putting = false
  free_block = list_empty(&block->chain_list)   /* true */
  mutex_unlock(&block->lock)
  tcf_block_destroy(block)   /* mutex_destroy + kfree_rcu */

CPU2 runs in process context outside any RCU read-side critical
section, and down_read() can sleep. So kfree_rcu() does not protect the
block on this path.

Without this patch, CPU2 would get true from tcf_chain_detach() and
destroy the block only after tc_chain_tmplt_del() had returned.

Is a different approach needed so that the thread that frees the block
cannot overlap with another thread still using it after unlock? Two
options would be holding a real reference on the block across
tc_chain_tmplt_del(), or having __tcf_block_put() wait for chain
detaches that are still in progress.

> @@ -1336,6 +1337,11 @@ static void __tcf_block_put(struct tcf_block *block, struct Qdisc *q,
>  		 */
>  		bool free_block = list_empty(&block->chain_list);

[Severity: Low]
This isn't a bug, but two comments about block lifetime look out of
date after this change.

The comment just above here in __tcf_block_put() still says:

		/* Flushing/putting all chains will cause the block to be
		 * deallocated when last chain is freed. However, if chain_list
		 * is empty, block has to be manually deallocated. ...

While putting is set, freeing the last chain no longer frees the block.
__tcf_block_put() frees it after the flush.

tcf_block_flush_all_chains() still says:

	/* Last reference to block. At this point chains cannot be added or
	 * removed concurrently.
	 */

That concurrent removal is the race this patch guards against. Should
both comments be updated?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219191604.112025-1-xy%40heapracer.io
