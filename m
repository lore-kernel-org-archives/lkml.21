Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=XGk5B/BP+NXWp7bvZxj4OpI5MlQ9ZkQ85zJfqFbpDzkifMwX8hipy6V0HMINKYJJa8Tt
	 Zl3tYRXf5RoiJAM/pScnp9P/BqLr+oFkV0beXGdFjUvBYzpkekHiaDJw6BlxFna/T1dhl
	 ySVvhiSvngW0MOh1BYabNx58NwKykeUTgTwENq+yx6WEmaIvTX37u3k/f4MMQGO5Oq24/
	 LSD8fboscmZn2OqljxaIdSrCKdhG7/aSgVUT1eR+R9wAw76DWhNi2uwins9IPDaCsRJHp
	 4hjSdwfLI83XY7JvBc+nOnzg9lULivtzbwkcRQLrI8EBcMCnujvOJuQC/H9bTWgMcQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y+fVNlz7IN3WkrBjdmw0l/1RPCHZIYHpWbSpTNe2PqE=;
	b=n9KrTHXrhoEwOdLYsjprWdS+p8IhuHxJ3wBS96Ex/6kmhzrVKb3PNFYFeOKhW/pdzO+S
	 A/XXe9wHG+IuxchcyXeXkN6LiyIeppUCXoTkBNQkIUtskTFhTwFW8dZG1oqpkV47skJLX
	 ry1LJWj54sNjkb3yTfYFagbivWoPQZKj3FaS+S4RsI1BNRQfmmBnv5L2sQlo3u3zAmS2T
	 JRFx5jj56qTBhkkvfCrnWUemDkmPbC8+ULkc1nRiyZwuDYmk6exVu57JaeF8myQi50vPa
	 hKt8u00dn6BKomBjgHG7TVbxgaImXaYyg5U3uBW7vU78aXpxQUPTVdaTP6vfVwHBldg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8iKj4H8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B421A60A6F76;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8iKj4H8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC40E1F01565;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=y+fVNlz7IN3WkrBjdmw0l/1RPCHZIYHpWbSpTNe2PqE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V8iKj4H8a5EhkUJ6/cnHyHyvIZxdL+wS2EKB03fefRZvooGoGqITa5NFUo2IakKzv
	 hGOp2eWov5Iadkh66fXEeeN5WSgnU8LFaJI8OGpoAx6VMWmddNP62aFOcdUqntNc4h
	 2AkN6gAbDJaD00l3uKsp5XnN3y0ka2qhtZb3K8X1tInoIoyInhM2YMvNZqLYjQW/Ft
	 8ZcftuxL1qRnnCUKoaRo/gZXpYXSvckMPDEFzldmqFOFxqcG5zPrOe/Y/wTY94+Vf7
	 0xhYUau9ADdq1PSLKyoibbpFZFF12n+/1y+WMEdZsfqP5SskG8Q0cEzHiyUlEfAAzc
	 f1VkytRbxZrJA==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, linux-kernel@vger.kernel.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>
Subject: Re: [PATCH net v2] xgmac: cancel tx timeout work on stop and suspend
Message-ID: <20261214-capable-horse-of-elegance-72d1ef@quoll>
References: <20261213141907.3543705-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213141907.3543705-1-haojiang@stu.pku.edu.cn>


