Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077896;
	b=IcCOCj8v/kxjHRsQw9yxHV3zYGQOGvn4w1SXhAYO8PaZAvl+yi3wkh12qBeHXpa9O5sU
	 kDkla5Eyvoq+n93uPqmFlO3K3ZByd6abOdMx52sOCee6IkxZcNvjWnMg3lvn4alZQ8ARl
	 fhyqi7EJwvYh9df7kgk2PN++K4rEpQjLF6Rji7qSVG7gSzx9puYncxiFp9d2PEQvUckYu
	 ndke4WUmoazhRjNLSOV41zx9bIaXUQlgf7eamcQsCCPA2gNQiaVcAgPtRnhzG9fQb58Td
	 mcQGz4DXLQ1GUR1EVpZAvGcyUaf7O4U7I1gcBBqOUJhdEurMF5tGVxHpGQMstTfwSLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077896;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GTBTJMKZUqXn8+tRm1fUCsKEoegOXzP7YGvMdvUqdHI=;
	b=RK5E6iDEqq2v4XtCyyErtmaucWoIZkT4LPzJXk23FK6VTm97AMAjVPk0XDTDqRKgUbgL
	 uoU5Q4vjpZqEE1ctWUIRvzWD07aQeYDW/+ausdqw+UURhJm4RS+7qF0c5ABIWBbz/nS/a
	 B6M59EbiWW4Elr7ZV2X66MzfoaX+sfE+jIz8NAGOTODNmrxsT13S3GpljIuDpwr+b15gb
	 7bxatMrV0ylnyB0HCH59GjlqqfshhmLMpn9QA2gotUPORbl4R9UKE554sqlTGEwIujOsO
	 1+TbYJzW4XqS2GwKjmqAJK6v86t+o3v+PMEPyrMwJjVZPbqwDjzlmyodnAuayTHHQvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgWFLHZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3AF606A685;
	Thu, 24 Dec 2026 02:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgWFLHZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8E7A1F000D9;
	Thu, 24 Dec 2026 02:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798077896;
	bh=GTBTJMKZUqXn8+tRm1fUCsKEoegOXzP7YGvMdvUqdHI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MgWFLHZIOYUhOvqYjMxBRHE+S4AdpqVXJW90IOc2TMrARUNM0q6GN6pJt1zG5Q4az
	 KNxCBPtm6flvBbZV2FhtKqQS1D2CDvbG58bs3NxyBku7Sal2iLJ1dMOWgrmX4pJCUS
	 dePJHN+dQgl9jeo1ruBqPSvFEojlQqOWTi9ruTDmUNEBWQwvUILGnUmo8bHqRU+XMB
	 URsmQ7vxbBhHQ9lqeG1Eola7yLi4WM22C/FUHrGeYDP19GPXhrYvGCwHqW6DdtFG4o
	 hh2rivOIn7Mn4FH7bJXAsVB85Ynga8mcbHpa6aG1ZPGxTOmJhy7EONRlX8uU9pbseR
	 UK2UxRCEltNfA==
Subject: Re: [PATCH] net: via-rhine: replace smp_rmb() with
 smp_mb__after_atomic() in rhine_start_tx()
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: kevinbrace@bracecomputerlab.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 02:04:55 +0000
Message-ID: <179807789522.179043.5712341170393699984@kernel.org>
In-Reply-To: <179782946958.3834726.11712716810685720988@otcaix.iscas.ac.cn>
References: <179782946958.3834726.11712716810685720988@otcaix.iscas.ac.cn>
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

- [High] The patch fixes only one side of the TX stop/wake race, so it
  does not close the lost-wakeup bug its commit message targets.
