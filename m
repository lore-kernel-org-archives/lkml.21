Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=u8JMf9hSGz2rxcKTj4sDsqEnudNkjlYlJ6+2S4K31QvaK7w68kNDILcxaes8Ol6p1FWt
	 kp6+Uy0EPgGXiDEfpE78sm4L0Yw5cIC5ii7szflVj+bd6lB/vTgtLkS6iOr/xp30fq5LB
	 f1+T7e7RgSuwCh6ElDlMEk7fPNg3l4GIGqbcglygrRaCro8277sVu6lctaL2YOVrfBUU4
	 60DRVI6MwKQfR+coFpoA56eY5cs5kzkXlnH9ED9UbiA1HAo/mZ+hVabL2GRybl1dGkayF
	 TNfT0CsKEdlDEYOSjtFzeVMKR9TJUcYv1ezYOUTGKh/oiq22FOkjoiZHJ+qBrQSdPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BrX2A99hW8uUKtRV1Xtm+N4NT7Tx61zY4Jci+QAlB54=;
	b=YhD4IRiZHE4uiEullkvGYFMi12ZuNl1fnkBjgBk7eyG5uvtjuamj9OYHqKJZ/polQ9BV
	 Z4E3pxZlvxJ5IHcKoSKimZRMOeiR8WJe2XTCrmM8gn49AFJJGAOvsbTOhUESHEGwA29Z6
	 jeebvMbqjZhp6Vm4i9OaUhnDzJXGxtoA9wWv/70HJ/vW2OF9SDHoTuKpr0D/6r0CnBLPg
	 Vh8pYLcToqKQI/TgVrTKqunBO2J0G/A4iY0gNck+c/B3IJ+VOP+5Wej4NKrbLCDhz/vSM
	 urRIJfUV2B4F33SumPCDpPwEIWLmZBoFgn0AwS+v3UlnGunDhIef88Q4vWbdJnxY57A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZH/+LEOL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C115E60A6F7F;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZH/+LEOL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E915E1F01809;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=BrX2A99hW8uUKtRV1Xtm+N4NT7Tx61zY4Jci+QAlB54=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZH/+LEOLMksav71IN+NyEjhFbHbmepgHLHnzFBxiovFWC2Huax+TJY92JszHyuJGT
	 a36wDZv6Ocjr7AsN8pTfpDX9eWkAPLypV2VBVh7h/SVdjUyXdgIJvUoeBmhIPwqbgN
	 XmxbWF/1BudCvAw0uN3QCX0MVUNo8dDnXkHs1tTb1wuAbvRiZQujkV/5+kTAKr9DNz
	 2EH8Z3bSmA7I/3bYlDChIDoQKppJCKs9GW7NyFvW2g1fGLuEvbPLsDD9TNydSlPJLx
	 qpge9Rm8n+J2HM4phrQ8scB8wkNTAAOn/nMBB/OvFng3ETEMS7eFz7Qq41O4akg7ZX
	 KEmxVYh5HiB6g==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] xgmac: disable tx timeout work before unregistering
 netdev
Message-ID: <20261214-bettong-of-inescapable-dew-4809da@quoll>
References: <20261212093116.2754438-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212093116.2754438-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:31:16 +0800, Hao Jiang wrote:
> xgmac_remove() frees both IRQs, unregisters the net device and unmaps the
> device registers, but it never cancels priv->tx_timeout_work.  That work item
> is queued from xgmac_tx_timeout() (ndo_tx_timeout) and from xgmac_interrupt(),
> and it starts with napi_disable() followed by
> writel(0, priv->base + XGMAC_DMA_INTR_ENA).  A work item that is still queued
> or running when xgmac_remove() reaches iounmap(priv->base) writes to an
> unmapped address, and the workqueue worker takes a page fault.
> 
> Found by a static analysis of device removal ordering in network drivers and
> validated by reproducing the fault in QEMU on 7.4-rc6 with the unmodified
> driver.  The kernel is not modified: the driver is bound to a fake platform
> device created by a loadable module, and the remove path is held open after
> iounmap() from the test environment so that the driver's own
> ndo_tx_timeout() can queue the work item inside that window.
> 
> Disable the work item before unregistering the net device.
> disable_work_sync() is called after free_irq(), which synchronizes the
> interrupt handler, and before unregister_netdev(): at that point the netdev
> is still up, so it waits for a running work item to finish or drops a queued
> one while the DMA descriptor rings and the register mapping are still valid,
> and it also prevents the work item from being queued again.  The latter
> closes the window: ndo_tx_timeout() can still be called while the netdev
> watchdog is armed, so a schedule_work() that races with a plain
> cancel_work_sync() can put the work item back on the queue after the cancel
> returns.  Once the work item is disabled, such a queue attempt fails and the
> work cannot run after iounmap().
> 
> The disable cannot be placed after unregister_netdev(): unregister_netdev()
> closes the device, and xgmac_stop() frees the descriptor rings and sets
> priv->dma_tx to NULL, so a work item queued before xgmac_remove() would still
> race with that free and dereference NULL in desc_init_tx_desc().  The change
> adds one line and no locking; xgmac_remove() runs in process context.
> 
> Fixes: 85c10f282861 ("net: add calxeda xgmac ethernet driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with a
> fake calxedaxgmac platform device that supplies an MMIO window and two fake
> IRQs; the driver source and the module under test were not changed, only the
> test environment was.  The remove() path was held open after iounmap() by a
> kretprobe in the test environment only, and the work item was queued from
> ndo_tx_timeout() inside that window.  Without this patch the worker faults in
> writel() at xgmac_tx_timeout_work+0x3f in 3 of 3 boots.  With the patch the
> teardown completes without the page fault in 2 of 2 boots; those runs still
> arm the synthetic trigger inside the iounmap() window, and the work item is
> not queued because schedule_work() fails on the disabled work item.  A KASAN
> variant of the same environment, in which the worker is held at napi_disable()
> until after free_netdev(), reports a slab-use-after-free in
> xgmac_tx_timeout_work() with the unpatched driver and no driver use-after-free
> with the patch.  The racing watchdog callback that could try to queue the work
> between the disable and the watchdog deactivation is not sampled dynamically;
> disabling the work is what makes such a queue attempt fail.  The ndo_stop()
> path is unchanged.  The driver has no kernel selftest; a reproducer is
> available privately on request.
> 
> [    8.760094] BUG: unable to handle page fault for address: ffffc90000055f1c
> [    8.770274] #PF: supervisor write access in kernel mode
> [    8.773909] Oops: Oops: 0002 [#1] SMP KASAN NOPTI
> [    8.779413] Workqueue: events xgmac_tx_timeout_work [xgmac]
> [    8.780585] RIP: 0010:xgmac_tx_timeout_work+0x3f/0x200 [xgmac]
> [    8.784898] RAX: ffffc90000055000
> [    8.791479] CR2: ffffc90000055f1c
> [    8.792173] Call Trace:
> [    8.792616]  process_one_work+0x5a2/0xcf0
> [    8.794733]  worker_thread+0x30a/0x5a0
> [    8.796832]  ret_from_fork+0x3c5/0x530
> 
>  drivers/net/ethernet/calxeda/xgmac.c | 1 +
>  1 file changed, 1 insertion(+)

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




