Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239287;
	b=rbC5puGohhhtB3xKrv/3kwgal3meUTsWB+eMEFdG0FjKu80nvzG6bQMAZLHgcAAZ10Dv
	 X6sa2LFlu9cckC/kAhnuONuqDJU91T0JqCywRkGF6Z7DJ1q2tw63FVGBUYGqC3dQjm0KJ
	 1DxDSJwmk2V21j578d9BS3BLud8APQFZ2N5obU/fexw+Ywp5f7h5/3MZ0en0ddVFgSZ3/
	 Q6G29o25nrS7Q4OWO2S8J1/Smot+vY2q+HZw3uLh93pQDFKuoXp69MaY8O43DoX5wS2GJ
	 7UShT+mJSYV7kpME8raVKMqlBd4YmgR8YUoxFAdYGoaW9/PNGXXOVpKga8P6qOL5uHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GpdNIautbIXGcAmxwZ+MKSHHo+AzGKiL1RmMp+djueg=;
	b=BiNUN9cZfpKaiNiX0zvESuJIy1Sg+DR3CKvxtQrmZjKX2aaQws0MTZATfZ2vaPUvO2Nk
	 I4MShZhN8m4aF3UsBeAn5iVOOyLZfwxixSqnh7XA2TU1BGzq68SJ35wnwOGGrCOwNk+BK
	 AaW7SrWoL4Lv1bAHB6bCEqgfaUcGWU0Hu5/I+dvaUE3XfTBQfKUiyO4VS1KQjkqfbNoum
	 EuJUBRGplt9me6e3NOFuFilY1+UMDFT9G2whbb7xlaPNCYVgJ51JhPENTLZBBQEPKOoCv
	 LW0q9SCMbsT3H8ib2x66B+/955r/kfmdU8/JO9BbjuxiY5chqPJS54+q0X1HE23qwIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vif2xabR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059D860753D2;
	Mon, 14 Dec 2026 09:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vif2xabR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 472FF1F01D69;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=GpdNIautbIXGcAmxwZ+MKSHHo+AzGKiL1RmMp+djueg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vif2xabRRVDFlzgeg/vfjtxOhRcULp0rbdvQvXLjccgJOJ2sXB4EfCC4Bft4oLonm
	 IA8x9ox35ZRe/6dWIIfo6pFh0MhHgHjlurJf8lFW2yRQhuUWBDt4xE5nu92ezv92mP
	 mMLsVXmSLMotQCSP7z+SGvFIzJuqbKAp4AwOEZJ1yIqtqfuueFXYVpa8XzswIrveA4
	 Nx1fQAxuxB4qRGvy+Sc/qXRdlaDYQvWqIKCkfyDqqMOUmbqMeQa6zCsZ45w51iFPTu
	 OiCMxIa2IPPjCM/YXAcZN1YVkgZsjpq9kjMqWdOfYzrw0fsEtzaWe6uMf/5lEWmFnM
	 0Aua475OUY8JA==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vladimir Oltean <olteanv@gmail.com>, linux-kernel@vger.kernel.org, 
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, "David S. Miller" <davem@davemloft.net>, 
	Kees Cook <kees+treewide@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vivien Didelot <vivien.didelot@gmail.com>
Subject: Re: [PATCH net] net: dsa: ar9331: free parent IRQ before removing
 IRQ domain
Message-ID: <20261214-shiny-fascinating-goat-b7741e@quoll>
References: <20261210080153.4191709-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261210080153.4191709-1-yuanfuxie@stu.pku.edu.cn>


