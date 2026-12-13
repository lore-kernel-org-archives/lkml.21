Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199483;
	b=ESuC51/fvPeA27gMGy08A9jce8kb/MMfgX1bXS1ZTnQDuXcbJIBpvK7GhnWMX9F3EWeH
	 Nlas4lfMK0PtVnqdP1DVgyvTHMAtxQPvm5lFpzDIee0/KaOH+PsW0MwF3Oqeksg+JZG3w
	 Q+UwivVgfzSXhcpBGm4JJiVI/xeEUg/vzEKFbwiKWZuABLxCmDZV3xYyrWpEgmMkb2eti
	 y+DbPOkOqYeZyKmbNzmXVgw9vWz4QgZ9R5b60j+285b3hgtaf2YPQC+QsXtqEIWZGNSSQ
	 3OtFRqt2zCtV2Tr/QJCK8Qo0Va5Tw0k4TulWnqbvHp8cLlh7cMcoA2xcM6DTIijohzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199483;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dLzC4SCo/CkP/sxibhuJJkbj/3s5L1xumoR4qYqmB00=;
	b=pMkQ7LYlFB3p49GIaIx38zhx3/xrsFzuX7MwvSBm6Gn/cvYsMqS3qk6gMdRP3/HBdS92
	 lpQpnZlh++EB6xzfff6G66zV0tzigjkClzSy8W5IJPq1f7rOaKjaLefi6y+hatu6D3bLp
	 SHalarwydNQt7xCiNLrGh30PEKm1PRdJ4f2k5k965gwchYBSKa9ncSBf8cTpRjaiAMn6n
	 2FYixCLhes7ij9PLv7OK3Vbb4DfpPBaX2l7DiA+b4GHoXyNOlJmDON3gauA8YPemhF7NV
	 HzbDrOu4IypMLCoeswTFtyxkB0Nfwk1+Q12GdQsPKCfXF0KkpQgR7NOMfr4WgLLJcxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMckwtNG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6348B606A31D;
	Sun, 13 Dec 2026 22:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMckwtNG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 098D01F00936;
	Sun, 13 Dec 2026 22:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797199483;
	bh=dLzC4SCo/CkP/sxibhuJJkbj/3s5L1xumoR4qYqmB00=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FMckwtNGq/1qZXa7b+XwPaZTMfKDqt+wGb6ciR7LATEfY3qtMg4PWBfZA5WdOjIm+
	 wxwlwuBYwUxzjErtl5aAg4uiDddHHK/ed38KYX7SS34PP6Mesg/umhjMPPOX0MUgod
	 hQkmn0zVBKtNIqtCmaEl3qFTmT8u6TyrVB1hojAW5IPzUoEEW5OCb4Zfvv7z5vyhC0
	 Ma+SlPOZDinpyaB5LHOQo3wgQ2KhmNL+bdhJrviegYHu+aZjl+SgnKXxA/w+Nx4oYp
	 XnXQDSPG2UDvxVfrBmiLLK/avFVvOyuL9riqSildoFXy/2FKMp9oFyiO62ngQBaZxW
	 PHXHq2XR6sZwQ==
Subject:
 Re: [PATCH net] liquidio: kill droq tasklet before freeing output queues
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, kory.maincent@bootlin.com, zilin@seu.edu.cn,
 jacob.e.keller@intel.com, aleksandr.loktionov@intel.com,
 u.kleine-koenig@baylibre.com, dbgh9129@gmail.com,
 satananda.burla@caviumnetworks.com, felix.manlunas@caviumnetworks.com,
 Robert.Richter@caviumnetworks.com, rvatsavayi@caviumnetworks.com
Date: Sun, 13 Dec 2026 22:04:41 +0000
Message-ID: <179719948154.3136.475722133488085988@kernel.org>
In-Reply-To: <20261209214943.1107219-1-yuanfuxie@stu.pku.edu.cn>
References: <20261209214943.1107219-1-yuanfuxie@stu.pku.edu.cn>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 (2) · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message's evidence and its stated trigger do not
  match what the code does.
- [Low] The commit message gives the call chain as 'liquidio_remove() ->
  liquidio_destroy_nic_device() -> octeon_destroy_resources()'.
- [Low] liquidio: redundant trailing tasklet_kill() in
  octeon_destroy_resources()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the
  liquidio_vf driver schedules, disables, enables and kills…
- [High] This problem wasn't introduced by this patch, but the
  droq_tasklet enable/disable count is unbalanced, and the…

