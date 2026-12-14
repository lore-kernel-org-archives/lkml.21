Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239273;
	b=iSS1W5aiYblHuyG7IiTeTioAtIcoFWOl5krEUSHLOAw1o5WRUQqkSqaIFHmKvCrGASXz
	 TofEoR/lYgChjvBiAv4escXELEPTRcz6n/3MK5Z7BVw6S5Xh3qY/dEJ3TWvy/cLVoKrM6
	 DcCTgiBzsBhVU7QwfstkquH6Dz4ZFrubUjwEkfQd1j46XM/DH6hHLaOrgVJnaaaw716lT
	 pby0ou3emWRYyNmbM/blfgN8GizqMJqmswoE+KUguarRej0nB1kFlKaCx0k1Jjj76gy9j
	 1Ix6017HuM9xU66kGqz1ypzQyTZ791ZfI2xsvY2UFKSiY2/F1oyO/soK64J6ATaTHLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xo1mmalmdaDMUWFCDuXpKJuJx+wcffMJq+yypsimS2Q=;
	b=c0Q6dqIeZ0MvruFZ2da2nGzg6u7G62+HkkGX0SG7K7jkzy8GesFkW1ll+Ei0YGdX9f9H
	 W9m31MUdGdO5DCP1tI4O3tqBb1QLKKYwMp0+GibjOlfd4yLyRH3j+F+OZMjW/lAAKqbB3
	 Q+Q8fPGaggDjrwwYEJVINfaVdwivh3UWZQz8MvOHcbg3nm6454VgngeG7YkQyYu3WIkSx
	 f6h9fik0jNBEd/OTC3XTsnex1ceNDe19raKIcs2HBKnsk1apfq/XSvoDm7fOcYm09DLgk
	 IkQmAEVrGJIK07fNT5NO2bGA+rtcG19psMj8Kt8sVzPhGpNv4kBOolvR9usGcG+aw3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HVsm+t9v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19F860A3832;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HVsm+t9v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A7C1F01809;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=Xo1mmalmdaDMUWFCDuXpKJuJx+wcffMJq+yypsimS2Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HVsm+t9vMGW45KeUgzhajXdrOVXQvZpSbqzN47E0V84ujUzb6nDC6cRiyYRsFsPoY
	 ka7Y5JNIOPRXnvYKIyXx0InMFd/i+m0HlrYqqbb41kyOAuzXObaD8vdeT6lyjXezSv
	 Tm+5jqVUtz1aoXjfPk58e49tj9sO0rz5Es2WQ7jNCcZI73ObN5jHZbPX0uVO1RSdXg
	 yPLapxnU1oGBI93nR2C+w5tVblC38ZQneqpy3uP8J+6/pkthLO8+CsqfQVvSZiId1O
	 ua+tKhUf48PkX9eDb809fypdJE/qhzxZGx0HTJa5b0nPANssC+N8A8odI83IhLr96Y
	 s7X8jdXYPSasg==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jacob Keller <jacob.e.keller@intel.com>, 
	"David S. Miller" <davem@davemloft.net>, Kory Maincent <kory.maincent@bootlin.com>, 
	Raghu Vatsavayi <rvatsavayi@caviumnetworks.com>, Yuho Choi <dbgh9129@gmail.com>, 
	Satanand Burla <satananda.burla@caviumnetworks.com>, Eric Dumazet <edumazet@kernel.org>, 
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Jakub Kicinski <kuba@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, netdev@vger.kernel.org, Zilin Guan <zilin@seu.edu.cn>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Robert Richter <Robert.Richter@caviumnetworks.com>, 
	Paolo Abeni <pabeni@redhat.com>, linux-kernel@vger.kernel.org, 
	Felix Manlunas <felix.manlunas@caviumnetworks.com>
Subject: Re: [PATCH net] liquidio: kill droq tasklet before freeing output
 queues
Message-ID: <20261214-heavenly-certain-orangutan-6ad7d1@quoll>
References: <20261209214943.1107219-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261209214943.1107219-1-yuanfuxie@stu.pku.edu.cn>


