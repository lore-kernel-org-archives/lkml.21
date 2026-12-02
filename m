Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223604;
	b=X6Zsu/THqHXnJxl+0+Nacjs0dkk9G2NsxovLj/+QU69xF42pJravwDxaHn33JP3xawnZ
	 DLQYxyqBNxny45Px/fzEagGJKTzaDGVfS1NK2r6Lv4YWL2Al6GpVLUk53ZQD4pJaPX+73
	 4WUgSmDASIHnalgkgSYIcPLjnXdN8YRRUBf2Gej0wv30M/cUPjLNXSAKOcPDQUXDqFZFT
	 fM6ASbYnX1aO+Lo0RDOS3jCmFaG2efrNSo2xlmncf680U/CIDSfXr2pNn2J5AIy+Koqte
	 9nAdK23d87WOzCxFcqSiP140/ipgxw6dbFE7qcGy1tPbfsuNPXfR14kR0eI60VQxnrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=kE8FRAnVOaPbFmRy+R82jihLEaYrgEhmaVnVjhnFMeI=;
	b=eDPJijgi49R0yxHFpk8c3UTRXSd2zcq0PHvbO7NKMV/jqr1s88HrKw58Q8VV5PXE9hNh
	 N489dJG8BfCr9wn30WQubHGDcFGc5EdWkLZbteRvr5MQGlL/UyRfzZx91zGRkjznrrZYf
	 mFHkdsBChHp4iOK/zKaAJkwczocnou7bevXt1oN9KErjDguBzNJHIdxjzEqk5TgoC6QCo
	 QlCG4IeJt1MfQZ3EHhrhBeKZknL8Y1paa+7jc4OdxJ0oLzGyr+W4WIvLjE8h/mmRVHrlS
	 f/kWfYgcDA0a1Ol8un2fOcL6fUY6mC6X9N1oJ0xUUGjrCBlmAOrvLl4FsFwXMvKkZVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=sSShHaqc;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA90F606A323;
	Wed,  2 Dec 2026 15:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA90F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=sSShHaqc
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jfgsS23Vcz8Xrrf;
	Wed, 02 Dec 2026 22:59:56 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796223596;
	bh=vshDq+Mb97l5CoIW2ZEMqGOuGUvROPdTWOU+FlNSA8g=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=sSShHaqcNuR5s/ghMQ3Ew4RI3smVsealznfdXuM0B2L7BtWei1fXqR+3RfcsHd8pw
	 sXvGZqvZNOABmc2hZZrg+iSdNno46ua8uOMR7zNnCNM/rHLc5hi1AQV4LUey1gV9hj
	 tcE32fI5uVpgYQ3zc/NEj0V4hTbaqa8WrmYhy8Aynutzl7NKdDU3WY8Ie6pyZS2qco
	 7w6DryEZGMfBy3gVCHFHJxKJz6b1YOg/Kso2EO5p42vPVlHCdAVujHUne6ngL+UwG0
	 10zdg18YoUjPXvOvYxBfFyAX0xC9JhYDq/el3yPfK+J1MntNIQyxnVcaXr++yuiono
	 Rg8vyPsMLXoKA==
Received: from njy2app08.zte.com.cn ([10.40.13.206])
	by mse-fl2.zte.com.cn with SMTP id 6B2Exkxc088981;
	Wed, 2 Dec 2026 22:59:46 +0800 (+08)
	(envelope-from han.junyang@zte.com.cn)
Received: from mapi (njy2app01[null])
	by mapi (Zmail) with MAPI id mid204;
	Wed, 2 Dec 2026 22:59:49 +0800 (CST)
X-Zmail-TransId: 2af96b103265688-7665d
X-Mailer: Zmail v1.0
Message-ID: <20261202225949529S8Fxt8jPRbfxF1-HWEu5v@zte.com.cn>
In-Reply-To: <20261121233137.1369263-1-kuba@kernel.org>
References: 20261113135220713uvE1CCvGgC9U59hVZGJsZ@zte.com.cn,20261121233137.1369263-1-kuba@kernel.org
Date: Wed, 2 Dec 2026 22:59:49 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <han.junyang@zte.com.cn>
To: <kuba@kernel.org>
Cc: <kuba@kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
        <edumazet@google.com>, <pabeni@redhat.com>, <horms@kernel.org>,
        <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
        <ran.ming@zte.com.cn>, <han.chengfei@zte.com.cn>,
        <zhang.yanze@zte.com.cn>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCBuZXQtbmV4dCB2NiAyLzNdIGRpbmdoYWk6IGFkZCBNU0ktWCBpbnRlcnJ1cHQgcG9vbHM=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B2Exkxc088981
X-TLS: YES
X-ENVELOPE-SENDER: han.junyang@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 02 Dec 2026 22:59:56 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B10326C.000/4jfgsS23Vcz8Xrrf

Thanks for the review. Most of this is addressed in v7, where this patch
is 1/2 (patch 1 of v6 has been applied upstream); one item is not taken
and explained below.

