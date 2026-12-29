Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587225;
	b=MhjYIYhHD2xFzvyTuJ5qDvMNQjwK8wbfIHN2Iw5Poo3l9lFxLAAO9vAw21+zFTV/WA1V
	 5zxT/RpAfaAiwVQlRQzaQeIHUtK4jQ8POFT7xPDoAbc6EbJZZE5sytXdXls/WVAQ9na1K
	 wnFpjFkmBGosj5XDFEaU6kd96+I8iCmmdIS6PnQZWywgWedUPUOqQb80ff/ZdWa5L9mf+
	 lLB5cL/H4VWCdzq/caGaKtBNRdu+X0aB3L1sTuvwY6zOxRh9EYFQIRESq6MTC8jn7Rokz
	 9cqaXtPUWUoOtUfsgk2IWICccVCNoqSeggg8VqZnzeY5/99zCNe7hQTbFZD1fTjINoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587225;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EBccyApp1rRZfHeqPcMU0pleIiZmqkZd1RGT/6md3Go=;
	b=v+EwWlxK1A85lOubclaZLSdPj/JMz3hWQuUg4kUjo5DpHF9suAZighttxTlysQggur7d
	 BsjbLZUpzTqKaRM0nE8IDMVxEKe1fdVI7AETiD2NnDLGn0U6tmioLszWK6C2hFBexsFoG
	 IqGIF9z6UhHuIB/0iYsMim6NWcapfcg6ENHcwfck0rwLf7Y6Do9EyJzjQF8msIXZDIBfd
	 WVvIEe4cx/mfNfpGpRHzmK3IlDDBfalWIFXmrEJgKl8cnSVEttiTLHmv4cxqbu+rUetDs
	 HuFrvPq8EhX/CMZnZg3cGSC/y2EMKvXBfJHdzEg4r8H9vd/U11HpeBl1ISXBb+w6ZLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRa958gP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E4E606A31F;
	Tue, 29 Dec 2026 23:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRa958gP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682F71F000D9;
	Tue, 29 Dec 2026 23:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798587224;
	bh=EBccyApp1rRZfHeqPcMU0pleIiZmqkZd1RGT/6md3Go=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fRa958gPWgI35rBz3WIPdJ5UcAFNnGxC4lmGfNjly30zSXp7nlrTcYI1XWog54r24
	 ANSWKQoibqy3uummS0wP7+abJGQSpKk5feCoJ/s4EzC9OrTJe2D9AJViZ8Ahn1fm+t
	 gbg+b/KvcVl59dwAbs5Pzj9hj23P7TisBH1Ed1RzdRN6YyO+hiZX0FWfIEWcX5HvRm
	 nOqj6mtmn38HmijOSYEgdSKJUDHRJY6NxGw+lZw9L8c9Z+IbhtxF715XoAQ6dSDwhe
	 RKy+VASJrmEGFWh0Qigs/0dhKbBJZ8Ash4NluDXdLy6n8zXpWFSP8Tp6WztJcKoqAN
	 Qw0wr+9uFwiTg==
Date: Tue, 29 Dec 2026 15:33:43 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Xin Yi Hsu <xy@heapracer.io>
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>, Jamal Hadi Salim
 <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, Vladimir Oltean <vladimir.oltean@nxp.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net/sched: taprio: start newly created qdisc
 deactivated
Message-ID: <20261229153343.6ebf6f51@kernel.org>
In-Reply-To: <20261219191618.163132-1-xy@heapracer.io>
References: <20261219191618.163132-1-xy@heapracer.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 19:16:18 +0000 Xin Yi Hsu wrote:
> A newly allocated taprio qdisc starts with __QDISC_STATE_DEACTIVATED
> clear, yet taprio_init() calls taprio_change() which arms
> q->advance_timer in software mode. Before the newly created qdisc is
> first activated through transition_one_qdisc() -- during qdisc_create()
> error unwind, while the device is down, or while the link has no
> carrier -- advance_sched() can fire and call __netif_schedule(sch).
> Because __QDISC_STATE_DEACTIVATED is not set, __netif_schedule() queues
> the never-activated qdisc onto softnet_data::output_queue so
> net_tx_action() runs qdisc_run(sch) -> taprio_dequeue() ->
> taprio_dequeue_from_txq().

The fix looks odd, the code seems like it wants to stop and start
the timer when necessary. Looks like change unintentionally starts
it which is what we should be addressing rather than adding
unidiomatic workarounds. 

> This causes use-after-free races on never-activated taprio instances:
> 
> - On a down device (where qdisc_graft() skips dev_deactivate()) or, by
>   code inspection, on an UP device without carrier (where
>   dev_deactivate_queue() only sees dev_queue->qdisc == &noop_qdisc) and
>   during qdisc_create() error unwind, taprio_destroy() calls
>   hrtimer_cancel(&q->advance_timer) and qdisc_synchronize(sch) before
>   freeing q->qdiscs[]. Because net_tx_action() clears
>   __QDISC_STATE_SCHED before calling qdisc_run(q), qdisc_synchronize()
>   can return while taprio_dequeue_from_txq() is still walking
>   q->qdiscs[], causing a KASAN slab-use-after-free (8-byte read in
>   taprio_dequeue_from_txq+0x7e8/0x920 on kmalloc-2k q->qdiscs[]
>   allocated by taprio_init() and freed by taprio_destroy()) and a
>   subsequent NULL pointer dereference once q->qdiscs is cleared.
> 
> - By code inspection, on the same down or carrier-off paths,
>   net_tx_action() -> taprio_dequeue() can also race with unlocked child
>   replacement in taprio_graft() and unlocked child resets in
>   taprio_reset() called from __qdisc_destroy().
> 
> Set __QDISC_STATE_DEACTIVATED on sch in taprio_init() before
> taprio_change() can arm q->advance_timer, pairing with the
> __QDISC_STATE_DEACTIVATED check in __netif_schedule() added by commit
> d6f81fd6abe2 ("net: sched: prevent scheduling deactivated qdiscs").
> Since taprio can only be attached as a root qdisc:
> 
> - In software and txtime-assist modes, taprio_attach() installs sch on
>   dev_queue->qdisc_sleeping, so dev_activate() -> transition_one_qdisc()
>   clears __QDISC_STATE_DEACTIVATED when publishing sch on
>   dev_queue->qdisc, and dev_deactivate() sets it again before teardown.
> - In full-offload mode, taprio_attach() bypasses sch and attaches the
>   per-TXQ children directly; sch is never enqueued, dequeued, or
>   scheduled by advance_timer, so leaving the bit set on the root is
>   harmless while transition_one_qdisc() activates the children.

Trim down the commit message please.

> Discovery, validation, and testing:
> This bug was discovered by an AI-assisted static/dynamic analysis
> workflow (Kestrel) and reproduced on an unmodified Linux v7.4-rc7
> kernel with KASAN enabled (no injected delays, kernel patches, or error
> injection; 5/5 runs hit the slab-use-after-free via an unprivileged
> user/network namespace reproducer on a 256-TXQ down dummy interface).
> This patch was built with W=1 (0 warnings) on v7.4-rc7 with KASAN,
> PROVE_LOCKING, DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled, and
> verified in QEMU/KVM across 30 rounds of the private unprivileged userns
> reproducer with no KASAN or lockdep warnings (tc-testing selftests were
> not run).  The patch and changelog were drafted with AI assistance and
> reviewed by the author.
-- 
pw-bot: cr
