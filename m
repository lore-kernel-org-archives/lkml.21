Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239287;
	b=KydXifCHubPmQLdD2pTs+EDwMUE5rkgQQfAiQEBlCkICWkTCnZG/o81+Q6iheT29O9JF
	 N/9pOFjyQwMKPb0QuPOd0BLJkDwZryBZ89Km1ftiUzvVfcoCwpMvA/gSylTlmRavyS3BF
	 nFLZPw7O8+1vcua2lh7nzceoZTHm34KitVQXIU9FmZSfazIURs+Dt/l8f2D4vLAM34u5J
	 KWepVxkR7VpECO+3MczuFAlkZj+m9qk/BB0nva2jg3m7RAl0xksfTYWOGhPtmnxnhcN/h
	 rjH2lu8piRyoQaVwdc5Dgvm9bXAKH/DhcnYhkuQ+DpnIQ7+RK/wZSbcMsMBPRysPcsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TG2XM2VQA69MNm047Ml05AQ9G4yuFd3C3nQZ02hAnvQ=;
	b=sTPdLbwjwge2zqItH22qAkD+Bk09xMFr3nuxcOL82kB3yvUqiMDxuVPPcCkYOagON/R4
	 w8RMNBX1ck6pq8x1yj1dEu6fcez6MC4eyyuWB64xR5MICR9VrECjDcNPRuPWo3weIWHvj
	 0cOcN6Ux6PsDfHipvZO7EoHd9pDIBM3LrjhM5teNiD18FfiRaaoVYXr/SOszHJAxeI6gL
	 r/8LqxpFcuY0zH4/Rg9gd53c9M9pSkwMQd4ZkQu3d6H5TpRDbFbwjW7ld8II/ByQ/cph7
	 cDLAwhuUN3OnDgFVZqhPBa30zw/ekhLEUocnmpoQbe+XKCxVIyG9ogbQQAopl1dRvBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMxc1Jac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C81860753D3;
	Mon, 14 Dec 2026 09:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMxc1Jac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A20A1F02810;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=TG2XM2VQA69MNm047Ml05AQ9G4yuFd3C3nQZ02hAnvQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JMxc1JacxDmFyqNSXqfNIcOHkgsvyZW3y2XDGfMLQmmzPiVZ6prcsOKEHyVehAuFw
	 H6Sl3Ik81hC09U/4bH6JBeeiEPU+SjtOND7ffqgZ0KQ+YBmxAA83lhOx65S6kohSVG
	 B5e7sgOLKXm1Fvu87/Kywr/im8MUhQNTLq5kQcriR4GdHPrEgbpl+rT9k/pnMejM8S
	 pLbdn0X2XU0tgFU0PlFZHuQxE2Zvx75WbBS8HHfIE9Qo7b+556cIQY/iSBOzPmAvSb
	 4wL0x4aWGUHE8GXaoMsmduewHjHP2ze7aIoXhnaUCY3sHWjEFUVlpwOKQno1d9XyTi
	 t0Dav47T3P86g==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
	Scott Bardone <sbardone@chelsio.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Andrew Morton <akpm@osdl.org>, netdev@vger.kernel.org, Christoph Lameter <christoph@graphe.net>, 
	Eric Dumazet <edumazet@kernel.org>, Tina Yang <tinay@chelsio.com>
Subject: Re: [PATCH net] cxgb: cancel MAC statistics delayed work
 synchronously
Message-ID: <20261214-stalwart-nice-kingfisher-23deab@quoll>
References: <20261210080415.5032-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261210080415.5032-1-yuanfuxie@stu.pku.edu.cn>