> [Severity: Medium]
> This asks for exactly 78 MSI-X vectors (min_vecs == max_vecs). It doesn't
> check the function's MSI-X table size with pci_msix_vec_count(), and there
> is no smaller fallback layout. If the call fails, zxdh_pf_probe() aborts.
>
> The same probe path is also bound to the VF device ID:
>
>     { PCI_DEVICE(ZXDH_PF_VENDOR_ID, ZXDH_VF_DEVICE_ID) },
>
> Will a VF, or any function with fewer than 78 MSI-X table entries, now fail
> to probe? This commit only uses the 8 async vectors, but it requires all 78.
>
> The commit message calls this "the fixed MSI-X vector layout of the
> device". Could it also say whether VFs expose the same table size, and that
> probe now fails without the full set?

A VF will not fail: the layout is 78 vectors for a PF and 20 for a VF, and
the driver now selects it from the device ID. The VF device ID is matched
explicitly because pci_dev::is_virtfn is only set when the PF created the
VFs in the same kernel, so it is not set in a guest that received the VF
through passthrough.

There is no smaller fallback layout. The vector layout is part of the device
interface: a function that cannot provide the vectors the layout requires is
not one this driver supports. The driver now reads the table size with
pci_msix_vec_count() before requesting the vectors, and fails probe with
"device provides N MSI-X vectors, M required" instead of the generic
allocation error.

The whole layout is requested at probe because it is partitioned into pools;
only the async pool is populated in this series, the vq pool comes with the
netdev series.

The commit message now states the layout for both function types.

> [Severity: Low]
> Probe now requires MSI-X. But DINGHAI_PF in
> drivers/net/ethernet/zte/dinghai/Kconfig only gets depends on PCI from its
> parent DINGHAI:
>
>     config DINGHAI_PF
>         tristate "ZTE DingHai PF (Physical Function) driver"
>
> With CONFIG_PCI=y and CONFIG_PCI_MSI=n, the pci_alloc_irq_vectors_affinity()
> stub returns -ENOSPC unless PCI_IRQ_INTX is set and min_vecs is 1. Neither
> holds here, so the driver builds but can never bind.
>
> Should DINGHAI_PF depend on PCI_MSI, as other MSI-X only ethernet drivers
> do (amazon, google, huawei/hinic3, intel/idpf and others)?

Yes. The driver is MSI-X only, and DINGHAI_PF now depends on PCI_MSI.

> [Severity: Medium]
> The pool code in this file looks closely derived from mlx5's
> drivers/net/ethernet/mellanox/mlx5/core/irq_affinity.c. That file carries:
>
>     // SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
>     /* Copyright (c) 2021, NVIDIA CORPORATION & AFFILIATES. All rights reserved. */
>
> The functions match up as follows:
>
>     zxdh_cpu_get()/zxdh_cpu_put()      -> cpu_get()/cpu_put()
>     zxdh_cpu_get_least_loaded()        -> cpu_get_least_loaded()
>     zxdh_irq_pool_request_irq()        -> irq_pool_request_irq()
>     zxdh_irq_pool_find_least_loaded()  -> irq_pool_find_least_loaded()
>     zxdh_irq_affinity_request()        -> mlx5_irq_affinity_request()
>
> The control flow is the same, apart from the renames:
>
>   - the early break on a CPU with no IRQs
>   - the cpumask_first(cpu_online_mask) fallback
>   - the cpumask_weight() > 1 split
>   - the goto out/unlock structure and the "sharing" fallback
>   - the overload message that divides by the refs per IRQ constant
>
> The comment in zxdh_irq_release() about clearing the affinity hint before
> free_irq() is a rewording of the one in irq_release() in mlx5's pci_irq.c..
>
> Should this file keep the NVIDIA copyright notice, and should the commit
> message mention where the code comes from? Picking the GPL-2.0 side of the
> dual license is fine, but the original copyright line is dropped here.

Both are addressed: the NVIDIA copyright notice is kept, and the file and
the commit message state that the code is derived from mlx5's
irq_affinity.c. The license stays GPL-2.0-only; only the notice and the
attribution were missing.