--

liquidio: kill droq tasklet before freeing output queues

This adds a tasklet_kill() of droq_tasklet at the top of the
OCT_DEV_IN_RESET / OCT_DEV_DROQ_INIT_DONE case in
octeon_destroy_resources(). The tasklet is then drained before
octeon_delete_droq() frees the output queues. The existing tasklet_kill()
at the end of the function is kept for the other teardown cases.

> Until then the tasklet is still enabled and can
> be scheduled: liquidio_destroy_nic_device() re-enables it with
> tasklet_enable(), and lio_wait_for_oq_pkts() calls tasklet_schedule()
> while polling the queues.

[ ... ]

> The path is reached via
> liquidio_remove() -> liquidio_destroy_nic_device() ->
> octeon_destroy_resources().

[Severity: Low]
Is this call chain accurate? liquidio_destroy_nic_device() doesn't call
octeon_destroy_resources(). Looking at liquidio_remove(), the sequence
appears to be:

liquidio_remove()
    liquidio_stop_nic_module()
        liquidio_destroy_nic_device()    (once per interface)
    octeon_destroy_resources()

So liquidio_remove() calls octeon_destroy_resources() itself, after
liquidio_stop_nic_module() returns.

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

[Severity: Medium]
Does this splat show the in-tree race? The notes below the --- line say
it came from a run where probe was forced to fail in
octeon_setup_interrupt(). In that run an out-of-tree stub re-kicked
droq_tasklet on CPU 1, and a 2 s delay was added to
octeon_droq_process_packets().

In that state, no in-tree code seems able to schedule droq_tasklet:

- every error branch in octeon_setup_interrupt() frees the IRQs it
  requested.

- app_mode is still CVM_DRV_INVALID_APP, so liquidio_remove() skips both
  liquidio_stop_nic_module() and liquidio_destroy_nic_device():

	if (oct_dev->app_mode && (oct_dev->app_mode == CVM_DRV_NIC_APP))
		liquidio_stop_nic_module(oct_dev);

- oct->status is OCT_DEV_MSIX_ALLOC_VECTOR_DONE, which is below
  OCT_DEV_IO_QUEUES_DONE, so octeon_destroy_resources() never reaches
  lio_wait_for_oq_pkts().

The permanent log keeps the trace and the "static analysis" line, but
drops this context. Could the commit message say that the trace comes from
a synthetic setup?

The first paragraph also says liquidio_destroy_nic_device() re-enables
the tasklet. On the normal NIC remove path, liquidio_stop() has already
balanced the tasklet_disable() from liquidio_open():

liquidio_stop() {
    ...
	if (oct->props[lio->ifidx].napi_enabled == 1) {
		...
		tasklet_enable(&oct_priv->droq_tasklet);
	}
    ...
}

The unconditional tasklet_enable() in liquidio_destroy_nic_device() then
takes the count to -1, and after that the tasklet can't run.

The window this patch closes looks real only when the count is 0 at
teardown. Examples are ifcount == 0, app_mode != CVM_DRV_NIC_APP, or
liquidio_stop() returning early when send_rx_ctrl_cmd() fails. In those
cases the tasklet can still be pending from three places:

- the IRQ handlers in lio_core.c
- octeon_droq_bh() rescheduling itself
- lio_wait_for_oq_pkts()

The code change looks fine for those cases. Should the message describe
those triggers instead?

> diff --git a/drivers/net/ethernet/cavium/liquidio/lio_main.c b/drivers/net/ethernet/cavium/liquidio/lio_main.c
> index e303956b4bf12..0edf4de51e137 100644
> --- a/drivers/net/ethernet/cavium/liquidio/lio_main.c
> +++ b/drivers/net/ethernet/cavium/liquidio/lio_main.c
> @@ -1057,6 +1057,7 @@ static void octeon_destroy_resources(struct octeon_device *oct)
>  		fallthrough;
>  	case OCT_DEV_IN_RESET:
>  	case OCT_DEV_DROQ_INIT_DONE:
> +		tasklet_kill(&oct_priv->droq_tasklet);

[Severity: Low]
Is the tasklet_kill() at the end of octeon_destroy_resources() still
needed after this change? The commit message says it is kept for the
other teardown cases, but those cases don't seem to have a tasklet to
kill.

In octeon_device_init(), oct->status advances in order up to
OCT_DEV_DROQ_INIT_DONE. tasklet_setup(&oct_priv->droq_tasklet,
octeon_droq_bh) is only called after that point.

