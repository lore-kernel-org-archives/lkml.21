Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077897;
	b=iWbJAH9WiCpM6+pX4AjvwWx9Oa7KDS/c48O/wjcw4/fYia81QXjoppMdveK/74y3E+AM
	 Hns+SZeYKJWic5w+f84nSm0Vh/1eEPmHmyruxzpdYTTVuRyfzlGkth5IBz1YY0wLabf2o
	 h+wAr8eZbVz0T8m09qMZA+pflxL7f8bmYYA3fm653nStip/6Yq/E5BYIxysgTTbDFh4Se
	 pLSOpRrNxhqR0COyV5ND/ZRiZFrbC22/F7YOWwEYExmBOf+rp6xEjWQdjibF90PqviEor
	 6wLhYkch1f7icMSjRJD21fFSXmZGx3N2P0DyfzmdPBu3/b/i6hnP9xEw4Cv7wiyT+zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077897;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=g8C0ULiPJ0w8AJlZpJUh73Nk7WRlJRLevDTUBZBpVFU=;
	b=o0me8p8aj1VeSwVTT97QnztN7GhO8tamHgj2wM3lRo6BydpkKfMccfzdRym9mfgrjBg9
	 WxuffmQy4NFOIqGFHFtDkMIAXIefmJ2faf4pf8Q5PdWoGm355je7RaQddry5JEZ64OgAW
	 pc23AyVJRxArlRv4Fp4u74+gOkkVksCmG66DB/tjeIOMHxF+9+qe9beMt764twsgwqZc1
	 qKjUaB1y2TM2JM9rHCmjWchex6iFtUss34/oh+Cu6AJQ+dPITwR0atKPlH9Gwugq/9wtb
	 drAx0SGc+t9KmT1VRdZKgrJWx1NJF4gZ44NSNc7M9PygiUHnstuXRb1h+O6L5F7qqJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+JL+Jbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742B0606A338;
	Thu, 24 Dec 2026 02:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+JL+Jbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5E671F000D9;
	Thu, 24 Dec 2026 02:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798077897;
	bh=g8C0ULiPJ0w8AJlZpJUh73Nk7WRlJRLevDTUBZBpVFU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f+JL+JbdGrDntnCADjCDo3cz83MwFV571JdxnWs5LXxjV17c1Z1ppYTEJAXHzy+aK
	 yWMKjpinBv3JVMVazkIzgqB80r3sS9SIohdnQJBJ6OJmdRrq0Q2n0wtqorIBnB+P5i
	 y+B8cx2rTARHWIq7NqmgPKHhc2eqUNT3Yv/jjnheBn74T/y7H3bEtU4XcxHm4e2o6a
	 tEflvl9NxetwQpdkeZerQRz8bWI87Qfd4NYtQ16tYkIWjwp0aeI9vTsSI3D0Ee800M
	 UqIlk8oJdsbYqi8xLbkxyv6fCnw7gZ1QhSxAPGymqbVWyqHDGGc9vtYfnIkMB9fWWT
	 6hkv9Fb6F4HaQ==
Subject: Re: [PATCH] net: sis190: replace smp_rmb() with
 smp_mb__after_atomic() in sis190_start_xmit()
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: romieu@fr.zoreil.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 02:04:56 +0000
Message-ID: <179807789651.179043.15353423336512308205@kernel.org>
In-Reply-To: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn>
References: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not close the TX-queue lost-wakeup that the
  commit message says it fixes.
- [Low] The commit message does not describe the race in kernel terms and
  overstates what was verified.