On Thu, 10 Dec 2026 16:01:51 +0800, Yuanfu Xie wrote:
> ar9331_sw_irq_init() requests the threaded interrupt ar9331_sw_irq with
> devm_request_threaded_irq() and only afterwards creates priv->irqdomain.
> Both teardown paths, ar9331_sw_remove() and the err_remove_irq rollback
> of ar9331_sw_probe(), call irq_domain_remove(priv->irqdomain) while the
> parent interrupt is still armed: the devm action that frees it runs only
> after probe/remove returns, in devres_release_all(). irq_domain_remove()
> frees the irq_domain object, so from that call until the driver is fully
> torn down the handler can run against freed memory.
> 
> When the parent interrupt fires in that window, ar9331_sw_irq() reads
> the switch interrupt status and then calls
> irq_find_mapping(priv->irqdomain, 0), which reads the revmap_size field
> of the already freed domain. With a KASAN kernel this reports a
> slab-use-after-free: a 4-byte read of the kmalloc-512 irq_domain object
> freed through irq_domain_remove().
> 
> Found by a static analysis of remove() ordering in network drivers.
> 
> Reproducing this needed error injection and a widened window: with an
> out-of-tree stub MDIO bus, dsa_register_switch() made to fail, and a
> 3 s delay after the return from irq_domain_remove(), a KASAN kernel
> under QEMU reports the use-after-free in 3 of 3 runs. With this patch
> the same run no longer does. Not exercised on hardware with DSA
> registered.
> 
>   BUG: KASAN: slab-use-after-free in __irq_resolve_mapping+0x64/0x210
>   Read of size 4 at addr ffff888007e90108 by task irq/26-ar9331_s/83
>   Call Trace:
>    __irq_resolve_mapping+0x64/0x210
>    ar9331_sw_irq+0x137/0x180 [ar9331]
>    irq_thread_fn+0x45/0xb0
>    irq_thread+0x28f/0x4b0
>   ...
>   Allocated by task 82:
>    irq_domain_create_linear.constprop.0+0x9f/0xe0 [ar9331]
>    ar9331_sw_probe+0x16d/0x450 [ar9331]
>   Freed by task 82:
>    kfree+0x324/0x510
>    ar9331_sw_probe+0x3ec/0x450 [ar9331]
>   The buggy address belongs to the object at ffff888007e90000
> 
> Create the IRQ domain before requesting the interrupt and store the
> parent IRQ number in priv->irq. In ar9331_sw_remove(), unregister the
> switch first, quiesce the MIB delayed work with
> disable_delayed_work_sync() instead of cancel_delayed_work_sync() so
> the work can no longer be re-armed, then devm_free_irq() the parent
> interrupt, and remove the IRQ domain last. The err_remove_irq rollback
> path frees the IRQ the same way before removing the domain. Apart from
> that, only the teardown order changes.
> 
> Fixes: ec6698c272de ("net: dsa: add support for Atheros AR9331 built-in switch")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU on x86_64 with a
> KASAN-enabled debug kernel that does not build CONFIG_NET_DSA. The
> ar9331 driver was compiled unchanged from the tree; an out-of-tree
> stub MDIO bus driver registered an mdio_device so that
> ar9331_sw_probe() ran, and dsa_register_switch() was made to return an
> error there so the probe took the err_remove_irq rollback path. An
> out-of-tree device-tree stub fired the parent interrupt line every
> 5 ms, the MDIO stub reported a pending PHY interrupt on every status
> read, and a debug module delayed the return from irq_domain_remove()
> by 3 s to widen the window. Before the patch, this run hit the KASAN
> slab-use-after-free below in 3 of 3 runs. After the patch, with the
> ar9331 module as the only change, the same run showed no KASAN or
> warning output; probe still failed at dsa_register_switch() as before
> and teardown completed. Normal operation of the driver with a working
> DSA registration was not exercised, because the test kernel does not
> build CONFIG_NET_DSA. The patched driver builds, and checkpatch
> --strict reports no issues on the patch. The kernel selftests were not
> run.
> 
> A reproducer is available privately on request.
> 
> [   17.149443] BUG: KASAN: slab-use-after-free in __irq_resolve_mapping+0x64/0x210
> [   17.149454] Read of size 4 at addr ffff888007e90108 by task irq/26-ar9331_s/83
> 	...
> [   17.149483] Call Trace:
> [   17.149550]  __irq_resolve_mapping+0x64/0x210
> [   17.149560]  ar9331_sw_irq+0x137/0x180 [ar9331]
> [   17.149613]  irq_thread_fn+0x45/0xb0
> [   17.149631]  irq_thread+0x28f/0x4b0
> 	...
> [   17.149768] Allocated by task 82:
> [   17.149809]  irq_domain_create_linear.constprop.0+0x9f/0xe0 [ar9331]
> [   17.149820]  ar9331_sw_probe+0x16d/0x450 [ar9331]
> 	...
> [   17.150058] Freed by task 82:
> [   17.150087]  kfree+0x324/0x510
> [   17.150093]  ar9331_sw_probe+0x3ec/0x450 [ar9331]
> 	...
> [   17.150317] The buggy address belongs to the object at ffff888007e90000
> [   17.150317]  which belongs to the cache kmalloc-512 of size 512
> [   17.150322] The buggy address is located 264 bytes inside of
> [   17.150322]  freed 512-byte region [ffff888007e90000, ffff888007e90200)
> ---
>  drivers/net/dsa/qca/ar9331.c | 28 ++++++++++++++++++----------
>  1 file changed, 18 insertions(+), 10 deletions(-)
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