On Thu, 10 Dec 2026 16:04:14 +0800, Yuanfu Xie wrote:
> mac_stats_task() calls p->mac->ops->statistics_update() and reads
> adapter->regs while running outside adapter->work_lock; it only takes
> work_lock afterwards to decide whether to reschedule itself.
> cxgb_close() clears open_device_map, locks and immediately unlocks
> work_lock "to sync with update task", and then calls
> cancel_mac_stats_update(), which uses the non-synchronous
> cancel_delayed_work(). Neither the brief lock nor the non-synchronous
> cancel waits for a mac_stats_task() that is already running.
> 
> Removing the device reaches this path through remove_one(), which
> calls unregister_netdev() on each registered port and thereby
> cxgb_close(), and then goes on to free the software state with
> t1_free_sw_modules(), unmap adapter->regs with iounmap(), and release
> the net devices with free_netdev(). A statistics task that was already
> running when the last open port closed keeps dereferencing the freed
> objects: KASAN reports a slab-use-after-free in the work, followed by
> an oops from a page fault on the already unmapped adapter->regs in
> __t1_tpi_read().
> 
> Found by a static analysis of remove() ordering in network drivers.
> 
> Confirmed in QEMU on a KASAN kernel with the unmodified driver bound
> to an emulated PCI device. Reproducing it required a kprobe stalling
> the statistics work in t1_tpi_read() for 10 seconds to widen the
> window; the kernel and the driver sources were not modified.
> 
>   BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x31/0x40
>   Read of size 1 at addr ffff888008a812d8 by task kworker/0:0/10
>   Workqueue: events mac_stats_task [cxgb]
>   Call Trace:
>    t1_tpi_read+0x28/0x50 [cxgb]
>    pm3393_update_statistics+0x12ec/0x13e0 [cxgb]
>    mac_stats_task+0xd6/0x170 [cxgb]
>    process_one_work+0x5a7/0xcf0
> 	...
>   Freed by task 114:
>    kfree+0x324/0x510
>    device_release+0x75/0x100
>    kobject_put+0xad/0x120
>    remove_one+0x111/0x180 [cxgb]
>    unbind_store+0xb1/0xc0
> 
> Use cancel_delayed_work_sync() in cancel_mac_stats_update() so that
> close waits for an in-flight statistics task before remove_one() frees
> what the task touches. The only caller runs in process context in
> cxgb_close(), so sleeping there is fine. No other behavior changes.
> 
> Fixes: 8199d3a79c22 ("[PATCH] A new 10GB Ethernet Driver by Chelsio Communications")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU with a KASAN and
> lockdep enabled kernel. The cxgb driver was built unmodified
> out-of-tree from the in-tree sources. A usb-ehci PCI device serves as
> the stand-in device and is bound to cxgb via driver_override. A stub
> module supplies the probe-time environment the stand-in lacks (board
> revision and VPD EEPROM reads) and installs kprobes: one clears the
> 900-second statistics reschedule delay so the work actually runs
> during the test, and one on t1_tpi_read() stalls each statistics
> iteration mid-flight for 10 seconds to widen the removal window.
> 
> With the unpatched module, unbinding the device during an in-flight
> statistics iteration reproduced the bug in 3 of 5 runs with the same
> script and module; in the other 2 runs no crash signature appeared.
> In the hits, KASAN reports a slab-use-after-free in mac_stats_task,
> followed by an oops from a page fault on the unmapped adapter->regs
> in __t1_tpi_read; the excerpt below is from one of those runs. In one
> complete run with the patched module and the same test script, the
> run finished with no KASAN, BUG or Oops signature:
> cancel_delayed_work_sync() waits for the in-flight worker inside
> close. Probe, bringing the interface up, statistics iterations and
> unbind all proceed as before. No real Chelsio hardware was involved
> and the kernel selftests were not run. The patch applies cleanly and
> checkpatch.pl --strict reports no errors or warnings.
> 
> A reproducer is available privately on request.
> 
> [   31.760716] BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x31/0x40
> [   31.760726] Read of size 1 at addr ffff888008a812d8 by task kworker/0:0/10
> [   31.760750] Workqueue: events mac_stats_task [cxgb]
> [   31.760772] Call Trace:
> [   31.760868]  t1_tpi_read+0x28/0x50 [cxgb]
> [   31.760889]  pm3393_update_statistics+0x12ec/0x13e0 [cxgb]
> [   31.760945]  mac_stats_task+0xd6/0x170 [cxgb]
> [   31.760964]  process_one_work+0x5a7/0xcf0
> 	...
> [   31.761218] Freed by task 114:
> [   31.761238]  kfree+0x324/0x510
> [   31.761243]  device_release+0x75/0x100
> [   31.761249]  kobject_put+0xad/0x120
> [   31.761254]  remove_one+0x111/0x180 [cxgb]
> [   31.761279]  unbind_store+0xb1/0xc0
> 	...
> [   31.761538] BUG: unable to handle page fault for address: ffffc900000b1280
> [   31.948288] #PF: supervisor write access in kernel mode
> [   31.953015] Oops: Oops: 0002 [#1] SMP KASAN NOPTI
> [   31.963147] RIP: 0010:__t1_tpi_read+0x20/0xd0 [cxgb]
> ---
>  drivers/net/ethernet/chelsio/cxgb/cxgb2.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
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