- [Low] The patch is framed as a fix for a TX-queue lost wakeup in
  sis190_start_xmit() (users would see a TX stall until the watchdog…

--

net: sis190: replace smp_rmb() with smp_mb__after_atomic() in sis190_start_xmit()

This commit replaces the smp_rmb() after netif_stop_queue() in
sis190_start_xmit() with smp_mb__after_atomic(). The goal is to close a
store-load (Dekker) reordering window in the TX queue stop/wake
handshake. The commit message cites a herd7 AArch64 litmus run as
verification.

> Affected Location:
> - Repository: https://github.com/torvalds/linux (linux-v7.3-rc7)
> - File: drivers/net/ethernet/sis/sis190.c:1244

[ ... ]

> Verification:
> herd7 7.58 AArch64 litmus verification: both DMB ISHST (smp_wmb) and DMB ISHLD (smp_rmb) allow Dekker store-load reordering (Sometimes 1 3); replacing with DMB ISH (smp_mb__after_atomic) yields Never 0 3.

[Severity: Low]
The litmus test is not included in the commit. The real completion side
in sis190_tx_interrupt() decides whether to wake from a stale
queue_stopped snapshot and never re-checks the stopped state (see the
comment on the diff below).

Can the Never 0 3 result hold for the code as it stands?

The message also leaves out three things:

  - which barrier in sis190_tx_interrupt() the new
    smp_mb__after_atomic() pairs with
  - the user-visible effect, which is a TX stall until the watchdog fires
  - why smp_mb__after_atomic() is valid after netif_stop_queue(), given
    that netif_tx_stop_queue() ends in set_bit() or smp_mb()

A comment next to the new barrier that names its pair would also help.

This isn't a bug, but kernel commit messages don't usually contain the
GitHub URL, the linux-v7.3-rc7 tag (which doesn't appear to exist), the
markdown code fences, the copied code block or the Affected Location
section. Could these be replaced with a plain description of the race in
kernel terms?

> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This is framed as a fix for a TX queue lost wakeup, so should it carry a
Fixes: tag? The stop/re-check block in sis190_start_xmit() and the
matching sis190_tx_interrupt() code both came from the same commit. That
includes the original smp_rmb():

Fixes: 890e8d0a3ded ("[PATCH] sis190: resurrection")

> diff --git a/drivers/net/ethernet/sis/sis190.c b/drivers/net/ethernet/sis/sis190.c
> index ed5276d492b97..2ce7c36ed9dc2 100644
> --- a/drivers/net/ethernet/sis/sis190.c
> +++ b/drivers/net/ethernet/sis/sis190.c
> @@ -1242,7 +1242,7 @@ static netdev_tx_t sis190_start_xmit(struct sk_buff *skb,
>  	dirty_tx = tp->dirty_tx;
>  	if ((tp->cur_tx - NUM_TX_DESC) == dirty_tx) {
>  		netif_stop_queue(dev);
> -		smp_rmb();
> +		smp_mb__after_atomic();
>  		if (dirty_tx != tp->dirty_tx)
>  			netif_wake_queue(dev);
>  	}

[Severity: High]
Does this close the lost wakeup described in the commit message?

Only the xmit half of the stop/wake handshake changes here. The
completion half, sis190_tx_interrupt(), still decides whether to wake
from a cur_tx snapshot taken before the reclaim loop:

drivers/net/ethernet/sis/sis190.c:sis190_tx_interrupt() {
	...
	smp_rmb();
	pending = tp->cur_tx - dirty_tx;
	queue_stopped = (pending == NUM_TX_DESC);

	for (; pending; pending--, dirty_tx++) {
		...
	}

	if (tp->dirty_tx != dirty_tx) {
		tp->dirty_tx = dirty_tx;
		smp_wmb();
		if (queue_stopped)
			netif_wake_queue(dev);
	}
}

Nothing there issues a full barrier after tp->dirty_tx is published, and
nothing re-checks netif_queue_stopped(). Neither
sis190_irq()->sis190_tx_interrupt() nor sis190_start_xmit() takes
tp->lock, so the two can run at the same time.

Couldn't the following interleaving happen even under sequential
consistency? Start with NUM_TX_DESC - 1 entries in the ring:

CPU1 (sis190_tx_interrupt)
  reads dirty_tx == D, cur_tx == D + N - 1
  queue_stopped = false
  runs the reclaim loop (unmap, dev_consume_skb_irq)

CPU2 (sis190_start_xmit)
  tp->cur_tx++                  /* now D + N */
  reads tp->dirty_tx == D
  netif_stop_queue(dev)
  smp_mb__after_atomic()
  reads tp->dirty_tx == D       /* not yet published by CPU1 */
  no wake

CPU1
  tp->dirty_tx = D + k
  queue_stopped is false, so netif_wake_queue() is skipped

After this the queue stays stopped. Every later TX interrupt computes
pending = N - k, and pending can never get back to NUM_TX_DESC because
no new xmits happen.

TX would then stall until dev_watchdog fires after SIS190_TX_TIMEOUT
(6*HZ). sis190_tx_timeout() then runs sis190_tx_clear(), which drops the
in-flight skbs, and sis190_hw_start().

The store-buffering case is already closed when queue_stopped is true.
In that branch netif_tx_wake_queue() starts with test_and_clear_bit(),
which is a fully ordered value-returning atomic. The hole left is the
stale queue_stopped snapshot, where no wake is attempted at all.

Would it make sense to fix this on the completion side? One option is an
smp_mb() after publishing tp->dirty_tx, followed by a
netif_queue_stopped() plus free-space check.

Another option is to convert both sides to netif_txq_maybe_stop() and
netif_txq_completed_wake() from include/net/netdev_queues.h. Those pair
netdev_txq_completed_mb() with a netif_tx_queue_stopped() re-check.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179782946958.3834726.1650924786462437855%40otcaix.iscas.ac.cn