The switch here falls through downwards. So every state at or above
OCT_DEV_DROQ_INIT_DONE, plus OCT_DEV_IN_RESET, now passes through the
new tasklet_kill(). Nothing between it and the end of the function
appears to schedule droq_tasklet again.

The only states that skip the new call are OCT_DEV_RESP_LIST_INIT_DONE
down to OCT_DEV_BEGIN_STATE. Those are early probe failures before
tasklet_setup() ran. In them droq_tasklet is still the zeroed memory
from the vzalloc() of oct->priv. Calling tasklet_kill() on it is
harmless, but it doesn't protect anything either.

So the trailing call looks redundant rather than covering other cases.
Would it be cleaner to move the tasklet_kill() up to this case instead
of adding a second one? If both calls stay, could the commit message
stop saying the final call is still needed for the other cases?

[Severity: High]
This isn't a bug introduced by this patch, but can this tasklet_kill()
block forever on the normal NIC remove path?

liquidio_open() calls tasklet_disable() once per interface.
liquidio_stop() balances it with tasklet_enable() and clears
napi_enabled. liquidio_destroy_nic_device() then enables the tasklet again
without any condition:

liquidio_destroy_nic_device() {
    ...
	if (atomic_read(&lio->ifstate) & LIO_IFSTATE_RUNNING)
		liquidio_stop(netdev);
    ...
	tasklet_enable(&oct_priv->droq_tasklet);
    ...
}

So each interface leaves the count one lower than it started, and the
count ends at -ifcount. This dates back to commit fe2d22b17288 ("liquidio:
Disabling tasklet when NAPI is active").

tasklet_action_common() only runs a tasklet when !atomic_read(&t->count).
Otherwise it requeues the tasklet with TASKLET_STATE_SCHED still set and
re-raises the softirq.

The tasklet can get scheduled in this state in two ways. One is
lio_wait_for_oq_pkts() seeing new OQ packets during teardown:

		if (pkt_cnt > 0) {
			pending_pkts += pkt_cnt;
			tasklet_schedule(&oct_priv->droq_tasklet);
		}

The other is an IRQ on droq[0], which has poll_mode 0 and whose IRQs stay
live until free_irq(). Either way SCHED is never cleared, and ksoftirqd
keeps requeueing the tasklet.

This tasklet_kill() would then wait forever in:

	wait_on_bit_lock(&t->state, TASKLET_STATE_SCHED, TASK_UNINTERRUPTIBLE);

Before this patch the same hang happened at the final tasklet_kill() at
the end of octeon_destroy_resources(). This patch only moves it.

[Severity: High]
This is a pre-existing issue, but the VF teardown in lio_vf_main.c has the
same structure as this function. Does the VF driver ever initialize
droq_tasklet?

In the liquidio directory, the only tasklet_setup() for droq_tasklet is in
octeon_device_init() in lio_main.c. lio_vf_main.c has no tasklet_setup()
or tasklet_init(), and oct->priv comes from the vzalloc() in
octeon_allocate_device_mem().

That leaves the VF tasklet with func == NULL, use_callback == false and
count == 0. Any tasklet_schedule() of it would make
tasklet_action_common() call t->func(t->data) through a NULL pointer in
softirq context.

There seem to be two in-tree paths to that. In the first,
liquidio_setup_io_queues() in lio_core.c sets
droq[0]->ops.poll_mode = 0 for 23XX VF. The comment there says firmware
control messages can arrive while the interface is down. An MSIX_PO_INT
then reaches liquidio_schedule_msix_droq_pkt_handler():

		if (ret & MSIX_PO_INT) {
			if (OCTEON_CN23XX_VF(oct))
				dev_err(&oct->pci_dev->dev,
					"should not come here should not get rx when poll mode = 0 for vf\n");
			tasklet_schedule(&oct_priv->droq_tasklet);
			return 1;
		}

The second is a VF probe failure after OCT_DEV_IO_QUEUES_DONE with
ifcount == 0. Here liquidio_stop_nic_module() returns early, and teardown
goes on to:

liquidio_vf_probe()
    liquidio_vf_remove()
        octeon_destroy_resources()
            lio_wait_for_oq_pkts()
                tasklet_schedule(&oct_priv->droq_tasklet)

This happens whenever the hardware reports new OQ packets.

Is droq_tasklet meant to be a live object on the VF? If not, should these
VF paths stop scheduling it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209214943.1107219-1-yuanfuxie%40stu.pku.edu.cn