- [Low] The patch says it fixes a lost TX-queue wakeup (a 'Dekker TX-
  queue wakeup defect') but has no Fixes: tag and no stable Cc.
- [Low] The commit message does not follow kernel changelog conventions
  and leaves out what a maintainer needs.

--

net: via-rhine: replace smp_rmb() with smp_mb__after_atomic() in rhine_start_tx()

This commit replaces the smp_rmb() that follows netif_stop_queue() in
rhine_start_tx() with smp_mb__after_atomic(). The aim is to close a
store-buffering race between stopping the TX queue and re-reading
rp->dirty_tx. The changelog cites herd7 AArch64 litmus results as
verification.

> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `drivers/net/ethernet/via/via-rhine.c:1870`

[ ... ]

> Verification:
> `herd7 7.58` AArch64 litmus verification: both `DMB ISHST` (`smp_wmb`) and `DMB ISHLD` (`smp_rmb`) allow Dekker store-load reordering (`Sometimes 1 3`); replacing with `DMB ISH` (`smp_mb__after_atomic`) yields `Never 0 3`.

[Severity: Low]
This isn't a bug, but could the changelog follow the usual kernel
conventions? Right now it uses markdown code fences, a GitHub URL, a
"linux-v7.3-rc7" version string and absolute line numbers.

The message also doesn't name the accesses that race:

  the XOFF bit store vs the rp->dirty_tx load in rhine_start_tx()
  the rp->dirty_tx store vs the XOFF load in rhine_tx()

It also doesn't describe what the user sees: the TX queue stays stuck
until the watchdog resets the chip.

The herd7 summary says DMB ISHST (smp_wmb) also allows the reordering,
but this patch doesn't change any smp_wmb(). The only smp_wmb() on this
path is in rhine_tx(), and it is left as it is.

Did the litmus model behind "Never 0 3" include the rhine_tx() side?
Could the litmus test be added so the result can be reproduced?

It may also be worth saying that on x86 set_bit() is already a full
barrier, and smp_rmb() and smp_mb__after_atomic() both compile to
barrier(). The change therefore produces the same code there.

> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This is described as a fix for a lost TX wakeup, so should it have a
Fixes: tag, and possibly a stable Cc? The smp_rmb() being replaced and
the stop/rejuvenate logic around it came from:

Fixes: 3a5a883a8a66 ("via-rhine: close SMP transmit races.")

> diff --git a/drivers/net/ethernet/via/via-rhine.c b/drivers/net/ethernet/via/via-rhine.c
> index dbbbaf7f20ac9..4c3c06ef6414b 100644
> --- a/drivers/net/ethernet/via/via-rhine.c
> +++ b/drivers/net/ethernet/via/via-rhine.c
> @@ -1868,7 +1868,7 @@ static netdev_tx_t rhine_start_tx(struct sk_buff *skb,
>  	/* dirty_tx may be pessimistically out-of-sync. See rhine_tx. */
>  	if (rhine_tx_queue_full(rp)) {
>  		netif_stop_queue(dev);
> -		smp_rmb();
> +		smp_mb__after_atomic();

[Severity: High]
Does this change close the lost wakeup by itself? The completion side
in rhine_tx() is not changed. It still has only smp_wmb() between its
dirty_tx store and the XOFF load:

drivers/net/ethernet/via/via-rhine.c:rhine_tx() {
    ...
	rp->dirty_tx = dirty_tx;
	/* Pity we can't rely on the nearby BQL completion implicit barrier. */
	smp_wmb();

	netdev_completed_queue(dev, pkts_compl, bytes_compl);

	/* cur_tx may be optimistically out-of-sync. See rhine_start_tx. */
	if (!rhine_tx_queue_full(rp) && netif_queue_stopped(dev)) {
    ...
}

smp_wmb() doesn't order an earlier store against a later load. The only
full barrier on this path is the smp_mb() in netdev_tx_completed_queue().
That barrier is only built under CONFIG_BQL, and BQL can be turned off
in net/Kconfig.

With CONFIG_BQL=n this is still a store-buffering pattern with a full
barrier on only one side:

CPU0 rhine_start_tx()
    netif_stop_queue();        /* sets XOFF */
    smp_mb__after_atomic();
    rhine_tx_queue_full();     /* reads old dirty_tx, still full */

CPU1 rhine_tx() (NAPI, no netif_tx_lock)
    rp->dirty_tx = dirty_tx;   /* still in store buffer */
    smp_wmb();
    netif_queue_stopped();     /* reads XOFF == 0, skips the wake */

Suppose that rhine_tx() pass retired every outstanding descriptor. Then
no later completion retries the wake. Would the queue stay stopped
until the watchdog runs rhine_tx_timeout() and resets the chip?

On x86 this change doesn't alter the generated code, and TSO still
allows the store->load reordering in rhine_tx().

Should the smp_wmb() after rp->dirty_tx = dirty_tx in rhine_tx() also
become smp_mb(), so that both sides of the pattern are ordered?

>  		/* Rejuvenate. */
>  		if (!rhine_tx_queue_full(rp))
>  			netif_wake_queue(dev);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179782946958.3834726.11712716810685720988%40otcaix.iscas.ac.cn