On Thu, 10 Dec 2026 05:49:29 +0800, Yuanfu Xie wrote:
> octeon_destroy_resources() tears the device down in the wrong order.
> On the OCT_DEV_IN_RESET / OCT_DEV_DROQ_INIT_DONE path it deletes each
> output queue with octeon_delete_droq(), which memsets and vfrees
> oct->droq[i], and it later unmaps the PCI BARs with
> octeon_unmap_pci_barx(). The droq tasklet is only killed at the very
> end of the function. Until then the tasklet is still enabled and can
> be scheduled: liquidio_destroy_nic_device() re-enables it with
> tasklet_enable(), and lio_wait_for_oq_pkts() calls tasklet_schedule()
> while polling the queues.
> 
> octeon_droq_bh() runs in softirq context and shares no lock with the
> remove path. If it runs while octeon_destroy_resources() is between
> octeon_delete_droq() and the final tasklet_kill(),
> octeon_droq_process_packets() dereferences the freed droq, which ends
> in a KASAN vmalloc-out-of-bounds report, a page fault on the vfreed
> memory, and a kernel oops. The path is reached via
> liquidio_remove() -> liquidio_destroy_nic_device() ->
> octeon_destroy_resources().
> 
> Found by a static analysis of remove() ordering in network drivers.
> 
>   BUG: KASAN: vmalloc-out-of-bounds in octeon_droq_process_packets
>   Read of size 8 at addr ffffc90000045078 by task ksoftirqd/1
>   Call Trace:
>     octeon_droq_process_packets+0x2a/0x230
>     octeon_droq_bh+0xab/0x1a0 [liquidio]
>     tasklet_action_common+0x187/0x200
>   BUG: unable to handle page fault for address: ffffc90000045078
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> Fix this by killing the droq tasklet at the top of the
> OCT_DEV_IN_RESET / OCT_DEV_DROQ_INIT_DONE case, before the queues are
> deleted. A queued or running tasklet is drained there, so it can no
> longer touch freed queues or unmapped BARs. The tasklet_kill() at the
> end of the function is kept for the other teardown cases. No other
> behaviour changes.
> 
> Fixes: f21fb3ed364b ("Add support of Cavium Liquidio ethernet adapters")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux 7.4-rc6 (commit 292ac9b693fa) in QEMU on x86_64 with a
> KASAN-enabled debug kernel. The liquidio modules were built out-of-tree
> against that tree from the unmodified driver sources; the patched
> modules for the negative control were built the same way with this
> patch applied. QEMU has no model for this device, so a helper stub
> module presents the emulated pci-testdev to the driver as a CN23XX PF
> device (fake configuration space and CSR region, with
> pci_enable_device()/pci_request_region() forced to succeed); the
> driver's probe then fails at the interrupt request and its own
> rollback path calls liquidio_remove(). To make the teardown race
> observable, the stub re-kicks droq_tasklet on CPU 1 and widens the
> window at the entry of octeon_droq_process_packets() by 2 s. Before
> the patch, this PoC produced the KASAN vmalloc-out-of-bounds report
> followed by an oops in 3 out of 3 runs; the excerpt below is from one
> of them. With the patched modules, the same PoC drained the tasklet at
> the new tasklet_kill() and reached a clean power-down with no such
> report. The probe and remove path otherwise completes normally in the
> negative control, the patched modules build against 7.4-rc6, and
> scripts/checkpatch.pl --strict reports no errors or warnings.
> 
> A reproducer is available privately on request.
> 
> [   13.181000] BUG: KASAN: vmalloc-out-of-bounds in octeon_droq_process_packets+0x2a/0x230 [liquidio_core]
> [   13.181016] Read of size 8 at addr ffffc90000045078 by task ksoftirqd/1/26
> 	...
> [   13.181029] Call Trace:
> [   13.181077]  octeon_droq_process_packets+0x2a/0x230 [liquidio_core]
> [   13.181103]  octeon_droq_bh+0xab/0x1a0 [liquidio]
> [   13.181109]  tasklet_action_common+0x187/0x200
> [   13.181125]  run_ksoftirqd+0x33/0x60
> [   13.181137]  kthread+0x1dc/0x220
> 	...
> [   13.181192] BUG: unable to handle page fault for address: ffffc90000045078
> [   13.195067] Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> ---
>  drivers/net/ethernet/cavium/liquidio/lio_main.c | 1 +
>  1 file changed, 1 insertion(+)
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