> [Severity: Medium]
> Can a firmware event get lost here? request_irq() unmasks the MSI-X entry
> while irq->nh is still empty, and the only consumer is attached later.
>
> At the end of the series (after "dinghai: add async event queue for
> firmware notifications"), the order is:
>
> zxdh_pf_probe()
>   zxdh_pf_wait_riscv_ready()        /* firmware already up */
>   zxdh_pf_irq_table_init()          /* MSI-X enabled, entries masked */
>   zxdh_pf_eq_table_init()
>     zxdh_pf_async_irq_request()
>       zxdh_get_irq_of_pool()
>         zxdh_irq_affinity_request()
>           zxdh_irq_pool_request_irq()
>             zxdh_irq_alloc()
>               request_irq()         /* unmasked, chain empty */
>     zxdh_irq_attach_nb()            /* notifier registered here */
>
> A message raised while the entry was masked is latched in the PBA and sent
> when the entry is unmasked. If that happens before zxdh_irq_attach_nb(),
> zxdh_irq_int_handler() walks an empty chain and returns IRQ_HANDLED.
> Nothing re-reads the BAR message channel after the notifier is attached.
>
> Would using IRQF_NO_AUTOEN and calling enable_irq() after the notifier is
> attached avoid this? Re-checking the event source after registration would
> also work.
>
> Whether this happens depends on firmware signalling async vector 0 before
> the driver's vector handshake, which a later series is said to add. No
> subscriber registers on eq_table.nh within this series yet.

This is the one item not taken in this version, and the reasoning at the end
of your comment is also where we ended up: the firmware is not told which
vector to signal until the BAR message channel handshake arrives in a later
series, so no notification is expected on this vector before then, and
enabling the vector late would not change any behavior today.

When that series adds the first consumer we will request the vector with
IRQF_NO_AUTOEN and enable it after the notifier is attached, which closes
the window you describe.

> [Severity: Low]
> This isn't a bug, but can the affinity == NULL branch ever run? The only
> caller, zxdh_irq_pool_request_irq(), always passes req_mask or auto_mask.
> Before that, it already dereferences req_mask in cpumask_weight() and
> cpumask_first(). zxdh_get_irq_of_pool() always passes a copy of
> cpu_online_mask.
>
> The comment suggests NULL is a valid input, but a NULL mask would crash
> before reaching this branch. Could the branch be removed?

Removed, together with the comment about the no-preference case. The only
caller always passes a mask.

> [Severity: Low]
> This isn't a bug, but the comment says this only finds the least loaded
> CPU. It also increments irqs_per_cpu[best_cpu].
>
> zxdh_irq_pool_request_irq() depends on that increment. It calls
> zxdh_cpu_get() only in the single CPU branch, and undoes the count with
> zxdh_cpu_put() on error. If someone followed the comment and added a
> zxdh_cpu_get() to the multi CPU branch, the CPU would be counted twice and
> the WARN_ON() in zxdh_irq_pool_free() would fire.
>
> The lock in struct zxdh_irq_pool in zxdh_irq.h has a similar problem. It is
> documented as:
>
>     struct mutex lock;        /* serializes IRQ creation */
>
> The code relies on it for more than creation:
>
>   - zxdh_irq_release() and zxdh_irq_pool_find_least_loaded() both assert it
>   - the "cannot fail" zxdh_irq_get() in zxdh_irq_affinity_request() is only
>     safe because release is serialized by it
>   - it covers all irqs_per_cpu updates
>
> Could both comments describe what the code relies on?

Both comments now describe what the code does. zxdh_cpu_get_least_loaded()
is documented as picking the least loaded online CPU and accounting one more
IRQ on it, and the pool lock is documented as protecting every field of the
pool, which is what the asserts and the "cannot fail" comment rely on.

> [Severity: Medium]
> Does the header comment describe the opposite of what the code does? It
> says an existing IRQ is shared "once it passes the pool minimum threshold".
> The commit message says the same:
>
>     The pool hands out the least loaded matching IRQ once it passes
>     the pool minimum threshold
>
> The code shares an IRQ only while its refcount is below min_threshold. At
> or above the threshold, it creates a new IRQ with
> zxdh_irq_pool_request_irq(). It shares only if that fails because the pool
> is exhausted.
>
> The early return in zxdh_irq_pool_find_least_loaded() and the inner
> comments here match the code, not the header comment or the commit message.
>
> For the async pool, ZXDH_PF_ASYNC_IRQ_MIN_COMP is 0:
>
>     #define ZXDH_PF_ASYNC_IRQ_MIN_COMP    0
>
> So pool->min_threshold is 0, and this unsigned comparison can never be true.
> Every async request creates a new vector until all 8 are used. Only then
> does it share, with the "exhausted" warning.
>
> Is that the intended policy? If so, could the header comment and the commit
> message be updated to match?

It is the intended policy: the async pool has a minimum threshold of zero,
so every event queue gets its own vector until the pool is exhausted, and
only then do the queues share. The header comment and the commit message now
say so.

> [Severity: Low]
> This isn't a bug, but the units look mixed up here. Each event queue takes
> two references: one from zxdh_get_irq_of_pool() and one from
> zxdh_irq_attach_nb(). So refcount / ZXDH_EQ_REFS_PER_IRQ is the number of
> queues, not "refs on this irq". The mlx5 version prints "%u EQs on this
> irq".
>
> The comment in zxdh_irq_pool_alloc() has the same mix-up:
>
>     /* Thresholds are expressed in queue references, two per IRQ. */
>
> The factor is two per queue, not per IRQ, and the ZXDH_EQ_REFS_PER_IRQ
> name has the same problem.
>
> This warning also prints the int returned by pci_irq_vector() with %u.
> Could it use least_loaded_irq->irqn instead?

I went with the mlx5 wording: the message reports event queues, the constant
is now named ZXDH_REFS_PER_EQ, and the comment says the thresholds are
expressed two references per queue. The warning prints irqn.
