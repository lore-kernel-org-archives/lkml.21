Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239287;
	b=fPEZohg2N6TDnc/6P9MP1cDGit/WKXPt/y41qaEwviTZo8IEeLfkgLNvQW7337FCDbU/
	 TUvuusQDqpTYFJ85rohswQkAZUpz0dexLMraGNwZuQ+XHdjnbXu+l0EQxvHacACewGJKV
	 REe/ZSRTfc8gnweLW78lnLtgHVX9ZmQZRNB8uMQASOiGAtijrn80/ZcxK3+Tkz83+kIoB
	 BjQ1LEC7ps5rDGHr34ORNM+ON5WpIR9LruBcjtafLtaZdXjtSrsnKrfltpevw4PQ2TGbt
	 70d/CWvh1fGLhF3gYBlviU4WtIIAgIB7tV8pwc4yclPF2E1jtpTkQti6wyHLAJAOSlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x6EfZcxK8pXglz50Tmu/xYrA1pL4K6h8mzfCCKzLyNk=;
	b=4PGQsnBwXO+Mq/4f03LnP5DgdxrxthKAdrKjUGgU9Zo1o/8iVrlKVWLABrxFxUaybV89
	 f9Etk48lkZDP+GD08JcbTClbVcm4CTvzf2sBZtaJXjToNz6sXN5mGdmrF4hHBav920tks
	 I8HwJHfOLh9iSqFqtDu+BgKnHZkfYLsxx0tvRqYBsB7CvoLDuKVZaViP5ZgboE683+nPL
	 paxYc9plt7kkHIyNj/kFFV6YXlos48WvKwjJC9IJzI9B3mGVIcXSBolXRhl8wBn+F59io
	 RGvhr1hrCNstWzTPUMWokwTBMBTF/Qn4DxmXhbRIZUblwu2oLpoIvzved+UeZ7baiXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tv/VZZLr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401FA60753ED;
	Mon, 14 Dec 2026 09:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tv/VZZLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3D51F02828;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239287;
	bh=x6EfZcxK8pXglz50Tmu/xYrA1pL4K6h8mzfCCKzLyNk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tv/VZZLrxaAjofdCw6sPjJ0sHdBLI3QXZPIL7/wQFDUmpUYIaMuiEzI2LeBOwbF4M
	 4TcSOup6eVMou+TjOLVO4q+1ebTRbHhuYjcW8yQ9J1HI+EGUdfW186bqoXcafRNA+6
	 o6rkhiDfe35sEf06ubzFux+sYv9TzaFOWqvbjAAIdQM37Ufdd/HUYEp5VZLnU2YxQL
	 CIr3IpobuGC/dVmlCIHmmYyL+OTIUmHPjvE8X1PTRsYoFrLX/YjQI934iWIdWg/6hm
	 UZ43iUmVAUK0SJLl0W0R8VIkBemka5PPxyq9tYGV/NMxaAkwLrFTukMjed9wlTLPJ8
	 U8Z+tS2ZCP90g==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: GR-Linux-NIC-Dev@marvell.com, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, linux-kernel@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] net: qla3xxx: init workqueue and timer before
 register_netdev()
Message-ID: <20261214-uppish-ammonite-from-betelgeuse-f5ccb0@quoll>
References: <CC87EAE3-A7E3-49C7-B04D-0FF426E1C58B@stu.pku.edu.cn>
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
In-Reply-To: <CC87EAE3-A7E3-49C7-B04D-0FF426E1C58B@stu.pku.edu.cn>


On Tue, 08 Dec 2026 03:00:08 +0800, Yuanfu Xie wrote:
> ql3xxx_probe() registers the netdev before it creates qdev->workqueue,
> initialises the three delayed works and sets up qdev->adapter_timer.
> Once register_netdev() has returned the netdev is visible to userspace,
> so ndo_open() can run on another CPU while the rest of probe() is still
> pending.  qdev comes zeroed from alloc_etherdev(), so until then
> qdev->workqueue is NULL and the works and the timer are uninitialised.
> 
> ql_adapter_up() installs the interrupt handler before it initialises
> the adapter.  ql3xxx_isr() queues qdev->reset_work whenever
> ispControlStatus has ISP_CONTROL_FE or ISP_CONTROL_RI set.  If that
> happens before probe() has got past register_netdev(), queue_delayed_work()
> hands the NULL qdev->workqueue to __queue_work(), which dereferences it
> and oopses.  ql3xxx_tx_timeout() and ql3xxx_timer() use qdev->workqueue
> the same way.
> 
> Create the workqueue, initialise the delayed works and set up the timer
> before register_netdev(), and destroy the workqueue if register_netdev()
> fails.  ndev->name is still "eth%d" at that point, so name the workqueue
> after the PCI device.
> 
> Discovered by a static analysis of probe() ordering in network drivers.
> The oops was reproduced on v7.3 in a QEMU guest with
> no QLA3xxx hardware and no modification of kernel or driver code: the
> unmodified driver was bound to a virtio-9p-pci device, out-of-tree
> kprobe modules made probe() pass its NVRAM tests, held it for 20 s
> after register_netdev() and forced the branch the handler takes for
> FE|RI, and the handler was entered through the CONFIG_DEBUG_SHIRQ call
> in free_irq().  The race was not hit without holding probe(), and it
> was not observed on real hardware.  Reproducer available on request.
> 
> BUG: KASAN: null-ptr-deref in __queue_work+0x96/0x970
> Read of size 4 at addr 00000000000001c0 by task ifconfig/2101
> RIP: 0010:__queue_work+0x96/0x970
> Call Trace:
>  <TASK>
>  queue_delayed_work_on+0x80/0x90
>  ql3xxx_isr+0x2ce/0x300 [qla3xxx]
>  free_irq+0x34e/0x4c0
>  ql_adapter_up+0xc88/0x2c70 [qla3xxx]
>  __dev_open+0x231/0x460
>  __dev_change_flags+0x2e9/0x390
>  ...
>  dev_change_flags+0x64/0x110
>  devinet_ioctl+0x959/0xbe0
>  ...
>  __x64_sys_ioctl+0xc6/0x110
>  </TASK>
> BUG: kernel NULL pointer dereference, address: 00000000000001c0
> Oops: 0000 [#1] SMP KASAN NOPTI
> 
> Fixes: 5a4faa873782 ("[PATCH] qla3xxx NIC driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in the same QEMU set-up on v7.3 (KASAN, lockdep, DEBUG_SHIRQ):
> 13/13 runs without the patch oops as shown above, 4/4 runs with it do
> not, and three bind/unbind cycles with no concurrent open behave the
> same with and without it.  Compiled on master (d14d00a5fea1) with W=1,
> no new warnings.  Not tested on real QLA3xxx hardware; the driver has
> no selftests.  The unmodified driver still reproduces on master
> v7.4-rc6 (292ac9b693fa): 3/3 boot runs hit the same signature with
> the master-tree qla3xxx.ko loaded as is.
> ---
>  drivers/net/ethernet/qlogic/qla3xxx.c | 32 ++++++++++++++++-----------
>  1 file changed, 19 insertions(+), 13 deletions(-)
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




