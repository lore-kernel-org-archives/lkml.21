Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=aRjOqLWPTD2KT4ezGMkPmtU4zpyxuqQb5YSW9FxhVlNxm5LkyKHGeoTq+jZrVUYM6a5i
	 tkRK8OrIaxikjsiKmzuxp054BtS5oALjQFfIcaTbTgsQlwiah/m97bJ4ftauhvHoX9rrG
	 xIVkm/wj9G3bt+tRawc7jQeJ58Y54Sp/B/nm6aFibzMk+hSYSJx3kSMAxmk2OLM9XYKnv
	 mnvVMKa20kMFrC4An6tRNc1z6n6nvaAcUiHp/Nw6POpxPd/bCe1Q+hFQyzP4C3jXdNb3U
	 HogsxGndXHUky1TPO6hNHhpRef92LkWkjfGYfg1iTTkX48CVotRk9q01s2+W5Q7cXMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FFv8dJR3y6LvqGQDbzYDxbQaj4CLuTr61xyvYnP74mU=;
	b=uf4OwIjsJtbxmrqe/Tx1PBiIdZ1CFe4AzpkRCLyuFfQ883Cdz3qE12BiJqv+qnFKvlen
	 /vr1KtsXZm0LYVGkxHBwgM36MmePK/ymUZMSk34m7o4H1F/tmVJYsuAkc2IUmyXq2f8Qf
	 udVWNtUz/gM210RyTf+e1FJoP17Ib7hYx7pde6aepNRq1kbZJAJJHBnoVzEqWPyS7ZmNZ
	 yXKoy66IMYGzLJ54NNDZn8k66/4wEsddV1xM+RH138/oi+vtWCHDhlyqnUDigdWPkQHdY
	 jMr15xDe0YaavOQcgVB5Uc/NoiPi1ehgudzUQcWZC/CfwcFa6I4+xnAFv5thgcjYGYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPcu6oc1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EC96070DAD;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPcu6oc1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 083CA1F01823;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=FFv8dJR3y6LvqGQDbzYDxbQaj4CLuTr61xyvYnP74mU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KPcu6oc1SaySzk17+Y63WGPlnyKUXZtwLfS+DP0aQ1xchNUp3bd3pg322U8vzUtzq
	 gWdPcs7iO1M+gNjl8ZKNmsgjfGYE4lm13vCvxcjgmkkHZY2N045PZnBDQDo/O4PxTu
	 CvdB7dC9iI8JC5M7d9lVxIpWKOVe70IqdQ3I5UoCeL/vQC5dIMfZZworugDoAdQJcs
	 XNro8gjAh2gf4CiKC0bK5YdP5rhQC10pSqr22NmW9Km0bqMl/YJ5nhsoMOy5ddCJKv
	 tp/r2x3gK4JAz9SN69OIeQSom1ZlrQFD1oPET7ulfl2NL79d5dtf19FhtCiS1T3i2P
	 vIzzmeSoki8xQ==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Paolo Abeni <pabeni@redhat.com>, 
	Jakub Kicinski <kuba@kernel.org>, Jian Shen <shenjian15@huawei.com>, 
	"David S. Miller" <davem@davemloft.net>, linux-kernel@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jijie Shao <shaojijie@huawei.com>
Subject: Re: [PATCH net] net: hip04: unregister the netdev before freeing the
 rings
Message-ID: <20261214-courageous-axiomatic-toucanet-66091f@quoll>
References: <20261212092817.2752866-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092817.2752866-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:28:17 +0800, Hao Jiang wrote:
> hip04_remove() frees the transmit ring before it unregisters the net device.
> It calls hip04_free_ring() first (hip04_eth.c:1039), which releases the
> pending transmit skbs and dma_free_coherent()s priv->tx_desc, and only then
> calls unregister_netdev() (:1040).  The close path that unregister_netdev()
> runs reaches hip04_tx_reclaim() through ndo_stop() and through pending NAPI,
> and hip04_tx_reclaim() reads desc->send_addr out of priv->tx_desc (:461-462),
> so a transmit that is still pending at unbind time gets reclaimed from a ring
> that has already been freed.
> 
> Found by a static analysis of device removal ordering in network drivers, and
> validated by reproducing it in QEMU on 7.4.0-rc6.  Reproducing it does not
> require changing the kernel: the unmodified driver is bound to a fake
> platform device created by a loadable module, which then unbinds the device
> while a transmit is pending.  The KASAN report is included below.
> 
> Fix this by unregistering the net device before freeing the rings.
> unregister_netdev() closes the device first, so ndo_stop() reclaims the
> pending transmits and disables NAPI while priv->tx_desc is still valid, and
> dev_deactivate_many() drains any NAPI instance the transmit timer has already
> scheduled.  hip04_free_ring() is then called with no path left that can touch
> the ring.  The change is a single moved statement, adds no locking, and
> matches the order used by other network drivers.
> 
> Fixes: a41ea46a9a12 ("net: hisilicon: new hip04 ethernet driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (x86_64, CONFIG_KASAN=y) with a fake platform
> device standing in for the hip04 controller; no real hip04 hardware was
> available and the driver itself was not modified in either case.  Without the
> patch, 5 out of 5 runs report the KASAN report below; with the patch, 2 out
> of 2 runs report no KASAN report and the unbind completes normally.  No
> kernel selftest covers this driver, so the fix was tested against the
> reproducer only.  A reproducer is available privately on request.
> 
> [    8.532205] ==================================================================
> [    8.532209] BUG: KASAN: use-after-free in hip04_tx_reclaim+0x112/0x320 [hip04_eth]
> [    8.532223] Read of size 4 at addr ffff88800c1ec000 by task insmod/79
> [    8.532258]  <IRQ>
> [    8.532332]  hip04_tx_reclaim+0x112/0x320 [hip04_eth]
> [    8.532342]  hip04_rx_poll+0x44/0x580 [hip04_eth]
> [    8.532352]  __napi_poll.constprop.0+0x53/0x240
> [    8.532363]  net_rx_action+0x5a9/0x730
> [    8.532414]  handle_softirqs+0x12e/0x5f0
> [    8.532455]  dev_deactivate_many+0x232/0x890
> [    8.532486]  __dev_close_many+0xfe/0x3a0
> [    8.532506]  netif_close_many+0x17f/0x3d0
> [    8.532533]  unregister_netdevice_many_notify+0x32e/0xe90
> [    8.532600]  unregister_netdev+0x18/0x40
> [    8.532605]  hip04_remove+0x51/0x70 [hip04_eth]
> [    8.532963] The buggy address belongs to the physical page:
> [    8.532966] page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0xc1ec
> 
>  drivers/net/ethernet/hisilicon/hip04_eth.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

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