On Sun, 13 Dec 2026 22:19:07 +0800, Hao Jiang wrote:
> xgmac_stop() and xgmac_suspend() stop the queues and disable NAPI without
> cancelling priv->tx_timeout_work, and xgmac_remove() does not cancel it
> either.  That work item is queued from xgmac_tx_timeout() (ndo_tx_timeout)
> and from xgmac_interrupt() when a transmit process stop is reported; it
> frees and resets the TX descriptor rings.  If it is still pending or
> running when xgmac_stop() frees the rings - on "ip link set down" or
> through unregister_netdev() - the two can free the same skbs twice, or the
> worker can run desc_init_tx_desc() with priv->dma_tx already NULL.  If the
> work item starts after xgmac_stop() has disabled NAPI, it spins forever in
> napi_disable(), which also makes a later cancel_work_sync() or
> disable_work_sync() hang; a work item left queued across free_netdev() is
> executed on freed memory.
> 
> Mask XGMAC_DMA_INTR_ENA and synchronize with the interrupt handler before
> cancelling the work item in xgmac_stop() and xgmac_suspend(): once the
> handler has finished, xgmac_interrupt() cannot queue the work item again,
> and cancel_work_sync() waits for a running worker while the descriptor
> rings and NAPI are still valid.  Drop the INTR_ENA based NAPI test in
> xgmac_stop(): it races with the worker clearing that register around its
> own napi_disable(), and cancel_work_sync() leaves NAPI enabled either way
> (a running worker calls napi_enable() after its napi_disable(), and a work
> item cancelled before it starts has not disabled NAPI).  unregister_netdev()
> closes the device, so xgmac_stop() also drains the worker during
> xgmac_remove(); the work item is disabled there for good because the device
> is going away, and the IRQs are freed after unregister_netdev() so that
> xgmac_stop() can synchronize with the handler.
> 
> The worker takes no rtnl_lock: it only calls napi_disable() and
> netif_tx_lock(), and neither xgmac_stop() nor the suspend callback holds
> those while waiting, so cancelling it from ndo_stop() or the suspend
> callback cannot deadlock.  xgmac_interrupt() only reads the DMA status
> registers, schedules NAPI and the worker, so synchronize_irq() is safe
> there as well.
> 
> Found by a static analysis of device removal ordering in network drivers
> and validated by running the teardown paths in QEMU on 7.4-rc6 with the
> unmodified driver bound to a fake platform device.
> 
> Fixes: 8746f671ef04 ("net: calxedaxgmac: fix race between xgmac_tx_complete and xgmac_tx_err")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Changes in v2:
>  - Cancel the timeout worker in xgmac_stop() and xgmac_suspend() as well,
>    with the interrupt masked and synchronized first; unregister_netdev()
>    then covers xgmac_remove().
>  - Drop the INTR_ENA based NAPI test from xgmac_stop(); the cancel above
>    leaves NAPI enabled, and the test races with the worker clearing the
>    register around its own napi_disable().
>  - Free the IRQs after unregister_netdev() so that xgmac_stop() can call
>    synchronize_irq() on a still registered handler.
>  - Keep disable_work_sync() in xgmac_remove(), now after unregister_netdev(),
>    because the device is going away and no new work item may be queued.
>  - Point Fixes: at 8746f671ef04, which introduced tx_timeout_work and
>    INIT_WORK(); 85c10f282861 (the original driver) has no work item.
>  - Describe the real failure modes (double free or NULL dereference of the
>    descriptor rings, napi_disable() hang, use-after-free after free_netdev()).
>    The previous "writel() after iounmap() through ndo_tx_timeout()" is not
>    reachable from the real stack: unregister_netdev() stops the watchdog and
>    the IRQ is freed before iounmap().
> 
> Tested in QEMU on 7.4-rc6 (292ac9b693fa, CONFIG_KASAN=y, CONFIG_LOCKDEP=y,
> CONFIG_PROVE_LOCKING=y) with a fake calxedaxgmac platform device (fake MMIO
> window and two fake IRQs) and the patched module built out of tree.  The
> teardown paths were exercised while the driver's tx timeout worker was
> already running; the test environment holds the worker after its entry so
> that the cancel is reached with a genuinely running work item:
>  - "ip link set dev eth1 down": the worker is already running when
>    xgmac_stop() is entered, xgmac_stop() reaches cancel_work_sync() and waits
>    for it, the interface is brought back up, and no
>    lockdep/WARN/KASAN/hang is reported (2 of 2 runs);
>  - unbind of the platform device: xgmac_remove() -> unregister_netdev() ->
>    xgmac_stop() drains the same running worker, then disable_work_sync(),
>    free_irq() and the rest of the teardown complete without
>    lockdep/WARN/KASAN/hang (2 of 2 runs).
> The unpatched driver with the same harness hangs: xgmac_stop() disables NAPI
> first, the worker then spins in napi_disable() and holds the netdev instance
> lock, and the following "ip link set dev eth1 up" never returns.  A plain
> down/up and unbind lifecycle run with no injected work also completes
> without WARN, KASAN or hang.  A reproducer is available privately on
> request.
> 
> [    8.581067] l375_race: XGMAC_STOP ENTERED (cpu=2 comm=busybox) work_running=0 entries=0 env_INTR_ENA=0001a3ff env_STATUS=00000000
> [    8.586836] l375_race: TX_TIMEOUT_WORK ENTERED hit#1 (cpu=1 comm=kworker/1:0), holding 600 ms
> [    8.587074] l375_race: XGMAC_STOP waited 6 ms, work_running=1; entering cancel_work_sync()
> [    9.187102] l375_race: TX_TIMEOUT_WORK EXIT (done=1)
> 
>  drivers/net/ethernet/calxeda/xgmac.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




