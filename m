Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727722;
	b=m8c8EVVsrO3wATzpRURhkFMC8qz9ltBHVk4k8Vg1ZQWs5oXFv77Ssw7eIT++R6QfKvaw
	 QRqLg9x1zIPy5u1fN85KRncwbd+m29Ipn/NggPsHZAkYNZELziq0r+LXmQgL/fnNM1GrN
	 aoct070OOhGA+/mukQP8G5kzksYTKQUyKqpUas2VKB6RT1wOSFpmoWgRM/hKtRIGy9Vkz
	 Q3JsGAMJk0mxmJWxBcY41oi/dqtsYkHWoLjhVkCuGd3+jGsCR2i+BwcTgCfKixevlByCi
	 WhCpCPRDWEyjJnv1rwla8Wr6U5wu/cOiPXvaMhDiKW67ksPk4h1mMtQw5phJNdbyCLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727722;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=peqnU0ZgyRHwsE1l8Zi/kGzrkMtlSQVpTZ+08LHUQSo=;
	b=hBKPsSOY7ubj9eR19xUNlO2rua6YN6j8CfCEgrcHgdlEipetRXiVwEjKKLbBT3Z2Ik1Q
	 GRo0RVDUppW7NwPg49+AoeDl74ru5zKRosMi8JyON2BEOrLNDadOGzd41ZEzpoX09SCfY
	 Lb0ckssvVxM88s5F9xuvFxEDjojulE0r+3fI+25uwInLPFnY5GIlHgUUAPdNIAZPlPZRe
	 TcQ240vQjvkq8IFMTTwZKPfBiCSjD0c60+2NnmW48+qGzTqflqGJDb1+NRRLGbSBhkfGx
	 oLX4qR0df3sRcIK59R8MoR8xHVtf6H3BNMLebm+DnyET0wYqJ0ChPcTyIN92Y8eysNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aByHOULX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C266606A32F;
	Sun, 20 Dec 2026 00:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aByHOULX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 281701F000D9;
	Sun, 20 Dec 2026 00:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727722;
	bh=peqnU0ZgyRHwsE1l8Zi/kGzrkMtlSQVpTZ+08LHUQSo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aByHOULXi7uFENyWB0U5Lj5A1UEceSBbFLfmWxU+99KEDmhlRtEePwgKJlVGpIie3
	 lsYE/iG6FT7sNolYiUt6PHl/SmIxHIXHDlIgB13KhJxq8J36qZPOA2uHPOvtAvaJCp
	 vjVOJ2sbBOGG+QHY3HfxpJ1ldExaOX0LkRYu30D3d22Lcmx08yH9mwdeujFLqi5kK2
	 VkKXoQ7jbkZTuoo4IMed05uOddLnFRoLqJwe34voxPWNqCJOUq/Yo31ZHKBSdln5Yi
	 PXOC0YXsU81kIlB4xz8RNQeJLjjK3PZRlsGFv7HwkAOa5z3hXXjIQaf7QId94ikaNB
	 VJf2MxO5dAB2g==
Subject: Re: [PATCH v36 net-next 1/8] net/nebula-matrix: add channel layer
From: netdev-bot+sashiko@kernel.org
To: illusion.wang@nebula-matrix.com
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 corbet@lwn.net, kuba@kernel.org, horms@kernel.org, linux-doc@vger.kernel.org,
 pabeni@redhat.com, vadim.fedorenko@linux.dev, lukas.bulwahn@redhat.com,
 edumazet@google.com, enelsonmoore@gmail.com, skhan@linuxfoundation.org,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:48:40 +0000
Message-ID: <179772772070.3147.11177718841790991163@kernel.org>
In-Reply-To: <20261218010807.4605-2-illusion.wang@nebula-matrix.com>
References: <20261218010807.4605-2-illusion.wang@nebula-matrix.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 5 · Low: 7

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In nbl_chan_send_msg() (drivers/net/ethernet/nebula-
  matrix/nbl/nbl_channel/nbl_channel.c), the second tx_broken check runs…
- [Medium] nbl_chan_kick_tx_ring() polls the USED bit of the TX
  descriptor only NBL_CHAN_TX_WAIT_TIMES (100) times, sleeping 100-120…
- [Medium] net: nbl: TOCTOU race in nbl_probe_chip_deps() triggers
  driver-core WARN_ON
- [Medium] net/nebula-matrix: unsafe state_lock join before devres frees
  chan_info
- [Medium] net: nbl: persistent device link in nbl_probe_chip_deps()
  outlives unbind
- [Low] nbl_chan_setup_queue() can fail after nbl_chan_config_queue(tx)
  has already programmed and verified the TX QINFO entry (ring base,…
- [Low] The commit message and the comment in nbl_probe_chip_deps()
  (drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c) both justify the…
- [Low] Two comments describe TX ring states that no code path can
  produce.
- [Low] When the ownership gate in nbl_chan_update_txqueue() sees AVAIL
  set and USED clear at next_to_use, it sets chan_info->tx_broken and…
- [Low] net: nbl: redundant hw_mgt/chan_mgt pointers in nbl_interface and
  nbl_core
- [Low] net: nbl: duplicate mailbox stop logic in
  nbl_hw_stop_mailbox_rxq()/txq()
- [Low] net: nbl: non-self-contained headers nbl_def_channel.h and
  nbl_hw_reg.h

--

net/nebula-matrix: add channel layer

This adds a mailbox-based channel layer for control messages between PF0
and the other PFs. It supports xarray handler lookup, fire-and-forget and
ACK-based sends, and a terminal tx_broken state after a TX timeout. It also
adds nbl_probe_chip_deps(), which defers sibling PF probes until function 0
is bound to this driver and then creates a device link to it.

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c
> new file mode 100644
> index 0000000000000..d045af9458ddc
> --- /dev/null
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c

[ ... ]

> +int nbl_chan_setup_queue(struct nbl_channel_mgt *chan_mgt, u8 chan_type)
> +{

[ ... ]

> +	chan_info->dma_allocated = true;
> +	err = nbl_chan_init_queue(common, chan_info);
> +	if (err)
> +		return err;
> +
> +	err = nbl_chan_config_queue(chan_mgt, chan_info, true); /* tx */
> +	if (err)
> +		return err;
> +	err = nbl_chan_config_queue(chan_mgt, chan_info, false); /* rx */
> +	if (err)
> +		return err;

[Severity: Low]
If the RX config fails here, the TX QINFO entry has already been programmed
and verified with the ring base, size and QUEUE_EN set. Does anything stop
it on this path?

nbl_hw_config_mailbox_queue() also gives up without asserting QUEUE_RST
again:

	dev_err(hw_mgt->common->dev,
		"mailbox qinfo reg 0x%llx lost its programming: ...");

	return -EIO;

So the RX entry can be left with EN set from its last write.

chan_info->active is never set on this path, and nbl_chan_teardown_queue()
returns early in that case:

	if (!READ_ONCE(chan_info->active)) {
		dev_warn(..., "channel not active, skip duplicate teardown\n");
		return 0;
	}

Later in the series, nbl_dev_setup_common_dev() also treats this case as
having nothing to unwind. That leaves enabled QINFO entries pointing at
dmam_alloc_coherent() rings that devres frees at detach.

The pci_clear_master() in nbl_core_init() and the stop in the next nbl
probe limit the exposure. Would it still be more consistent to call
nbl_hw_stop_mailbox_txq() and nbl_hw_stop_mailbox_rxq() before returning?
The commit message raises the same concern about stale QINFO entries
pointing at reused DMA memory.

[ ... ]

> +static int nbl_chan_update_txqueue(struct nbl_channel_mgt *chan_mgt,
> +				   struct nbl_chan_info *chan_info,
> +				   struct nbl_chan_tx_param *param)
> +{

[ ... ]

> +	if (nbl_chan_txq_full(txq, chan_info->num_txq_entries))
> +		return -EBUSY;
> +	if (param->arg_len > NBL_CHAN_BUF_LEN - sizeof(*tx_desc))
> +		return -EINVAL;
> +	tx_desc =
> +		NBL_CHAN_TX_RING_TO_DESC(txq, txq->next_to_use);
> +	/*
> +	 * Ownership gate: AVAIL set with USED clear means the device still owns
> +	 * this descriptor and the buffer it points at.  Rewriting either would
> +	 * race a late device access and let a late USED pass for this message's
> +	 * completion, so refuse instead of touching the slot.  -EBUSY stays
> +	 * reserved for a genuinely full ring.
> +	 */

[Severity: Low]
This isn't a bug, but can the ring ever be full here?

Sends are serialized under txq_lock and each one waits for its own slot.
Both the success path and the timeout path in nbl_chan_kick_tx_ring() set
next_to_clean to NBL_NEXT_ID(slot), so at most one descriptor is
outstanding. After a timeout, tx_broken blocks later sends. The -ESHUTDOWN
return leaves next_to_clean one behind, but shutdn blocks later sends too.

nbl_chan_txq_full() would need 255 outstanding descriptors. That makes the
-EBUSY return, and the "Channel tx queue full" branch in
nbl_chan_send_msg(), look unreachable.

The same applies to this comment in nbl_chan_kick_tx_ring():

	 * Poll the descriptor this message was published into, not
	 * next_to_clean: the two can differ once a send timed out,

Could these comments be updated to match the one-in-flight model?

> +	flags = le16_to_cpu(READ_ONCE(tx_desc->flags));
> +	if ((flags & BIT(NBL_CHAN_TX_DESC_AVAIL)) &&
> +	    !(flags & BIT(NBL_CHAN_TX_DESC_USED))) {
> +		WRITE_ONCE(chan_info->tx_broken, true);
> +		return -EIO;
> +	}

[Severity: Low]
Should this path also stop the hardware TX queue? nbl_chan_abort_tx()
calls nbl_hw_stop_mailbox_txq() before it sets tx_broken, but this path
only sets the flag.

The tx_broken documentation in struct nbl_chan_info says:

	 * Set once a TX send timed out: the timed-out descriptor is still owned
	 * by the device, so the TX queue is stopped and retired for the rest of
	 * the device lifetime.

On this path the TX QINFO entry keeps QUEUE_EN set. The device still owns a
descriptor it may fetch or write back until nbl_chan_teardown_queue() stops
the queue later.

[ ... ]

> +static int nbl_chan_kick_tx_ring(struct nbl_channel_mgt *chan_mgt,
> +				 struct nbl_chan_info *chan_info, u16 slot)
> +{

[ ... ]

> +		retry_count++;
> +		if (retry_count == max_retries) {
> +			msg_type = le16_to_cpu(READ_ONCE(tx_desc->msg_type));
> +			dev_err_ratelimited(dev, "chan send msg type: %d timeout\n",
> +					    msg_type);
> +			/*
> +			 * Teardown may have started after the loop-top check
> +			 * on this final iteration; it owns hardware state then,
> +			 * so do not stop the queue on its behalf.
> +			 */
> +			if (READ_ONCE(chan_info->shutdn))
> +				return -ESHUTDOWN;
> +			nbl_chan_abort_tx(chan_mgt, chan_info);
> +			txq->next_to_clean =
> +				NBL_NEXT_ID(slot,
> +					    chan_info->num_txq_entries - 1);
> +			return -ETIMEDOUT;
> +		}
> +		usleep_range(NBL_CHAN_TX_WAIT_US, NBL_CHAN_TX_WAIT_US_MAX);

[Severity: Medium]
Is a budget of about 10-12 ms enough before the TX queue is permanently
retired?

NBL_CHAN_TX_WAIT_TIMES is 100 and the sleep is 100-120 us. A single missed
window calls nbl_chan_abort_tx(), and every later send then returns -EIO
until detach and re-probe. Re-probing function 0 also force-unbinds every
sibling PF through the device link.

What does the hardware do when a message can't be delivered right away?
One case is a peer RX ring with no AVAIL descriptors because its clean
worker is behind (the budget is 64 per run). Another is a peer that has
already stopped its RX queue in nbl_chan_teardown_queue():

	nbl_chan_stop_rx_queue(chan_mgt);

If USED is written back only after delivery into the destination RX ring,
rather than at fetch time, could a short stall at one peer permanently
disable the sender's control channel? For example, function 0 might send an
ACK to a sibling that is tearing down.

[ ... ]

> +int nbl_chan_send_msg(struct nbl_channel_mgt *chan_mgt,
> +		      struct nbl_chan_send_info *chan_send)
> +{

[ ... ]

> +	u16 msgid = 0;
> +	u16 slot;
> +	int ret;

[ ... ]

> +	mutex_lock(&chan_info->txq_lock);
> +	/*
> +	 * Re-check under txq_lock: another sender may have tripped tx_broken
> +	 * between the entry check above and here.
> +	 */
> +	if (READ_ONCE(chan_info->tx_broken)) {
> +		mutex_unlock(&chan_info->txq_lock);
> +		dev_err_ratelimited(dev,
> +				    "Channel tx broken, send msgtype:%u to dstid:%u failed\n",
> +				    chan_send->msg_type, chan_send->dstid);
> +		if (wait_head)
> +			goto out_clear_wait_slot;
> +		goto out_clean_inflight;
> +	}

[Severity: Medium]
Is an assignment to ret missing here? The entry check returns -EIO, but
this re-check jumps to the cleanup labels without setting ret.

For an ACK-requesting send, the last assignment is
ret = nbl_chan_get_msg_id(...), which is 0 on success. The function then
returns 0 for a message that was never published. The caller would trust
chan_send->resp and chan_send->ack_len, which nothing filled in.

For a fire-and-forget send such as nbl_chan_send_ack(), nothing assigns ret
before this point, so an uninitialized stack value is returned.

This can happen when one sender is blocked on txq_lock while the sender
holding it trips tx_broken. That sender either times out in
nbl_chan_kick_tx_ring() and calls nbl_chan_abort_tx(), or hits the
ownership gate in nbl_chan_update_txqueue().

Should this set ret = -EIO before the goto? It looks unchanged at the end
of the series.

[ ... ]

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c
> index 442da73835b00..675f43323bf0d 100644
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c

[ ... ]

> +	 * Neither state read below needs the lock to be safe.  Missing a
> +	 * transition only costs this probe a deferral, and that deferral is
> +	 * finite: the link carries DL_FLAG_AUTOPROBE_CONSUMER, so when
> +	 * function 0 is finally bound the core puts this device back on the
> +	 * deferred probe list (device_links_driver_bound()) and the retry
> +	 * observes DL_DEV_DRIVER_BOUND.  A retry that runs earlier simply
> +	 * defers again, and since nothing is held across it, it cannot
> +	 * deadlock against function 0's probe either - which is why this
> +	 * path needs neither device_lock(func 0) nor any trylock/retry.

[ ... ]

> +	if (READ_ONCE(mgt->dev.driver) != pdev->dev.driver ||
> +	    READ_ONCE(mgt->dev.links.status) != DL_DEV_DRIVER_BOUND) {

[Severity: Medium]
The commit message calls two cross-driver effects of this persistent
link intended. The link has further consequences outside nbl.

The link carries neither autoremove flag, so it survives rmmod nbl. It
lives until one of the pci_devs is unregistered. While func 0 has no
driver, the DORMANT link makes device_links_check_suppliers() defer
any driver on the sibling PFs. A sysfs bind of vfio-pci or pci-stub
there fails with -EAGAIN from device_driver_attach(), even though nbl
is no longer loaded.

DL_FLAG_AUTOPROBE_CONSUMER also makes device_links_driver_bound() call
driver_deferred_probe_add() on every sibling whenever func 0 binds.
Say an administrator deliberately unbinds a sibling from nbl and later
rebinds func 0. The sibling is silently probed and bound again, which
overrides the explicit unbind.

In addition, nbl_probe_chip_deps() reads mgt->dev.links.status
directly. That is driver-core internal state, and it is read here
without device_links_write_lock().

Is driver-core state that outlives the module the right tool for the
teardown ordering? Could the ordering be kept inside nbl instead? For
example, func 0 could track its bound siblings and quiesce them from
its own remove path, so nothing is left behind once nbl is unloaded.

[Severity: Medium]
Does the re-read after device_link_add() really close the unbind race?
Both reads of mgt->dev.links.status happen without
device_links_write_lock(). Func 0 can go through more than one
transition between the pre-check and the re-check.

First window: the pre-check sees func 0 DL_DEV_DRIVER_BOUND. Func 0 is
then unbound and starts probing again, so
device_links_check_suppliers() moves it to DL_DEV_PROBING. When
device_link_add() runs, both devices are PROBING, and
device_link_init_status() starts the link in DL_STATE_CONSUMER_PROBE.
The re-check sees DL_DEV_PROBING and returns -EPROBE_DEFER, so
really_probe() calls device_links_no_driver(). The supplier of this
CONSUMER_PROBE link is neither bound nor unbinding, so
__device_links_no_driver() fires its WARN_ON.

Second window: func 0 starts unbinding after the pre-check, so the
link is created DL_STATE_SUPPLIER_UNBIND or DL_STATE_DORMANT. Func 0
then finishes unbinding and binds to nbl again before the re-check.
device_links_driver_bound() for func 0 promotes the link to
DL_STATE_AVAILABLE. The re-check passes, and this probe carries on
with a link that is not CONSUMER_PROBE.

device_links_busy() does not hold off another func 0 unbind for an
AVAILABLE link, so func 0 can be torn down underneath this probe.
When the probe finishes, device_links_driver_bound() for the consumer
hits WARN_ON(link->status != DL_STATE_CONSUMER_PROBE).

The commit message argues that the re-read always observes
DL_DEV_UNBINDING. A status read cannot tell an unbind followed by a
complete rebind apart from no transition at all. The lockless
READ_ONCE() of links.status also races with the plain stores to it in
drivers/base/core.c, which KCSAN will report.

Both windows need a concurrent administrative unbind and rebind of
func 0, so this is narrow. Is there a way to establish the dependency
without inferring the link state from links.status? If not, could the
comment and the commit message stop claiming the race is covered?

[ ... ]

> +		pci_dev_put(mgt);
> +		return -EPROBE_DEFER;
> +	}

[Severity: Low]
Is this description of the re-probe mechanism accurate for this deferral?

On this path nbl_probe_chip_deps() returns -EPROBE_DEFER before
device_link_add() is called. No link exists yet, so
device_links_driver_bound() has no AUTOPROBE consumer link to act on.

What re-queues the sibling appears to be the generic trigger at the end of
driver_bound() in drivers/base/dd.c:

	driver_deferred_probe_del(dev);
	driver_deferred_probe_trigger();

That trigger retries all deferred devices whenever any driver binds. The
deferral is still finite, but this comment points at the wrong mechanism.
So does the commit message:

  "that deferral is finite because DL_FLAG_AUTOPROBE_CONSUMER puts this
  device back on the deferred probe list when function 0 is finally bound"

Could both be corrected? The comment appears unchanged at the end of the
series.

[ ... ]

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h
> @@ -14,13 +14,20 @@ enum {
>  	NBL_CAP_HAS_NET_BIT,
>  };
>  
> +struct nbl_interface {
> +	struct nbl_hw_mgt *hw_mgt;
> +	struct nbl_channel_mgt *channel_mgt;
> +};
> +
>  struct nbl_core {
>  	struct nbl_hw_mgt *hw_mgt;
> +	struct nbl_channel_mgt *chan_mgt;
>  };
>  
>  struct nbl_adapter {
>  	struct pci_dev *pdev;
>  	struct nbl_core core;
> +	struct nbl_interface intf;
>  	struct nbl_common_info common;
>  };
>  

[Severity: Low]
This isn't a bug, but struct nbl_adapter now carries two copies of the
same pointers, intf.hw_mgt/intf.channel_mgt and
core.hw_mgt/core.chan_mgt. The commit message says there is no ops
indirection, so what does struct nbl_interface add?

The two copies already drift apart. nbl_chan_remove_common() clears
adap->core.chan_mgt but leaves adap->intf.channel_mgt pointing at a
chan_mgt whose handler xarray has just been destroyed. The cleanup_mgt
path in nbl_chan_init_common() publishes both pointers before
nbl_chan_register_msg() and nbl_common_create_wq() run. It then clears
neither of them after nbl_chan_remove_msg_handler().

As far as I can tell, nothing reads adapter->core.hw_mgt anywhere in
the series, while nbl_dev_init() later reads intf.channel_mgt. Could
one of the copies be dropped, so these pointers are set and cleared in
a single place?

[ ... ]

> @@ -0,0 +1,1528 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2026 Nebula Matrix Limited.
> + */
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/mutex.h>
> +#include <linux/bitfield.h>
> +#include <linux/pci.h>
> +#include <linux/bits.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/atomic.h>
> +#include <linux/wait.h>
> +#include "nbl_channel.h"
> +
> +static int nbl_chan_add_msg_handler(struct nbl_channel_mgt *chan_mgt,
> +				    u16 msg_type, nbl_chan_resp func,
> +				    void *priv)
> +{
> +	struct nbl_chan_msg_node_data *handler;
> +	int ret;
> +
> +	handler = kzalloc_obj(*handler, GFP_KERNEL);
> +	if (!handler)
> +		return -ENOMEM;
> +
> +	handler->func = func;
> +	handler->priv = priv;
> +
> +	/* Each msg_type is registered at most once; reject duplicates. */
> +	mutex_lock(&chan_mgt->handler_lock);
> +	ret = xa_insert(&chan_mgt->handler_xa, msg_type, handler, GFP_KERNEL);
> +	mutex_unlock(&chan_mgt->handler_lock);
> +	if (ret)
> +		kfree(handler);
> +
> +	return ret;
> +}
> +
> +static int nbl_chan_init_msg_handler(struct nbl_channel_mgt *chan_mgt)
> +{
> +	int ret;
> +
> +	ret = devm_mutex_init(chan_mgt->common->dev, &chan_mgt->handler_lock);
> +	if (ret)
> +		return ret;
> +
> +	xa_init(&chan_mgt->handler_xa);
> +
> +	return 0;
> +}
> +
> +static void nbl_chan_remove_msg_handler(struct nbl_channel_mgt *chan_mgt)
> +{
> +	struct nbl_chan_msg_node_data *handler;
> +	unsigned long msg_type;
> +
> +	mutex_lock(&chan_mgt->handler_lock);
> +	xa_for_each(&chan_mgt->handler_xa, msg_type, handler) {
> +		xa_erase(&chan_mgt->handler_xa, msg_type);
> +		kfree(handler);
> +	}
> +	mutex_unlock(&chan_mgt->handler_lock);
> +	xa_destroy(&chan_mgt->handler_xa);
> +}
> +
> +static void nbl_chan_init_queue_param(struct nbl_chan_info *chan_info,
> +				      u16 num_txq_entries, u16 num_rxq_entries,
> +				      u16 txq_buf_size, u16 rxq_buf_size)
> +{
> +	chan_info->num_txq_entries = num_txq_entries;
> +	chan_info->num_rxq_entries = num_rxq_entries;
> +	chan_info->txq_buf_size = txq_buf_size;
> +	chan_info->rxq_buf_size = rxq_buf_size;
> +	atomic_set(&chan_info->inflight_tx_cnt, 0);
> +	WRITE_ONCE(chan_info->shutdn, false);
> +	WRITE_ONCE(chan_info->active, false);
> +	WRITE_ONCE(chan_info->tx_broken, false);
> +	WRITE_ONCE(chan_info->wait_head_index, 0);
> +	memset(chan_info->state, 0, sizeof(chan_info->state));
> +	init_waitqueue_head(&chan_info->inflight_wait);
> +}
> +
> +static int nbl_chan_init_tx_queue(struct nbl_common_info *common,
> +				  struct nbl_chan_info *chan_info)
> +{
> +	struct nbl_chan_ring *txq = &chan_info->txq;
> +	struct device *dev = common->dev;
> +	dma_addr_t base_dma;
> +	size_t size =
> +		chan_info->num_txq_entries * sizeof(struct nbl_chan_tx_desc);
> +	void *base;
> +	u16 i;
> +
> +	txq->desc.tx_desc = dmam_alloc_coherent(dev, size, &txq->dma,
> +						GFP_KERNEL);
> +	if (!txq->desc.tx_desc)
> +		return -ENOMEM;
> +
> +	/*
> +	 * The per-entry *data buffers* all come from one contiguous coherent
> +	 * block, so those buffers cost exactly one coherent allocation, one
> +	 * devres node and one IOMMU mapping for the whole ring whatever the
> +	 * page size is.  Per-entry dmam_alloc_coherent() instead rounds every
> +	 * NBL_CHAN_BUF_LEN buffer up to a whole page (8 MiB per PF on 16 KiB
> +	 * pages, 32 MiB on 64 KiB pages), and a dma_pool only fixes the
> +	 * large-page case: with NBL_CHAN_BUF_LEN equal to PAGE_SIZE it still
> +	 * degenerates to one allocation per buffer on 4 KiB pages.
> +	 * NBL_CHAN_BUF_LEN is a power of two, so the block always divides
> +	 * evenly into per-entry slots.
> +	 *
> +	 * That is the only part of the ring that is collapsed: the descriptor
> +	 * ring above is its own dmam_alloc_coherent(), and txq->buf[] and
> +	 * chan_info->wait[] below are separate devm_kcalloc() nodes, so a
> +	 * ring is two coherent mappings plus those arrays, not one.
> +	 */
> +	base = dmam_alloc_coherent(dev,
> +				   chan_info->num_txq_entries *
> +				   chan_info->txq_buf_size,
> +				   &base_dma, GFP_KERNEL);
> +	if (!base)
> +		return -ENOMEM;
> +
> +	chan_info->wait = devm_kcalloc(dev, chan_info->num_txq_entries,
> +				       sizeof(*chan_info->wait), GFP_KERNEL);
> +	if (!chan_info->wait)
> +		return -ENOMEM;
> +	for (i = 0; i < chan_info->num_txq_entries; i++) {
> +		init_waitqueue_head(&chan_info->wait[i].wait_queue);
> +		WRITE_ONCE(chan_info->wait[i].status, NBL_MBX_STATUS_IDLE);
> +		WRITE_ONCE(chan_info->wait[i].acked, 0);
> +		WRITE_ONCE(chan_info->wait[i].ack_data, NULL);
> +		WRITE_ONCE(chan_info->wait[i].ack_data_len, 0);
> +		WRITE_ONCE(chan_info->wait[i].ack_err, 0);
> +		WRITE_ONCE(chan_info->wait[i].msg_type, 0);
> +		WRITE_ONCE(chan_info->wait[i].msg_index, 0);
> +		WRITE_ONCE(chan_info->wait[i].dstid, 0);
> +	}
> +
> +	txq->buf = devm_kcalloc(dev, chan_info->num_txq_entries,
> +				sizeof(*txq->buf), GFP_KERNEL);
> +	if (!txq->buf)
> +		return -ENOMEM;
> +
> +	/* Carve the contiguous block into fixed-size per-entry slots */
> +	for (i = 0; i < chan_info->num_txq_entries; i++) {
> +		txq->buf[i].va = (u8 *)base +
> +				 (size_t)i * chan_info->txq_buf_size;
> +		txq->buf[i].pa = base_dma +
> +				 (dma_addr_t)i * chan_info->txq_buf_size;
> +		txq->buf[i].size = chan_info->txq_buf_size;
> +	}
> +
> +	txq->next_to_clean = 0;
> +	txq->next_to_use = 0;
> +	txq->tail_ptr = 0;
> +
> +	return 0;
> +}
> +
> +static int nbl_chan_init_rx_queue(struct nbl_common_info *common,
> +				  struct nbl_chan_info *chan_info)
> +{
> +	struct nbl_chan_ring *rxq = &chan_info->rxq;
> +	struct device *dev = common->dev;
> +	struct nbl_chan_rx_desc *desc;
> +	dma_addr_t base_dma;
> +	size_t size =
> +		chan_info->num_rxq_entries * sizeof(struct nbl_chan_rx_desc);
> +	void *base;
> +	u16 i;
> +
> +	rxq->desc.rx_desc = dmam_alloc_coherent(dev, size, &rxq->dma,
> +						GFP_KERNEL);
> +	if (!rxq->desc.rx_desc) {
> +		dev_err_ratelimited(dev,
> +				    "Allocate DMA for chan rx descriptor ring failed\n");
> +		return -ENOMEM;
> +	}
> +
> +	/* See nbl_chan_init_tx_queue() for why one contiguous block is used */
> +	base = dmam_alloc_coherent(dev,
> +				   chan_info->num_rxq_entries *
> +				   chan_info->rxq_buf_size,
> +				   &base_dma, GFP_KERNEL);
> +	if (!base)
> +		return -ENOMEM;
> +
> +	rxq->buf = devm_kcalloc(dev, chan_info->num_rxq_entries,
> +				sizeof(*rxq->buf), GFP_KERNEL);
> +	if (!rxq->buf)
> +		return -ENOMEM;
> +
> +	/* Carve the contiguous block into fixed-size per-entry slots */
> +	for (i = 0; i < chan_info->num_rxq_entries; i++) {
> +		rxq->buf[i].va = (u8 *)base +
> +				 (size_t)i * chan_info->rxq_buf_size;
> +		rxq->buf[i].pa = base_dma +
> +				 (dma_addr_t)i * chan_info->rxq_buf_size;
> +		rxq->buf[i].size = chan_info->rxq_buf_size;
> +	}
> +
> +	desc = rxq->desc.rx_desc;
> +	/*
> +	 * Initially leave one RX descriptor unused so that
> +	 * next_to_clean and next_to_use can distinguish an empty
> +	 * ring from a full ring.
> +	 *
> +	 * The unused slot is replenished as RX descriptors are
> +	 * consumed and recycled.
> +	 */
> +	for (i = 0; i < chan_info->num_rxq_entries - 1; i++) {
> +		desc[i].buf_addr = cpu_to_le64(rxq->buf[i].pa);
> +		desc[i].buf_len = cpu_to_le32(chan_info->rxq_buf_size);
> +		desc[i].flags = cpu_to_le16(BIT(NBL_CHAN_RX_DESC_AVAIL));
> +	}
> +
> +	rxq->next_to_clean = 0;
> +	rxq->next_to_use = chan_info->num_rxq_entries - 1;
> +	rxq->tail_ptr = chan_info->num_rxq_entries - 1;
> +
> +	return 0;
> +}
> +
> +static int nbl_chan_init_queue(struct nbl_common_info *common,
> +			       struct nbl_chan_info *chan_info)
> +{
> +	int err;
> +
> +	err = nbl_chan_init_tx_queue(common, chan_info);
> +	if (err)
> +		return err;
> +
> +	err = nbl_chan_init_rx_queue(common, chan_info);
> +
> +	return err;
> +}
> +
> +static int nbl_chan_config_queue(struct nbl_channel_mgt *chan_mgt,
> +				 struct nbl_chan_info *chan_info, bool tx)
> +{
> +	struct nbl_hw_mgt *p = chan_mgt->hw_mgt;
> +	struct nbl_chan_ring *ring;
> +	dma_addr_t addr;
> +	int size_bwid;
> +
> +	if (tx)
> +		ring = &chan_info->txq;
> +	else
> +		ring = &chan_info->rxq;
> +	addr = ring->dma;
> +	if (tx) {
> +		size_bwid = ilog2(chan_info->num_txq_entries);
> +		return nbl_hw_config_mailbox_txq(p, addr, size_bwid);
> +	}
> +	size_bwid = ilog2(chan_info->num_rxq_entries);
> +	return nbl_hw_config_mailbox_rxq(p, addr, size_bwid);
> +}
> +
> +void nbl_chan_cfg_qinfo_map_table(struct nbl_channel_mgt *chan_mgt,
> +				  u8 bus, u8 devid)
> +{
> +	struct nbl_hw_mgt *p = chan_mgt->hw_mgt;
> +	u32 pf_mask = 0;
> +	u8 func_id;
> +
> +	/*
> +	 * k_pf_mask rule: bit N == 0 means PF#N enabled, bit N == 1 masked out.
> +	 * Program mailbox QINFO entry for each hardware-active PF func_id.
> +	 *
> +	 * Note: This loop iterates over the raw hardware PF func_id, so it
> +	 * assumes the mask describes a contiguous set of PFs starting at PF0
> +	 * (0xfe/0xfc/0xf0).  nbl_res_init_pf_num() enforces that before
> +	 * nbl_dev_setup_chan_qinfo() reaches this op, so no second check is
> +	 * done here.
> +	 */
> +	nbl_hw_get_host_pf_mask(p, &pf_mask);
> +	for (func_id = 0; func_id < NBL_MAX_PF; func_id++) {
> +		if (!(pf_mask & (1 << func_id)))
> +			nbl_hw_cfg_mailbox_qinfo(p, func_id, bus, devid,
> +						 func_id);
> +	}
> +}
> +
> +/*
> + * The RX QINFO region is written only by config/stop paths, never by
> + * senders (which only touch the TX QINFO region and the doorbell), so
> + * stopping RX does not require txq_lock.
> + */
> +static void nbl_chan_stop_rx_queue(struct nbl_channel_mgt *chan_mgt)
> +{
> +	nbl_hw_stop_mailbox_rxq(chan_mgt->hw_mgt);
> +}
> +
> +/*
> + * The TX QINFO region is also written by nbl_chan_abort_tx() under
> + * txq_lock, so TX stop must serialize against it via txq_lock.
> + */
> +static void nbl_chan_stop_tx_queue(struct nbl_channel_mgt *chan_mgt)
> +{
> +	nbl_hw_stop_mailbox_txq(chan_mgt->hw_mgt);
> +}
> +
> +static void nbl_chan_reset_wait_head(struct nbl_chan_info *chan_info,
> +				     struct nbl_chan_waitqueue_head *wait_head)
> +{
> +	lockdep_assert_held(&chan_info->pending_lock);
> +
> +	WRITE_ONCE(wait_head->acked, 0);
> +	WRITE_ONCE(wait_head->status, NBL_MBX_STATUS_IDLE);
> +	WRITE_ONCE(wait_head->ack_data, NULL);
> +	WRITE_ONCE(wait_head->ack_data_len, 0);
> +	WRITE_ONCE(wait_head->ack_err, 0);
> +	WRITE_ONCE(wait_head->msg_type, 0);
> +	WRITE_ONCE(wait_head->dstid, 0);
> +}
> +
> +int nbl_chan_teardown_queue(struct nbl_channel_mgt *chan_mgt,
> +			    u8 chan_type)
> +{
> +	struct nbl_chan_info *chan_info = chan_mgt->chan_info[chan_type];
> +	struct nbl_chan_waitqueue_head *wait_head;
> +	struct work_struct *task;
> +	u16 i;
> +
> +	if (!READ_ONCE(chan_info->active)) {
> +		dev_warn(chan_mgt->common->dev, "channel not active, skip duplicate teardown\n");
> +		return 0;
> +	}
> +	/*
> +	 * Step1:
> +	 * block new sender
> +	 */
> +	mutex_lock(&chan_info->state_lock);
> +	WRITE_ONCE(chan_info->shutdn, true);
> +	task = READ_ONCE(chan_info->clean_task);
> +	WRITE_ONCE(chan_info->clean_task, NULL);
> +	mutex_unlock(&chan_info->state_lock);
> +	/*
> +	 * Step2:
> +	 * abort pending ACK waiters
> +	 *
> +	 * Poke only slots with a live waiter (status == WAITING): publish a
> +	 * synthetic (-EIO, len 0) completion and wake the owner. The slot is
> +	 * deliberately NOT reset to IDLE here - ownership stays with the
> +	 * sender, which consumes the completion and resets its own slot in
> +	 * nbl_chan_send_msg():out_clear_wait_slot under pending_lock.
> +	 *
> +	 * Resetting an owned slot here would corrupt two things:
> +	 *   - an ACKD slot whose sender is consuming the completion
> +	 *     locklessly (smp_rmb()-ordered reads) could observe torn
> +	 *     ack_data_len/ack_err pairs;
> +	 *   - nbl_chan_get_msg_id() hands out IDLE/TIMEOUT slots, so a slot
> +	 *     reset to IDLE under its live owner could be reallocated to a
> +	 *     sender admitted before shutdn was set.
> +	 *
> +	 * IDLE/TIMEOUT slots have no waiter and need no action. A late ACK
> +	 * racing this poke is serialized by pending_lock: either the real
> +	 * completion lands first (status becomes ACKD and is skipped) or
> +	 * this synthetic failure does, both are valid outcomes.
> +	 */
> +	mutex_lock(&chan_info->pending_lock);
> +	for (i = 0; i < chan_info->num_txq_entries; i++) {
> +		wait_head = &chan_info->wait[i];
> +		if (READ_ONCE(wait_head->status) != NBL_MBX_STATUS_WAITING)
> +			continue;
> +		WRITE_ONCE(wait_head->status, NBL_MBX_STATUS_ACKD);
> +		WRITE_ONCE(wait_head->ack_data_len, 0);
> +		WRITE_ONCE(wait_head->ack_err, (s32)-EIO);
> +		/* Publish completion fields before the acked flag */
> +		smp_wmb();
> +		WRITE_ONCE(wait_head->acked, 1);
> +		wake_up(&wait_head->wait_queue);
> +	}
> +	mutex_unlock(&chan_info->pending_lock);
> +
> +	/*
> +	 * Step3:
> +	 * join the RX clean worker, then stop the RX queue.
> +	 *
> +	 * The clean worker is the other live writer of the RX side: it
> +	 * reposts descriptors and rings the RX tail doorbell through
> +	 * nbl_chan_advance_rx_ring().  A worker that is already running
> +	 * when the queue is reset could therefore doorbell a queue whose
> +	 * base has just been cleared.  Joining it first makes the stop
> +	 * below the last access to the RX side.
> +	 *
> +	 * Nothing can be queued once Step 1 has run: both queue_work()
> +	 * sites (the sender's ACK poll and the worker's own self-requeue)
> +	 * check shutdn and clean_task under state_lock, and Step 1 cleared
> +	 * both.
> +	 */
> +	if (task)
> +		cancel_work_sync(task);
> +
> +	/*
> +	 * Stop the RX queue unconditionally. The RX QINFO region is written
> +	 * only by config/stop paths, never by senders (which only touch the
> +	 * TX QINFO region and the doorbell), so no txq_lock is needed. The
> +	 * RX engine must be quiesced before the rings are freed, regardless
> +	 * of TX-side state - skipping it would leave the device DMAing peer
> +	 * messages and descriptor writebacks into released coherent memory.
> +	 */
> +	nbl_chan_stop_rx_queue(chan_mgt);
> +
> +	/*
> +	 * Drain strategy mirrors mlx5 command interface teardown:
> +	 * set shutdown flag first, abort all pending waiters, then
> +	 * block until inflight_tx_cnt reaches zero.
> +	 *
> +	 * After shutdn is set every sender exits promptly at its next
> +	 * checkpoint:
> +	 *   - interrupt-driven senders wake on shutdn immediately
> +	 *     (it is part of the wait_event condition);
> +	 *   - ACK polling senders check shutdn each iteration before
> +	 *     sleeping 1000-1200us. This per-iteration check avoids
> +	 *     waiting the full 5.0-6.0s worst-case ACK timeout.
> +	 *
> +	 * The wait is deliberately unbounded: a surviving sender still
> +	 * holds txq_lock or touches chan_info (state_lock, wait[]) on its
> +	 * exit path, so returning early would let devres free the rings
> +	 * and chan_info underneath it. In practice the TX polling loop is
> +	 * bounded (NBL_CHAN_TX_WAIT_TIMES) and wedged-link MMIO reads
> +	 * eventually complete with all-1s data, so this loop terminates;
> +	 * warn periodically to keep a genuinely stuck sender diagnosable.
> +	 *
> +	 * A sleepable rwsem held for read across each sender (released by
> +	 * teardown with down_write()) would express the same exclusion with
> +	 * less code and with lockdep coverage.  It is not used because the
> +	 * periodic warning above is the only diagnostic for a sender wedged
> +	 * on a dead link: with a rwsem, teardown would block silently in
> +	 * down_write() and the driver would look hung instead of reporting
> +	 * which side is stuck.  The counter and the join below are correct
> +	 * without it - see the comment on the join for the exact invariant.
> +	 */
> +	while (wait_event_timeout(chan_info->inflight_wait,
> +				  atomic_read(&chan_info->inflight_tx_cnt) == 0,
> +				  msecs_to_jiffies(5000)) == 0)
> +		dev_warn(chan_mgt->common->dev,
> +			 "teardown: still waiting for %d inflight sender(s)\n",
> +			 atomic_read(&chan_info->inflight_tx_cnt));
> +
> +	/*
> +	 * Join the last exiting sender through state_lock.  A sender drops
> +	 * inflight_tx_cnt and wakes this drain while still holding
> +	 * state_lock, so observing the counter reach zero only proves the
> +	 * decrement happened; the acquire below is what proves that no
> +	 * sender still holds the lock.  Once it returns, no sender can be
> +	 * using chan_info either: the decrement is the last field access a
> +	 * sender makes, and the only thing that follows it is the
> +	 * mutex_unlock() of state_lock itself.
> +	 *
> +	 * That trailing unlock is why this is one acquire/release pair and
> +	 * not a handshake that ends the sender: mutex_unlock() may still be
> +	 * touching the mutex structure after it has released it, so this does
> +	 * not prove the sender has returned from it (see
> +	 * Documentation/locking/mutex-design.rst).  It is safe only because
> +	 * chan_info - mutexes included - is devm-allocated and released at
> +	 * detach, long after this teardown, and because nothing frees it
> +	 * here.  Freeing chan_info or calling mutex_destroy() at this point
> +	 * would need a sender-exit completion the channel does not have.
> +	 *
> +	 * shutdn blocks new senders, so one acquire/release pair is
> +	 * sufficient.
> +	 */
> +	mutex_lock(&chan_info->state_lock);
> +	mutex_unlock(&chan_info->state_lock);
> +
> +	/*
> +	 * All senders have exited, so txq_lock is uncontended: plain lock.
> +	 * Take it so this is the sole writer of the TX QINFO block
> +	 * (sender-side stop/config/doorbell sequences all run under
> +	 * txq_lock).
> +	 */
> +	mutex_lock(&chan_info->txq_lock);
> +	nbl_chan_stop_tx_queue(chan_mgt);
> +	mutex_unlock(&chan_info->txq_lock);
> +
> +	WRITE_ONCE(chan_info->active, false);
> +	return 0;
> +}
> +
> +int nbl_chan_setup_queue(struct nbl_channel_mgt *chan_mgt, u8 chan_type)
> +{
> +	struct nbl_chan_info *chan_info = chan_mgt->chan_info[chan_type];
> +	struct nbl_common_info *common = chan_mgt->common;
> +	struct nbl_chan_ring *rxq = &chan_info->rxq;
> +	int err;
> +
> +	if (READ_ONCE(chan_info->active)) {
> +		dev_warn(common->dev, "channel already active, reject duplicate setup\n");
> +		return -EBUSY;
> +	}
> +	/*
> +	 * The descriptor rings and the per-ring contiguous buffer blocks are
> +	 * allocated once and released only by devres at device detach: there
> +	 * is no free path, so a channel is set up exactly once per device
> +	 * lifetime and teardown is terminal for it.  Re-setup would allocate
> +	 * a second set - about 2 MiB of coherent DMA plus the descriptor
> +	 * rings and wait[] - and orphan the first one, and it would revive a
> +	 * queue whose state teardown has already retired, so it is rejected.
> +	 */
> +	if (chan_info->dma_allocated) {
> +		dev_warn(common->dev,
> +			 "channel DMA already allocated, re-setup not supported\n");
> +		return -EBUSY;
> +	}
> +
> +	nbl_chan_init_queue_param(chan_info, NBL_CHAN_QUEUE_LEN,
> +				  NBL_CHAN_QUEUE_LEN, NBL_CHAN_BUF_LEN,
> +				  NBL_CHAN_BUF_LEN);
> +	/*
> +	 * Set the flag before the first allocation and leave it set even
> +	 * when setup fails: whatever nbl_chan_init_queue() managed to
> +	 * allocate is devres-owned and stays live until detach, so the retry
> +	 * that clearing the flag would allow would allocate a second set on
> +	 * top of the orphans.
> +	 */
> +	chan_info->dma_allocated = true;
> +	err = nbl_chan_init_queue(common, chan_info);
> +	if (err)
> +		return err;
> +
> +	err = nbl_chan_config_queue(chan_mgt, chan_info, true); /* tx */
> +	if (err)
> +		return err;
> +	err = nbl_chan_config_queue(chan_mgt, chan_info, false); /* rx */
> +	if (err)
> +		return err;
> +	/*
> +	 * The doorbell goes out only after both cfg entries have been written
> +	 * and read back.  The verify inside nbl_chan_config_queue() covers the
> +	 * entry up to this point; the remaining window between that read-back
> +	 * and this write is a single call and is not covered, and a queue
> +	 * cleared in it is not re-kicked, so it would stay dead.  Closing that
> +	 * would need a QINFO read after the doorbell as well.
> +	 */
> +	nbl_chan_update_tail_ptr(chan_mgt->hw_mgt, rxq->tail_ptr,
> +				 NBL_MB_RX_QID);
> +	WRITE_ONCE(chan_info->active, true);
> +	return 0;
> +}
> +
> +static bool nbl_chan_txq_full(struct nbl_chan_ring *txq,
> +			      u16 num_entries)
> +{
> +	return NBL_NEXT_ID(txq->next_to_use, num_entries - 1) ==
> +	       txq->next_to_clean;
> +}
> +
> +static int nbl_chan_update_txqueue(struct nbl_channel_mgt *chan_mgt,
> +				   struct nbl_chan_info *chan_info,
> +				   struct nbl_chan_tx_param *param)
> +{
> +	struct nbl_chan_ring *txq = &chan_info->txq;
> +	struct nbl_chan_tx_desc *tx_desc;
> +	struct nbl_chan_buf *tx_buf;
> +	u16 flags;
> +
> +	/*
> +	 * param->arg is non-NULL whenever param->arg_len is non-zero:
> +	 * nbl_chan_send_msg() validates that before calling here, because a
> +	 * length with no buffer would publish buf_addr/buf_len describing
> +	 * memory that was never filled.
> +	 */
> +	if (nbl_chan_txq_full(txq, chan_info->num_txq_entries))
> +		return -EBUSY;
> +	if (param->arg_len > NBL_CHAN_BUF_LEN - sizeof(*tx_desc))
> +		return -EINVAL;
> +	tx_desc =
> +		NBL_CHAN_TX_RING_TO_DESC(txq, txq->next_to_use);
> +	/*
> +	 * Ownership gate: AVAIL set with USED clear means the device still owns
> +	 * this descriptor and the buffer it points at.  Rewriting either would
> +	 * race a late device access and let a late USED pass for this message's
> +	 * completion, so refuse instead of touching the slot.  -EBUSY stays
> +	 * reserved for a genuinely full ring.
> +	 */
> +	flags = le16_to_cpu(READ_ONCE(tx_desc->flags));
> +	if ((flags & BIT(NBL_CHAN_TX_DESC_AVAIL)) &&
> +	    !(flags & BIT(NBL_CHAN_TX_DESC_USED))) {
> +		WRITE_ONCE(chan_info->tx_broken, true);
> +		return -EIO;
> +	}
> +	tx_buf =
> +		NBL_CHAN_TX_RING_TO_BUF(txq, txq->next_to_use);
> +	tx_desc->dstid = cpu_to_le16(param->dstid);
> +	tx_desc->msg_type = cpu_to_le16(param->msg_type);
> +	tx_desc->msgid = cpu_to_le16(param->msgid);
> +
> +	/*
> +	 * srcid field is filled by mailbox hardware after peer receives this
> +	 * packet, driver producer never writes srcid; reused descriptor slots
> +	 * will contain stale srcid value temporarily until hardware overwrites
> +	 * it.
> +	 */
> +	if (param->arg_len > NBL_CHAN_TX_DESC_EMBEDDED_DATA_LEN) {
> +		memcpy(tx_buf->va, param->arg, param->arg_len);
> +		tx_desc->buf_addr = cpu_to_le64(tx_buf->pa);
> +		tx_desc->buf_len = cpu_to_le16(param->arg_len);
> +		tx_desc->data_len = 0;
> +		memset(tx_desc->data, 0, sizeof(tx_desc->data));
> +	} else {
> +		memset(tx_desc->data, 0, sizeof(tx_desc->data));
> +		memset(&tx_desc->buf_addr, 0, sizeof(tx_desc->buf_addr));
> +		if (param->arg_len)
> +			memcpy(tx_desc->data, param->arg, param->arg_len);
> +		tx_desc->buf_len = 0;
> +		tx_desc->data_len = cpu_to_le16(param->arg_len);
> +	}
> +	/* Ensure descriptor data visible to device before AVAIL flag */
> +	dma_wmb();
> +	tx_desc->flags = cpu_to_le16(BIT(NBL_CHAN_TX_DESC_AVAIL));
> +
> +	txq->next_to_use =
> +		NBL_NEXT_ID(txq->next_to_use, chan_info->num_txq_entries - 1);
> +	txq->tail_ptr++;
> +
> +	return 0;
> +}
> +
> +/*
> + * Stop the TX mailbox queue after a send timed out, and retire it for the
> + * rest of the device lifetime.  Called from the timeout path of
> + * nbl_chan_kick_tx_ring() with txq_lock held.
> + *
> + * The timed-out descriptor - and the payload buffer it points at - is still
> + * owned by the device: nothing proves the device will never touch it again.
> + * The only safe move is therefore to stop fetching and never reuse the ring.
> + * A late USED write-back then lands on a descriptor that is neither polled
> + * nor rewritten, and the rings are devres-owned so they stay mapped until
> + * detach: neither a false completion nor a DMA into freed memory is possible.
> + *
> + * Re-arming the ring was the alternative and is unsafe.  QUEUE_RST restarts
> + * the hardware tail at slot 0, so the next message would be written straight
> + * into the abandoned slot, and the USED bit carries no generation to tell a
> + * late write-back from the completion of that new message.
> + */
> +static void nbl_chan_abort_tx(struct nbl_channel_mgt *chan_mgt,
> +			      struct nbl_chan_info *chan_info)
> +{
> +	nbl_hw_stop_mailbox_txq(chan_mgt->hw_mgt);
> +	/* Gate every later send; active/shutdn keep their own meanings. */
> +	WRITE_ONCE(chan_info->tx_broken, true);
> +}
> +
> +static int nbl_chan_kick_tx_ring(struct nbl_channel_mgt *chan_mgt,
> +				 struct nbl_chan_info *chan_info, u16 slot)
> +{
> +	struct nbl_chan_ring *txq = &chan_info->txq;
> +	struct nbl_chan_tx_desc *tx_desc;
> +	struct device *dev = chan_mgt->common->dev;
> +	int max_retries = NBL_CHAN_TX_WAIT_TIMES;
> +	int retry_count = 0;
> +	u16 msg_type;
> +
> +	nbl_chan_update_tail_ptr(chan_mgt->hw_mgt, txq->tail_ptr,
> +				 NBL_MB_TX_QID);
> +
> +	/*
> +	 * Poll the descriptor this message was published into, not
> +	 * next_to_clean: the two can differ once a send timed out, and
> +	 * watching the older slot would credit this message with a late
> +	 * USED write-back meant for the abandoned one.
> +	 *
> +	 * Mailbox is a low-speed control channel for management commands.
> +	 * We avoid enabling dedicated per-TX interrupt for single control
> +	 * message to reduce interrupt overhead, so use bounded polling
> +	 * with small delay instead.
> +	 */
> +	tx_desc = NBL_CHAN_TX_RING_TO_DESC(txq, slot);
> +	while (retry_count < max_retries) {
> +		if (READ_ONCE(chan_info->shutdn))
> +			return -ESHUTDOWN;
> +
> +		if (le16_to_cpu(READ_ONCE(tx_desc->flags)) &
> +		    BIT(NBL_CHAN_TX_DESC_USED)) {
> +			 /*
> +			  * Order reads of other device-written descriptor
> +			  * fields after observing USED.  Matches the RX side
> +			  * pattern in nbl_chan_clean_queue().
> +			  */
> +			dma_rmb();
> +			break;
> +		}
> +
> +		retry_count++;
> +		if (retry_count == max_retries) {
> +			msg_type = le16_to_cpu(READ_ONCE(tx_desc->msg_type));
> +			dev_err_ratelimited(dev, "chan send msg type: %d timeout\n",
> +					    msg_type);
> +			/*
> +			 * Teardown may have started after the loop-top check
> +			 * on this final iteration; it owns hardware state then,
> +			 * so do not stop the queue on its behalf.
> +			 */
> +			if (READ_ONCE(chan_info->shutdn))
> +				return -ESHUTDOWN;
> +			nbl_chan_abort_tx(chan_mgt, chan_info);
> +			txq->next_to_clean =
> +				NBL_NEXT_ID(slot,
> +					    chan_info->num_txq_entries - 1);
> +			return -ETIMEDOUT;
> +		}
> +		usleep_range(NBL_CHAN_TX_WAIT_US, NBL_CHAN_TX_WAIT_US_MAX);
> +	}
> +
> +	txq->next_to_clean = NBL_NEXT_ID(slot,
> +					 chan_info->num_txq_entries - 1);
> +
> +	return 0;
> +}
> +
> +static void nbl_chan_recv_ack_msg(void *priv, u16 srcid, u16 msgid, void *data,
> +				  u32 data_len)
> +{
> +	struct nbl_channel_mgt *chan_mgt = (struct nbl_channel_mgt *)priv;
> +	struct nbl_chan_waitqueue_head *wait_head = NULL;
> +	struct device *dev = chan_mgt->common->dev;
> +	struct nbl_chan_info *chan_info =
> +		chan_mgt->chan_info[NBL_CHAN_TYPE_MAILBOX];
> +	u16 w_dstid, w_msgtype, w_msgidx;
> +	u32 *payload = data;
> +	u16 ack_msgtype = 0;
> +	u16 ack_msgid = 0;
> +	u32 ack_datalen;
> +	void *ack_data;
> +	u32 copy_len;
> +	int w_status;
> +	s32 raw_err;
> +
> +	if (READ_ONCE(chan_info->shutdn))
> +		return;
> +	if (data_len > NBL_CHAN_BUF_LEN ||
> +	    data_len < NBL_CHAN_ACK_HEAD_LEN * sizeof(u32)) {
> +		dev_err_ratelimited(dev, "Invalid ACK data_len: %u\n",
> +				    data_len);
> +		return;
> +	}
> +	ack_datalen = data_len - NBL_CHAN_ACK_HEAD_LEN * sizeof(u32);
> +	ack_msgtype = le16_to_cpu(*(__le16 *)(payload + NBL_CHAN_MSG_TYPE_POS));
> +	ack_msgid = le16_to_cpu(*(__le16 *)(payload + NBL_CHAN_MSG_ID_POS));
> +	if (FIELD_GET(NBL_CHAN_MSGID_LOC_MASK, ack_msgid) >=
> +	    chan_info->num_txq_entries) {
> +		dev_err_ratelimited(dev, "chan recv msg id: %u err\n",
> +				    ack_msgid);
> +		return;
> +	}
> +	wait_head =
> +		&chan_info->wait[FIELD_GET(NBL_CHAN_MSGID_LOC_MASK, ack_msgid)];
> +
> +	mutex_lock(&chan_info->pending_lock);
> +
> +	/* Cache repeated READ_ONCE values */
> +	w_dstid = READ_ONCE(wait_head->dstid);
> +	w_status = READ_ONCE(wait_head->status);
> +	w_msgtype = READ_ONCE(wait_head->msg_type);
> +	w_msgidx = READ_ONCE(wait_head->msg_index);
> +
> +	if (srcid != w_dstid) {
> +		mutex_unlock(&chan_info->pending_lock);
> +		dev_err_ratelimited(dev, "ACK srcid=%u != dstid=%u, rejecting\n",
> +				    srcid, w_dstid);
> +		return;
> +	}
> +	if (w_status != NBL_MBX_STATUS_WAITING) {
> +		mutex_unlock(&chan_info->pending_lock);
> +		dev_err_ratelimited(dev,
> +				    "Skip ack invalid status, wait msgtype:%u idx:%u status:%d ack msgtype:%u msgid:%u datalen:%u\n",
> +				    w_msgtype, w_msgidx, w_status,
> +				    ack_msgtype, ack_msgid, ack_datalen);
> +		return;
> +	}
> +
> +	if (w_msgtype != ack_msgtype) {
> +		mutex_unlock(&chan_info->pending_lock);
> +		dev_err_ratelimited(dev,
> +				    "Skip ack msgtype mismatch, wait msgtype:%u idx:%u ack msgtype:%u msgid:%u\n",
> +				    w_msgtype, w_msgidx, ack_msgtype,
> +				    ack_msgid);
> +		return;
> +	}
> +	if (FIELD_GET(NBL_CHAN_MSGID_INDEX_MASK, ack_msgid) != w_msgidx) {
> +		mutex_unlock(&chan_info->pending_lock);
> +		dev_err_ratelimited(dev,
> +				    "Stale ACK: expected index=%u, got msgid=%u\n",
> +				    w_msgidx, ack_msgid);
> +		return;
> +	}
> +
> +	raw_err = (s32)le32_to_cpu(*(__le32 *)&payload[NBL_CHAN_ACK_RET_POS]);
> +	if (raw_err > 0 || raw_err < -MAX_ERRNO)
> +		raw_err = -EREMOTEIO;
> +
> +	WRITE_ONCE(wait_head->ack_err, raw_err);
> +
> +	copy_len = min_t(u32, READ_ONCE(wait_head->ack_data_len), ack_datalen);
> +	if (READ_ONCE(wait_head->ack_err) >= 0 && copy_len > 0) {
> +		ack_data = READ_ONCE(wait_head->ack_data);
> +		if (!ack_data) {
> +			dev_err_ratelimited(dev, "ACK payload dropped: ack_data is NULL\n");
> +			WRITE_ONCE(wait_head->ack_data_len, 0);
> +			goto ack_done;
> +		}
> +		memcpy((char *)ack_data,
> +		       payload + NBL_CHAN_ACK_HEAD_LEN, copy_len);
> +		WRITE_ONCE(wait_head->ack_data_len, (u16)copy_len);
> +	} else {
> +		WRITE_ONCE(wait_head->ack_data_len, 0);
> +	}
> +ack_done:
> +	/* Guarantee payload data finished before acked flag visible */
> +	smp_wmb();
> +	WRITE_ONCE(wait_head->acked, 1);
> +	WRITE_ONCE(wait_head->status, NBL_MBX_STATUS_ACKD);
> +	mutex_unlock(&chan_info->pending_lock);
> +	wake_up(&wait_head->wait_queue);
> +}
> +
> +static void nbl_chan_recv_msg(struct nbl_channel_mgt *chan_mgt, void *data)
> +{
> +	struct device *dev = chan_mgt->common->dev;
> +	struct nbl_chan_msg_node_data *msg_handler;
> +	u16 msg_type, payload_len, srcid, msgid;
> +	struct nbl_chan_info *chan_info =
> +		chan_mgt->chan_info[NBL_CHAN_TYPE_MAILBOX];
> +	struct nbl_chan_tx_desc *tx_desc;
> +	void *payload;
> +	size_t avail_space;
> +	u16 data_len_fw;
> +
> +	if (READ_ONCE(chan_info->shutdn))
> +		return;
> +
> +	tx_desc = data;
> +	msg_type = le16_to_cpu(READ_ONCE(tx_desc->msg_type));
> +	dev_dbg(dev, "recv msg_type: %d\n", msg_type);
> +
> +	srcid = le16_to_cpu(READ_ONCE(tx_desc->srcid));
> +	msgid = le16_to_cpu(READ_ONCE(tx_desc->msgid));
> +
> +	if (msg_type >= NBL_CHAN_MSG_MAILBOX_MAX)
> +		return;
> +
> +	data_len_fw = le16_to_cpu(READ_ONCE(tx_desc->data_len));
> +	if (data_len_fw) {
> +		payload_len = data_len_fw;
> +
> +		if (payload_len > NBL_CHAN_TX_DESC_EMBEDDED_DATA_LEN) {
> +			dev_err_ratelimited(dev,
> +					    "data_len=%u exceeds embedded buffer size=%u\n",
> +					    payload_len,
> +					    NBL_CHAN_TX_DESC_EMBEDDED_DATA_LEN);
> +			return;
> +		}
> +		/* Small pkt: payload stored inside descriptor data[] array */
> +		payload = tx_desc->data;
> +	} else {
> +		payload_len = le16_to_cpu(READ_ONCE(tx_desc->buf_len));
> +
> +		avail_space = NBL_CHAN_BUF_LEN - sizeof(*tx_desc);
> +		if (payload_len > avail_space) {
> +			dev_err_ratelimited(dev,
> +					    "buf_len=%u exceeds external buffer size=%zu\n",
> +					    payload_len, avail_space);
> +			return;
> +		}
> +		/* Large pkt: payload follows immediately after tx_desc */
> +		payload = tx_desc + 1;
> +	}
> +
> +	msg_handler = xa_load(&chan_mgt->handler_xa, msg_type);
> +	if (!msg_handler || !msg_handler->func) {
> +		dev_err_ratelimited(dev,
> +				    "No handler for msg_type: %u (srcid=%u, msgid=%u)\n",
> +				    msg_type, srcid, msgid);
> +		return;
> +	}
> +
> +	msg_handler->func(msg_handler->priv, srcid, msgid, payload,
> +			  payload_len);
> +}
> +
> +static void nbl_chan_advance_rx_ring(struct nbl_channel_mgt *chan_mgt,
> +				     struct nbl_chan_info *chan_info,
> +				     struct nbl_chan_ring *rxq)
> +{
> +	struct nbl_chan_rx_desc *rx_desc;
> +	struct nbl_chan_buf *rx_buf;
> +	u16 next_to_use;
> +
> +	next_to_use = rxq->next_to_use;
> +	rx_desc = NBL_CHAN_RX_RING_TO_DESC(rxq, next_to_use);
> +	rx_buf = NBL_CHAN_RX_RING_TO_BUF(rxq, next_to_use);
> +
> +	/*
> +	 * Recycle the slot the consumer just released: re-arm it and
> +	 * repost it at next_to_use, one descriptor per completion.  With
> +	 * the one slot left unused at init, next_to_use stays exactly one
> +	 * behind next_to_clean and at most N-1 descriptors are ever
> +	 * AVAIL, which is what keeps an empty ring distinguishable from a
> +	 * full one.
> +	 */
> +	rx_desc->buf_addr = cpu_to_le64(rx_buf->pa);
> +	rx_desc->buf_len = cpu_to_le32(chan_info->rxq_buf_size);
> +
> +	/*
> +	 * DMA Write Memory Barrier:
> +	 * Ensures all previous DMA-mapped writes (buffer address/length)
> +	 * are completed before the descriptor flags are updated.
> +	 * This prevents hardware from seeing a partially updated descriptor
> +	 * where flags are set but buffer info isn't ready yet.
> +	 */
> +	dma_wmb();
> +
> +	rx_desc->flags = cpu_to_le16(BIT(NBL_CHAN_RX_DESC_AVAIL));
> +
> +	rxq->next_to_use++;
> +	if (rxq->next_to_use == chan_info->num_rxq_entries)
> +		rxq->next_to_use = 0;
> +	rxq->tail_ptr++;
> +
> +	nbl_chan_update_tail_ptr(chan_mgt->hw_mgt, rxq->tail_ptr,
> +				 NBL_MB_RX_QID);
> +}
> +
> +static void nbl_chan_clean_queue(struct nbl_channel_mgt *chan_mgt,
> +				 struct nbl_chan_info *chan_info)
> +{
> +	struct nbl_common_info *common = chan_mgt->common;
> +	struct nbl_chan_ring *rxq = &chan_info->rxq;
> +	struct device *dev = chan_mgt->common->dev;
> +	u32 budget = NBL_CHAN_RX_CLEAN_BUDGET;
> +	struct nbl_chan_rx_desc *rx_desc;
> +	struct nbl_chan_buf *rx_buf;
> +	struct work_struct *task;
> +	bool more_work = false;
> +	u16 next_to_clean;
> +	u16 flags;
> +
> +	/* Nothing to clean before setup: the RX ring is still NULL */
> +	if (!READ_ONCE(chan_info->active))
> +		return;
> +
> +	next_to_clean = rxq->next_to_clean;
> +	rx_desc = NBL_CHAN_RX_RING_TO_DESC(rxq, next_to_clean);
> +	rx_buf = NBL_CHAN_RX_RING_TO_BUF(rxq, next_to_clean);
> +	while (le16_to_cpu(READ_ONCE(rx_desc->flags)) &
> +	       BIT(NBL_CHAN_RX_DESC_USED)) {
> +		flags = le16_to_cpu(READ_ONCE(rx_desc->flags));
> +
> +		if (READ_ONCE(chan_info->shutdn))
> +			break;
> +
> +		/* Make sure hardware written descriptor visible to CPU */
> +		dma_rmb();
> +
> +		/*
> +		 * Only a descriptor the device marked WRITE carries a message.
> +		 * The RX buffers are fixed slots of one coherent block and
> +		 * nbl_chan_advance_rx_ring() does not clear the payload, so
> +		 * parsing an unwritten slot would replay the message of the
> +		 * previous ring lap to its handler.  Drop such a completion and
> +		 * recycle it instead.
> +		 */
> +		if (flags & BIT(NBL_CHAN_RX_DESC_WRITE))
> +			nbl_chan_recv_msg(chan_mgt, rx_buf->va);
> +		else
> +			dev_warn_ratelimited(dev,
> +					     "mailbox rx desc %u completed without WRITE, flags 0x%x\n",
> +					     next_to_clean, flags);
> +		nbl_chan_advance_rx_ring(chan_mgt, chan_info, rxq);
> +		next_to_clean++;
> +		if (next_to_clean == chan_info->num_rxq_entries)
> +			next_to_clean = 0;
> +		rx_desc = NBL_CHAN_RX_RING_TO_DESC(rxq, next_to_clean);
> +		rx_buf = NBL_CHAN_RX_RING_TO_BUF(rxq, next_to_clean);
> +		if (--budget == 0) {
> +			more_work = true;
> +			break;
> +		}
> +		cond_resched();
> +	}
> +	rxq->next_to_clean = next_to_clean;
> +
> +	mutex_lock(&chan_info->state_lock);
> +	/* Prevent queue_work after teardown clears clean_task */
> +	if (READ_ONCE(chan_info->shutdn)) {
> +		mutex_unlock(&chan_info->state_lock);
> +		return;
> +	}
> +	if (common->wq && more_work) {
> +		task = READ_ONCE(chan_info->clean_task);
> +		if (task)
> +			queue_work(common->wq, task);
> +	}
> +	mutex_unlock(&chan_info->state_lock);
> +}
> +
> +void nbl_chan_clean_queue_subtask(struct nbl_channel_mgt *chan_mgt,
> +				  u8 chan_type)
> +{
> +	struct nbl_chan_info *chan_info = chan_mgt->chan_info[chan_type];
> +
> +	nbl_chan_clean_queue(chan_mgt, chan_info);
> +}
> +
> +static int nbl_chan_get_msg_id(struct nbl_chan_info *chan_info,
> +			       u16 *msgid)
> +{
> +	int search_loc = READ_ONCE(chan_info->wait_head_index), i;
> +	struct nbl_chan_waitqueue_head *wait = NULL;
> +	int status;
> +	int next;
> +
> +	lockdep_assert_held(&chan_info->pending_lock);
> +	for (i = 0; i < chan_info->num_txq_entries; i++) {
> +		wait = &chan_info->wait[search_loc];
> +		status = READ_ONCE(wait->status);
> +		if (status == NBL_MBX_STATUS_IDLE ||
> +		    status == NBL_MBX_STATUS_TIMEOUT) {
> +			WRITE_ONCE(wait->msg_index,
> +				   NBL_NEXT_ID(wait->msg_index,
> +					       NBL_CHAN_MSG_INDEX_MAX));
> +
> +			*msgid = FIELD_PREP(NBL_CHAN_MSGID_INDEX_MASK,
> +					    wait->msg_index) |
> +				 FIELD_PREP(NBL_CHAN_MSGID_LOC_MASK,
> +					    search_loc);
> +
> +			/* Advance starting search position for next caller */
> +			next = NBL_NEXT_ID(search_loc,
> +					   chan_info->num_txq_entries - 1);
> +			WRITE_ONCE(chan_info->wait_head_index, next);
> +			return 0;
> +		}
> +
> +		search_loc = NBL_NEXT_ID(search_loc,
> +					 chan_info->num_txq_entries - 1);
> +	}
> +
> +	/*
> +	 * All tx slots are occupied. May happen under high transmit load
> +	 * or delayed remote ACK responses. Caller should retry later.
> +	 */
> +	return -EAGAIN;
> +}
> +
> +int nbl_chan_send_msg(struct nbl_channel_mgt *chan_mgt,
> +		      struct nbl_chan_send_info *chan_send)
> +{
> +	struct nbl_common_info *common = chan_mgt->common;
> +	struct nbl_chan_waitqueue_head *wait_head = NULL;
> +	struct nbl_chan_tx_param tx_param = { 0 };
> +	int i = NBL_CHAN_TX_WAIT_ACK_TIMES;
> +	struct nbl_chan_info *chan_info =
> +		chan_mgt->chan_info[NBL_CHAN_TYPE_MAILBOX];
> +	struct device *dev = common->dev;
> +	struct work_struct *task;
> +	u16 msgid = 0;
> +	u16 slot;
> +	int ret;
> +
> +	if (chan_send->resp_len > NBL_CHAN_BUF_LEN) {
> +		dev_err_ratelimited(dev, "resp_len %zu exceeds max %d\n",
> +				    chan_send->resp_len, NBL_CHAN_BUF_LEN);
> +		return -EINVAL;
> +	}
> +
> +	/*
> +	 * A length without a payload would leave the descriptor pointing at
> +	 * whatever the reused slot still holds - nbl_chan_update_txqueue()
> +	 * skips the copy - and the peer would receive those stale bytes.
> +	 * Reject the combination instead of transmitting them.
> +	 */
> +	if (chan_send->arg_len && !chan_send->arg) {
> +		dev_err_ratelimited(dev, "arg_len %zu without arg\n",
> +				    chan_send->arg_len);
> +		return -EINVAL;
> +	}
> +
> +	/*
> +	 * Entry points are only reached after a successful setup_queue()
> +	 * (probe path), but the channel is a dynamic object: fail cleanly
> +	 * instead of dereferencing rings/wait[] that were never allocated
> +	 * (num_txq_entries == 0).  active is published last in setup and
> +	 * cleared last in teardown, so a false value here means the channel
> +	 * never came up - or has already been torn down, and shutdn tells
> +	 * the two apart: it is set before active is cleared, so a
> +	 * post-teardown sender gets the same -ESHUTDOWN as the check below
> +	 * rather than the -ENODEV reserved for a channel setup_queue()
> +	 * never completed.
> +	 */
> +	if (!READ_ONCE(chan_info->active)) {
> +		if (READ_ONCE(chan_info->shutdn))
> +			return -ESHUTDOWN;
> +		return -ENODEV;
> +	}
> +
> +	/*
> +	 * A previous send timed out and the TX queue was retired: the
> +	 * timed-out descriptor still belongs to the device, so nothing may be
> +	 * published any more.  Recovery is detach/re-probe.
> +	 */
> +	if (READ_ONCE(chan_info->tx_broken)) {
> +		dev_err_ratelimited(dev,
> +				    "Channel tx broken, send msgtype:%u to dstid:%u failed\n",
> +				    chan_send->msg_type, chan_send->dstid);
> +		return -EIO;
> +	}
> +
> +	mutex_lock(&chan_info->state_lock);
> +	if (READ_ONCE(chan_info->shutdn)) {
> +		mutex_unlock(&chan_info->state_lock);
> +		return -ESHUTDOWN;
> +	}
> +	atomic_inc(&chan_info->inflight_tx_cnt);
> +	mutex_unlock(&chan_info->state_lock);
> +
> +	tx_param.msg_type = chan_send->msg_type;
> +	tx_param.arg = chan_send->arg;
> +	tx_param.arg_len = chan_send->arg_len;
> +	tx_param.dstid = chan_send->dstid;
> +	tx_param.msgid = msgid;
> +	if (chan_send->ack) {
> +		mutex_lock(&chan_info->pending_lock);
> +
> +		ret = nbl_chan_get_msg_id(chan_info, &msgid);
> +		if (ret) {
> +			mutex_unlock(&chan_info->pending_lock);
> +			dev_err_ratelimited(dev,
> +					    "Channel tx wait head full, send msgtype:%u to dstid:%u failed\n",
> +					    chan_send->msg_type,
> +					    chan_send->dstid);
> +			goto out_clean_inflight;
> +		}
> +		wait_head =
> +			&chan_info->wait[FIELD_GET(NBL_CHAN_MSGID_LOC_MASK,
> +						   msgid)];
> +		WRITE_ONCE(wait_head->acked, 0);
> +		WRITE_ONCE(wait_head->ack_data, chan_send->resp);
> +		WRITE_ONCE(wait_head->ack_data_len, chan_send->resp_len);
> +		WRITE_ONCE(wait_head->msg_type, chan_send->msg_type);
> +		WRITE_ONCE(wait_head->msg_index,
> +			   FIELD_GET(NBL_CHAN_MSGID_INDEX_MASK, msgid));
> +		WRITE_ONCE(wait_head->dstid, chan_send->dstid);
> +
> +		WRITE_ONCE(wait_head->status, NBL_MBX_STATUS_WAITING);
> +		mutex_unlock(&chan_info->pending_lock);
> +
> +		tx_param.msgid = msgid;
> +	}
> +
> +	mutex_lock(&chan_info->txq_lock);
> +	/*
> +	 * Re-check under txq_lock: another sender may have tripped tx_broken
> +	 * between the entry check above and here.
> +	 */
> +	if (READ_ONCE(chan_info->tx_broken)) {
> +		mutex_unlock(&chan_info->txq_lock);
> +		dev_err_ratelimited(dev,
> +				    "Channel tx broken, send msgtype:%u to dstid:%u failed\n",
> +				    chan_send->msg_type, chan_send->dstid);
> +		if (wait_head)
> +			goto out_clear_wait_slot;
> +		goto out_clean_inflight;
> +	}
> +	slot = chan_info->txq.next_to_use;
> +	ret = nbl_chan_update_txqueue(chan_mgt, chan_info, &tx_param);
> +	if (ret) {
> +		mutex_unlock(&chan_info->txq_lock);
> +		if (ret == -EBUSY)
> +			dev_err_ratelimited(dev,
> +					    "Channel tx queue full, send msgtype:%u to dstid:%u failed\n",
> +					    chan_send->msg_type,
> +					    chan_send->dstid);
> +		else
> +			dev_err_ratelimited(dev,
> +					    "Channel tx slot still owned by device, send msgtype:%u to dstid:%u failed: %d\n",
> +					    chan_send->msg_type,
> +					    chan_send->dstid, ret);
> +		if (wait_head)
> +			goto out_clear_wait_slot;
> +		goto out_clean_inflight;
> +	}
> +
> +	ret = nbl_chan_kick_tx_ring(chan_mgt, chan_info, slot);
> +	mutex_unlock(&chan_info->txq_lock);
> +	if (ret) {
> +		if (ret == -ESHUTDOWN)
> +			dev_dbg(dev,
> +				"Channel tx shut down, send msgtype:%u to dstid:%u aborted\n",
> +				chan_send->msg_type, chan_send->dstid);
> +		if (wait_head)
> +			goto out_clear_wait_slot;
> +		goto out_clean_inflight;
> +	}
> +
> +	if (!chan_send->ack) {
> +		ret = 0;
> +		goto out_clean_inflight;
> +	}
> +
> +	if (test_bit(NBL_CHAN_IRQ_RDY, chan_info->state)) {
> +		while (!READ_ONCE(wait_head->acked)) {
> +			/*
> +			 * avoids long task blocking when interrupt mode is
> +			 * disabled mid-wait. Cannot guarantee subsequent ACK
> +			 * delivery after interrupt mask off, only prevents
> +			 * infinite blocking. Spurious timeout is possible.
> +			 */
> +			ret = wait_event_timeout(wait_head->wait_queue,
> +						 READ_ONCE(wait_head->acked) ||
> +						 READ_ONCE(chan_info->shutdn) ||
> +						 !test_bit(NBL_CHAN_IRQ_RDY,
> +							   chan_info->state),
> +						 NBL_CHAN_ACK_WAIT_TIME);
> +
> +			if (READ_ONCE(chan_info->shutdn)) {
> +				ret = -ESHUTDOWN;
> +				goto out_clear_wait_slot;
> +			}
> +			if (!test_bit(NBL_CHAN_IRQ_RDY, chan_info->state)) {
> +				ret = -EIO;
> +				goto out_clear_wait_slot;
> +			}
> +			if (ret == 0) {
> +				mutex_lock(&chan_info->pending_lock);
> +				if (READ_ONCE(wait_head->status) ==
> +				    NBL_MBX_STATUS_WAITING) {
> +					WRITE_ONCE(wait_head->status,
> +						   NBL_MBX_STATUS_TIMEOUT);
> +					WRITE_ONCE(wait_head->acked, 0);
> +					WRITE_ONCE(wait_head->ack_data, NULL);
> +					WRITE_ONCE(wait_head->ack_data_len, 0);
> +					/*
> +					 * Ensure all status/ack slot
> +					 * updates are visible before subsequent
> +					 * readers observe acked == 0
> +					 */
> +					smp_wmb();
> +					mutex_unlock(&chan_info->pending_lock);
> +					dev_err_ratelimited(dev,
> +							    "Channel waiting ack failed, message type: %d, msg id: %u\n",
> +							    chan_send->msg_type,
> +							    msgid);
> +					ret = -ETIMEDOUT;
> +					/*
> +					 * TIMEOUT slots can be reused by
> +					 * another sender. A late ACK is
> +					 * rejected by the receive path,
> +					 * which only accepts WAITING slots
> +					 * (and by the msg_index generation
> +					 * check after reallocation). The
> +					 * current sender no longer owns the
> +					 * slot, so skip the IDLE reset.
> +					 */
> +					goto out_clean_inflight;
> +				}
> +				/*
> +				 * ACK won the timeout race: between the
> +				 * final condition check and this lock the
> +				 * receiver published acked=1/ACKD and
> +				 * copied the payload into our response
> +				 * buffer. The slot is still exclusively
> +				 * ours (only IDLE/TIMEOUT slots are ever
> +				 * reallocated), so consume the completion:
> +				 * unlock and continue to the loop-bottom
> +				 * acked check, which enters the normal
> +				 * success readout and IDLE reset. Leaving
> +				 * here via the timeout path would strand
> +				 * the slot in ACKD forever, permanently
> +				 * shrinking the 256-entry pool, and would
> +				 * report a false -ETIMEDOUT for a request
> +				 * whose response already arrived.
> +				 */
> +				mutex_unlock(&chan_info->pending_lock);
> +			}
> +
> +			if (READ_ONCE(wait_head->acked))
> +				break;
> +		}
> +		if (READ_ONCE(wait_head->acked)) {
> +			/*
> +			 * Load ordering: observe acked flag before
> +			 * reading ACK payload metadata.
> +			 */
> +			smp_rmb();
> +			chan_send->ack_len = READ_ONCE(wait_head->ack_data_len);
> +			ret = READ_ONCE(wait_head->ack_err);
> +		}
> +	} else {
> +		/* Polling path for synchronous ACK */
> +		while (i--) {
> +			if (READ_ONCE(chan_info->shutdn)) {
> +				ret = -ESHUTDOWN;
> +				goto out_clear_wait_slot;
> +			}
> +
> +			mutex_lock(&chan_info->state_lock);
> +			task = READ_ONCE(chan_info->clean_task);
> +			if (common->wq && task &&
> +			    !READ_ONCE(chan_info->shutdn) &&
> +			    !work_pending(task))
> +				queue_work(common->wq, task);
> +			mutex_unlock(&chan_info->state_lock);
> +			if (READ_ONCE(wait_head->acked)) {
> +				/*
> +				 * Guarantee load order: observe acked
> +				 * flag before reading ack payload metadata.
> +				 */
> +				smp_rmb();
> +				chan_send->ack_len =
> +					READ_ONCE(wait_head->ack_data_len);
> +				ret = READ_ONCE(wait_head->ack_err);
> +				goto out_clear_wait_slot;
> +			}
> +
> +			usleep_range(NBL_CHAN_TX_WAIT_ACK_US_MIN,
> +				     NBL_CHAN_TX_WAIT_ACK_US_MAX);
> +			cond_resched();
> +		}
> +		mutex_lock(&chan_info->pending_lock);
> +		if (READ_ONCE(wait_head->status) == NBL_MBX_STATUS_ACKD) {
> +			chan_send->ack_len = READ_ONCE(wait_head->ack_data_len);
> +			ret = READ_ONCE(wait_head->ack_err);
> +			mutex_unlock(&chan_info->pending_lock);
> +			goto out_clear_wait_slot;
> +		}
> +		/*
> +		 * Polling timed out without receiving an ACK.  Transition
> +		 * the slot to TIMEOUT so nbl_chan_get_msg_id() can reuse
> +		 * it.  Must not proceed to out_clean_inflight with
> +		 * the slot still in WAITING state — that would leak the
> +		 * slot permanently and eventually exhaust the 256-entry
> +		 * channel queue.
> +		 */
> +		if (READ_ONCE(wait_head->status) == NBL_MBX_STATUS_WAITING) {
> +			WRITE_ONCE(wait_head->status, NBL_MBX_STATUS_TIMEOUT);
> +			WRITE_ONCE(wait_head->acked, 0);
> +			WRITE_ONCE(wait_head->ack_data, NULL);
> +			WRITE_ONCE(wait_head->ack_data_len, 0);
> +		}
> +		mutex_unlock(&chan_info->pending_lock);
> +		dev_err_ratelimited(dev,
> +				    "Channel polling ack failed, message type: %d msg id: %u\n",
> +				    chan_send->msg_type, msgid);
> +		ret = -ETIMEDOUT;
> +		goto out_clean_inflight;
> +	}
> +
> +out_clear_wait_slot:
> +	mutex_lock(&chan_info->pending_lock);
> +	nbl_chan_reset_wait_head(chan_info, wait_head);
> +	mutex_unlock(&chan_info->pending_lock);
> +
> +out_clean_inflight:
> +	mutex_lock(&chan_info->state_lock);
> +	if (atomic_dec_and_test(&chan_info->inflight_tx_cnt))
> +		wake_up(&chan_info->inflight_wait);
> +	mutex_unlock(&chan_info->state_lock);
> +	return ret;
> +}
> +
> +int nbl_chan_send_ack(struct nbl_channel_mgt *chan_mgt,
> +		      struct nbl_chan_ack_info *chan_ack)
> +{
> +	size_t head_len = NBL_CHAN_ACK_HEAD_LEN * sizeof(u32);
> +	size_t data_len = chan_ack->data_len;
> +	struct nbl_chan_send_info chan_send;
> +	__le32 *tmp;
> +	size_t len;
> +	int ret;
> +
> +	if (data_len >
> +	    NBL_CHAN_BUF_LEN - sizeof(struct nbl_chan_tx_desc) - head_len)
> +		return -EINVAL;
> +
> +	len = head_len + data_len;
> +	tmp = kzalloc(len, GFP_KERNEL);
> +	if (!tmp)
> +		return -ENOMEM;
> +
> +	*(__le16 *)&tmp[NBL_CHAN_MSG_TYPE_POS] =
> +		cpu_to_le16(chan_ack->msg_type);
> +	*(__le16 *)&tmp[NBL_CHAN_MSG_ID_POS] = cpu_to_le16(chan_ack->msgid);
> +	tmp[NBL_CHAN_ACK_RET_POS] = cpu_to_le32(chan_ack->err);
> +	if (chan_ack->data && chan_ack->data_len)
> +		memcpy(&tmp[NBL_CHAN_ACK_HEAD_LEN], chan_ack->data,
> +		       chan_ack->data_len);
> +
> +	nbl_chan_fill_send_info(&chan_send, chan_ack->dstid, NBL_CHAN_MSG_ACK,
> +				tmp, len, NULL, 0, 0);
> +	ret = nbl_chan_send_msg(chan_mgt, &chan_send);
> +	kfree(tmp);
> +
> +	return ret;
> +}
> +
> +int nbl_chan_register_msg(struct nbl_channel_mgt *chan_mgt, u16 msg_type,
> +			  nbl_chan_resp func, void *callback)
> +{
> +	return nbl_chan_add_msg_handler(chan_mgt, msg_type, func, callback);
> +}
> +
> +bool nbl_chan_check_queue_exist(struct nbl_channel_mgt *chan_mgt,
> +				u8 chan_type)
> +{
> +	struct nbl_chan_info *chan_info = chan_mgt->chan_info[chan_type];
> +
> +	return chan_info ? true : false;
> +}
> +
> +void nbl_chan_register_chan_task(struct nbl_channel_mgt *chan_mgt,

[Severity: Low]
Should nbl_def_channel.h build on its own? It only includes
linux/types.h and forward-declares struct nbl_channel_mgt and struct
nbl_adapter. The nbl_chan_register_chan_task() prototype, however,
takes a struct work_struct pointer.

Suppose the header is included before anything that declares struct
work_struct. The compiler then declares the struct at prototype scope
and warns that it will not be visible outside the parameter list. The
caller's real struct work_struct pointer then has an incompatible
type.

nbl_hw_reg.h and nbl_channel.h both include nbl_def_channel.h ahead
of nbl_def_common.h and nbl_core.h, so they inherit this. It only
builds today because every .c file pulls in linux/device.h or
linux/pci.h first.

nbl_hw_reg.h has the same problem by itself. struct nbl_hw_mgt now
contains a spinlock_t, and the new rd32(), wr32() and nbl_mbx_*()
helpers call readl() and writel(). The header still only includes
linux/types.h.

Could nbl_def_channel.h get a forward declaration of struct
work_struct, and nbl_hw_reg.h include linux/spinlock_types.h and
linux/io.h directly?

> +				 u8 chan_type, struct work_struct *task)
> +{
> +	struct nbl_chan_info *chan_info = chan_mgt->chan_info[chan_type];
> +
> +	mutex_lock(&chan_info->state_lock);
> +	if (!READ_ONCE(chan_info->shutdn))
> +		WRITE_ONCE(chan_info->clean_task, task);
> +	mutex_unlock(&chan_info->state_lock);
> +}
> +
> +void nbl_chan_set_queue_state(struct nbl_channel_mgt *chan_mgt,
> +			      enum nbl_chan_state state, u8 chan_type,
> +			      u8 set)
> +{
> +	struct nbl_chan_info *chan_info = chan_mgt->chan_info[chan_type];
> +	int i;
> +
> +	if (set)
> +		set_bit(state, chan_info->state);
> +	else
> +		clear_bit(state, chan_info->state);
> +	/*
> +	 * When clearing IRQ_RDY, wake all per-slot wait queues so
> +	 * sleeping senders observe the condition immediately and
> +	 * return -EIO instead of waiting out the 3s timeout and
> +	 * reporting -ETIMEDOUT.
> +	 *
> +	 * wait[] is only allocated by a successful nbl_chan_init_tx_queue(),
> +	 * while num_txq_entries is already set by nbl_chan_init_queue_param();
> +	 * skip the walk if that allocation never happened.
> +	 */
> +	if (!set && state == NBL_CHAN_IRQ_RDY && chan_info->wait) {
> +		for (i = 0; i < chan_info->num_txq_entries; i++)
> +			wake_up_all(&chan_info->wait[i].wait_queue);
> +	}
> +}
> +
> +static struct nbl_channel_mgt *
> +nbl_chan_setup_chan_mgt(struct nbl_adapter *adapter)
> +{
> +	struct nbl_common_info *common = &adapter->common;
> +	struct device *dev = &adapter->pdev->dev;
> +	struct nbl_channel_mgt *chan_mgt;
> +	struct nbl_chan_info *mailbox;
> +	int ret;
> +
> +	chan_mgt = devm_kzalloc(dev, sizeof(*chan_mgt), GFP_KERNEL);
> +	if (!chan_mgt)
> +		return ERR_PTR(-ENOMEM);
> +
> +	chan_mgt->common = common;
> +	chan_mgt->hw_mgt = adapter->intf.hw_mgt;
> +
> +	mailbox = devm_kzalloc(dev, sizeof(*mailbox), GFP_KERNEL);
> +	if (!mailbox)
> +		return ERR_PTR(-ENOMEM);
> +	mailbox->chan_type = NBL_CHAN_TYPE_MAILBOX;
> +	chan_mgt->chan_info[NBL_CHAN_TYPE_MAILBOX] = mailbox;
> +
> +	ret = nbl_chan_init_msg_handler(chan_mgt);
> +	if (ret)
> +		return ERR_PTR(ret);
> +	ret = devm_mutex_init(common->dev, &mailbox->txq_lock);
> +	if (ret)
> +		return ERR_PTR(ret);
> +	ret = devm_mutex_init(common->dev, &mailbox->state_lock);
> +	if (ret)
> +		return ERR_PTR(ret);
> +	ret = devm_mutex_init(common->dev, &mailbox->pending_lock);
> +	if (ret)
> +		return ERR_PTR(ret);
> +	return chan_mgt;
> +}
> +
> +int nbl_chan_init_common(struct nbl_adapter *adap)
> +{
> +	struct nbl_channel_mgt *chan_mgt;
> +	int ret;
> +
> +	chan_mgt = nbl_chan_setup_chan_mgt(adap);
> +	if (IS_ERR(chan_mgt))
> +		return PTR_ERR(chan_mgt);
> +
> +	adap->intf.channel_mgt = chan_mgt;
> +	adap->core.chan_mgt = chan_mgt;
> +	ret = nbl_chan_register_msg(chan_mgt, NBL_CHAN_MSG_ACK,
> +				    nbl_chan_recv_ack_msg, chan_mgt);
> +	if (ret)
> +		goto cleanup_mgt;
> +	ret = nbl_common_create_wq(&adap->common);
> +	if (ret)
> +		goto cleanup_mgt;
> +	return 0;
> +
> +cleanup_mgt:
> +	nbl_chan_remove_msg_handler(chan_mgt);
> +	return ret;
> +}
> +
> +void nbl_chan_remove_common(struct nbl_adapter *adap)
> +{
> +	struct nbl_channel_mgt *chan_mgt = adap->core.chan_mgt;
> +
> +	if (!chan_mgt)
> +		return;
> +	nbl_common_destroy_wq(&adap->common);
> +	/*
> +	 * All channel queues shall be torn down earlier in remove path
> +	 * to drain inflight tx workers and stop hardware before destroying
> +	 * message handler xarray.
> +	 */
> +	nbl_chan_remove_msg_handler(chan_mgt);
> +	adap->core.chan_mgt = NULL;
> +}

[Severity: Medium]
Is this comment right that devres releases chan_info long after the
teardown? Later in the series, nbl_chan_teardown_queue() is called
from nbl_dev_remove() inside nbl_remove(). As soon as nbl_remove()
returns, __device_release_driver() calls device_unbind_cleanup() and
devres_release_all(). That runs mutex_destroy() on state_lock through
the devm_mutex_init() action and frees chan_info. Nothing waits in
between.

The last exiting sender in nbl_chan_send_msg() decrements
inflight_tx_cnt and wakes inflight_wait while holding state_lock. It
then calls mutex_unlock(). As the comment itself notes,
__mutex_unlock_slowpath() releases lock->owner before it takes
lock->wait_lock. Teardown can therefore get through its
mutex_lock()/mutex_unlock() pair while that sender is still inside
mutex_unlock(). If remove then returns and devres frees chan_info, the
sender touches freed memory.

No caller in this series sends concurrently with remove, so this is
latent today. But the drain exists precisely for concurrent senders,
and the comment already concedes that freeing chan_info here would
need a sender-exit completion.

Would a struct completion fit better than the state_lock round trip?
The last sender would signal it, and the waiter may free it once
wait_for_completion() returns.

[ ... ]

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> @@ -2,13 +2,302 @@
>  /*
>   * Copyright (c) 2026 Nebula Matrix Limited.
>   */
> +#include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/pci.h>
>  #include <linux/bits.h>
>  #include <linux/io.h>
> +#include <linux/spinlock.h>
> +#include <linux/bitfield.h>
>  #include "nbl_hw_leonis.h"
> +#include "../../nbl_include/nbl_def_hw.h"
> +
> +static void nbl_hw_read_mbx_regs(struct nbl_hw_mgt *hw_mgt, u64 reg, u32 *data,
> +				 u32 len)
> +{
> +	u32 i;
> +
> +	if (len % 4)
> +		return;
> +	if (reg >= (u64)hw_mgt->mailbox_bar_size ||
> +	    reg + len > (u64)hw_mgt->mailbox_bar_size) {
> +		dev_err_once(hw_mgt->common->dev,
> +			     "mbx read out of range: reg=0x%llx len=%u bar_size=%pa\n",
> +			     reg, len, &hw_mgt->mailbox_bar_size);
> +		return;
> +	}
> +	for (i = 0; i < len / 4; i++)
> +		data[i] = nbl_mbx_rd32(hw_mgt, reg + i * sizeof(u32));
> +}
> +
> +static void nbl_hw_write_mbx_regs(struct nbl_hw_mgt *hw_mgt, u64 reg,
> +				  const u32 *data, u32 len)
> +{
> +	u32 i;
> +
> +	if (len % 4)
> +		return;
> +	if (reg >= (u64)hw_mgt->mailbox_bar_size ||
> +	    reg + len > (u64)hw_mgt->mailbox_bar_size) {
> +		dev_err_once(hw_mgt->common->dev,
> +			     "mbx write out of range: reg=0x%llx len=%u bar_size=%pa\n",
> +			     reg, len, &hw_mgt->mailbox_bar_size);
> +		return;
> +	}
> +	for (i = 0; i < len / 4; i++)
> +		nbl_mbx_wr32(hw_mgt, reg + i * sizeof(u32), data[i]);
> +}
> +
> +/*
> + * Flush posted mailbox-BAR writes by reading back through the same
> + * BAR.
> + */
> +static void nbl_hw_flush_mbx_write(struct nbl_hw_mgt *hw_mgt, u64 reg)
> +{
> +	u32 data;
> +
> +	nbl_hw_read_mbx_regs(hw_mgt, reg, &data, sizeof(data));
> +}
> +
> +static void nbl_hw_rd_regs(struct nbl_hw_mgt *hw_mgt, u64 reg, u32 *data,
> +			   u32 len)
> +{
> +	u32 size = len / 4;
> +	u32 i;
> +
> +	if (len % 4)
> +		return;
> +	for (i = 0; i < size; i++)
> +		data[i] = rd32(hw_mgt->hw_addr, reg + i * sizeof(u32));
> +}
> +
> +static void nbl_hw_wr_regs(struct nbl_hw_mgt *hw_mgt, u64 reg, const u32 *data,
> +			   u32 len)
> +{
> +	u32 size = len / 4;
> +	u32 i;
> +
> +	if (len % 4)
> +		return;
> +	for (i = 0; i < size; i++)
> +		wr32(hw_mgt->hw_addr, reg + i * sizeof(u32), data[i]);
> +}
> +
> +static void nbl_hw_rd_regs_lock(struct nbl_hw_mgt *hw_mgt, u64 reg, u32 *data,
> +				u32 len)
> +{
> +	u32 size = len / 4;
> +	u32 i;
> +
> +	if (len % 4)
> +		return;
> +
> +	spin_lock(&hw_mgt->reg_lock);
> +
> +	for (i = 0; i < size; i++)
> +		data[i] = rd32(hw_mgt->hw_addr, reg + i * sizeof(u32));
> +	spin_unlock(&hw_mgt->reg_lock);
> +}
> +
> +void nbl_hw_update_mailbox_queue_tail_ptr(struct nbl_hw_mgt *hw_mgt,
> +					  u16 tail_ptr, u8 txrx)
> +{
> +	/* local_qid 0 and 1 denote rx and tx queue respectively */
> +	u32 local_qid = txrx;
> +	u32 value = ((u32)tail_ptr << 16) | local_qid;
> +
> +	/* wmb for doorbell */
> +	wmb();
> +	nbl_mbx_wr32(hw_mgt, NBL_MAILBOX_NOTIFY_ADDR, value);
> +}
> +
> +/*
> + * Assert QUEUE_RST on a QINFO cfg entry, in a write of its own.
> + *
> + * The entry is four dwords and the device may act on each one as it
> + * lands, while data[3] carries QUEUE_RST/QUEUE_EN and data[0..2] carry
> + * the ring base and size.  Writing a new base while QUEUE_EN is still
> + * set from the previous configuration would have the queue fetch at a
> + * half-updated address - IOVA 0, once data[0..2] have been cleared -
> + * so the reset always goes in first, on its own, and the remaining
> + * dwords are written afterwards.  This also covers a device that only
> + * commits the entry when data[3] lands.
> + */
> +static void nbl_hw_reset_mailbox_qinfo(struct nbl_hw_mgt *hw_mgt, u64 reg)
> +{
> +	u32 rst = FIELD_PREP(NBL_MAILBOX_QINFO_CFG_QUEUE_RST_MASK, 1);
> +
> +	nbl_hw_write_mbx_regs(hw_mgt,
> +			      reg + (MAILBOX_QINFO_CFG_TABLE_DWLEN - 1) *
> +				    sizeof(u32),
> +			      &rst, sizeof(rst));
> +}
> +
> +/*
> + * Program one mailbox queue's QINFO cfg entry and verify that the write
> + * stuck.
> + *
> + * The entry carries the ring base, the size and QUEUE_EN.  Firmware
> + * reclaims it in the cleanup pass started by the 1 -> 0 transition of the
> + * driver_status bit, and that pass is asynchronous: after a kexec the
> + * probe-time clear can return before the pass has finished, so it may
> + * zero entries this function has just programmed.  The hardware exposes
> + * no cleanup-complete status, so a read-back is the only way to notice.
> + *
> + * Retrying is safe because the entry is a pure function of the arguments.
> + * A mismatch that survives the retries means the queue would never fetch,
> + * and nothing re-kicks the mailbox afterwards, so this fails the probe
> + * instead of leaving a dead control plane that only shows up as RPC
> + * timeouts on the sibling PFs.
> + */
> +#define NBL_QINFO_CFG_VERIFY_RETRIES	3
> +#define NBL_QINFO_CFG_VERIFY_MIN_US	1000
> +#define NBL_QINFO_CFG_VERIFY_MAX_US	2000
> +
> +static int nbl_hw_config_mailbox_queue(struct nbl_hw_mgt *hw_mgt, u64 reg,
> +				       dma_addr_t dma_addr, int size_bwid)
> +{
> +	/*
> +	 * Only the fields written below are compared: DIF_ERR/PTR_ERR in
> +	 * data[3] are hardware status, not something the driver programs.
> +	 */
> +	static const u32 verify_mask[MAILBOX_QINFO_CFG_TABLE_DWLEN] = {
> +		~0u, ~0u,
> +		NBL_MAILBOX_QINFO_CFG_QUEUE_SIZE_BWID_MASK,
> +		NBL_MAILBOX_QINFO_CFG_QUEUE_RST_MASK |
> +			NBL_MAILBOX_QINFO_CFG_QUEUE_EN_MASK,
> +	};
> +	struct nbl_mailbox_qinfo_cfg_table cfg_tbl;
> +	struct nbl_mailbox_qinfo_cfg_table got = { };
> +	u32 i, j;
> +
> +	cfg_tbl.data[0] = lower_32_bits(dma_addr);
> +	cfg_tbl.data[1] = upper_32_bits(dma_addr);
> +	cfg_tbl.data[2] = FIELD_PREP(NBL_MAILBOX_QINFO_CFG_QUEUE_SIZE_BWID_MASK,
> +				     size_bwid);
> +	cfg_tbl.data[3] = FIELD_PREP(NBL_MAILBOX_QINFO_CFG_QUEUE_RST_MASK, 0) |
> +			  FIELD_PREP(NBL_MAILBOX_QINFO_CFG_QUEUE_EN_MASK, 1);
> +
> +	for (i = 0; i < NBL_QINFO_CFG_VERIFY_RETRIES; i++) {
> +		/* Hold the queue in reset before base/size are reprogrammed */
> +		nbl_hw_reset_mailbox_qinfo(hw_mgt, reg);
> +		/*
> +		 * data[0..2] land while QUEUE_RST is still set from the write
> +		 * above; data[3] is written last and starts the queue on the
> +		 * new ring.
> +		 */
> +		nbl_hw_write_mbx_regs(hw_mgt, reg, cfg_tbl.data,
> +				      sizeof(cfg_tbl));
> +		nbl_hw_read_mbx_regs(hw_mgt, reg, got.data, sizeof(got));
> +
> +		for (j = 0; j < MAILBOX_QINFO_CFG_TABLE_DWLEN; j++) {
> +			if ((got.data[j] ^ cfg_tbl.data[j]) & verify_mask[j])
> +				break;
> +		}
> +		if (j == MAILBOX_QINFO_CFG_TABLE_DWLEN)
> +			return 0;
> +
> +		if (i + 1 < NBL_QINFO_CFG_VERIFY_RETRIES)
> +			usleep_range(NBL_QINFO_CFG_VERIFY_MIN_US,
> +				     NBL_QINFO_CFG_VERIFY_MAX_US);
> +	}
> +
> +	dev_err(hw_mgt->common->dev,
> +		"mailbox qinfo reg 0x%llx lost its programming: wrote %08x %08x %08x %08x, read %08x %08x %08x %08x\n",
> +		reg, cfg_tbl.data[0], cfg_tbl.data[1], cfg_tbl.data[2],
> +		cfg_tbl.data[3], got.data[0], got.data[1], got.data[2],
> +		got.data[3]);
> +
> +	return -EIO;
> +}
> +
> +int nbl_hw_config_mailbox_rxq(struct nbl_hw_mgt *hw_mgt,
> +			      dma_addr_t dma_addr, int size_bwid)
> +{
> +	return nbl_hw_config_mailbox_queue(hw_mgt,
> +					   NBL_MAILBOX_QINFO_CFG_RX_TABLE_ADDR,
> +					   dma_addr, size_bwid);
> +}
> +
> +int nbl_hw_config_mailbox_txq(struct nbl_hw_mgt *hw_mgt,
> +			      dma_addr_t dma_addr, int size_bwid)
> +{
> +	return nbl_hw_config_mailbox_queue(hw_mgt,
> +					   NBL_MAILBOX_QINFO_CFG_TX_TABLE_ADDR,
> +					   dma_addr, size_bwid);
> +}
> +
> +void nbl_hw_stop_mailbox_rxq(struct nbl_hw_mgt *hw_mgt)
> +{
> +	struct nbl_mailbox_qinfo_cfg_table cfg_tbl;
> +
> +	/*
> +	 * Assert QUEUE_RST before data[0..2] are cleared: writing the
> +	 * zeroed entry in one go would clear the ring base while QUEUE_EN
> +	 * is still set.  The reset also clears QUEUE_EN, so what follows
> +	 * lands on an already stopped queue.
> +	 */
> +	nbl_hw_reset_mailbox_qinfo(hw_mgt, NBL_MAILBOX_QINFO_CFG_RX_TABLE_ADDR);
> +
> +	/* Now drop the stale base and size, keeping QUEUE_RST asserted */
> +	memset(&cfg_tbl, 0, sizeof(cfg_tbl));
> +	cfg_tbl.data[3] = FIELD_PREP(NBL_MAILBOX_QINFO_CFG_QUEUE_RST_MASK, 1);
> +	nbl_hw_write_mbx_regs(hw_mgt, NBL_MAILBOX_QINFO_CFG_RX_TABLE_ADDR,
> +			      cfg_tbl.data, sizeof(cfg_tbl));
> +	/* Ensure QUEUE_RST has reached the device before caller proceeds */
> +	nbl_hw_flush_mbx_write(hw_mgt,
> +			       NBL_MAILBOX_QINFO_CFG_RX_TABLE_ADDR);
> +}
> +
> +void nbl_hw_stop_mailbox_txq(struct nbl_hw_mgt *hw_mgt)
> +{
> +	struct nbl_mailbox_qinfo_cfg_table cfg_tbl;
> +
> +	/*
> +	 * Assert QUEUE_RST before data[0..2] are cleared: writing the
> +	 * zeroed entry in one go would clear the ring base while QUEUE_EN
> +	 * is still set.  The reset also clears QUEUE_EN, so what follows
> +	 * lands on an already stopped queue.
> +	 */
> +	nbl_hw_reset_mailbox_qinfo(hw_mgt, NBL_MAILBOX_QINFO_CFG_TX_TABLE_ADDR);
> +
> +	/* Now drop the stale base and size, keeping QUEUE_RST asserted */
> +	memset(&cfg_tbl, 0, sizeof(cfg_tbl));
> +	cfg_tbl.data[3] = FIELD_PREP(NBL_MAILBOX_QINFO_CFG_QUEUE_RST_MASK, 1);
> +	nbl_hw_write_mbx_regs(hw_mgt, NBL_MAILBOX_QINFO_CFG_TX_TABLE_ADDR,
> +			      cfg_tbl.data, sizeof(cfg_tbl));
> +	/* Ensure QUEUE_RST has reached the device before caller proceeds */
> +	nbl_hw_flush_mbx_write(hw_mgt,
> +			       NBL_MAILBOX_QINFO_CFG_TX_TABLE_ADDR);
> +}
> +
> +void nbl_hw_get_host_pf_mask(struct nbl_hw_mgt *hw_mgt, u32 *pf_mask)
> +{
> +	nbl_hw_rd_regs_lock(hw_mgt, NBL_PCIE_HOST_K_PF_MASK_REG, pf_mask,
> +			    sizeof(*pf_mask));
> +}
> +
> +void nbl_hw_cfg_mailbox_qinfo(struct nbl_hw_mgt *hw_mgt, u16 func_id,
> +			      u8 bus, u8 devid, u8 function)
> +{
> +	u32 data = 0;
> +
> +	spin_lock(&hw_mgt->reg_lock);
> +	nbl_hw_rd_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id),
> +		       &data, sizeof(data));
> +	data &= ~(NBL_MAILBOX_QINFO_MAP_FUNCTION_MASK |
> +		  NBL_MAILBOX_QINFO_MAP_DEVID_MASK |
> +		  NBL_MAILBOX_QINFO_MAP_BUS_MASK |
> +		  NBL_MAILBOX_QINFO_MAP_MSIX_IDX_MASK |
> +		  NBL_MAILBOX_QINFO_MAP_MSIX_IDX_VALID_MASK);
> +	data |= FIELD_PREP(NBL_MAILBOX_QINFO_MAP_FUNCTION_MASK, function) |
> +	       FIELD_PREP(NBL_MAILBOX_QINFO_MAP_DEVID_MASK, devid) |
> +	       FIELD_PREP(NBL_MAILBOX_QINFO_MAP_BUS_MASK, bus);
> +	nbl_hw_wr_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id),
> +		       &data, sizeof(data));
> +	spin_unlock(&hw_mgt->reg_lock);
> +}
>  
> -/* Structure starts here, adding an op should not modify anything below */
>  static struct nbl_hw_mgt *nbl_hw_setup_hw_mgt(struct nbl_common_info *common)
>  {
>  	struct device *dev = common->dev;

[Severity: Low]
This isn't a bug, but nbl_hw_stop_mailbox_rxq() and
nbl_hw_stop_mailbox_txq() run the same reset, zero-entry write and
flush sequence. They differ only in
NBL_MAILBOX_QINFO_CFG_RX_TABLE_ADDR versus
NBL_MAILBOX_QINFO_CFG_TX_TABLE_ADDR.

The config side already shares nbl_hw_config_mailbox_queue(), which
takes the register offset. Could the stop side get a matching static
nbl_hw_stop_mailbox_queue(hw_mgt, reg) helper? Then a future change
to the stop ordering only has to be made in one place.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218010807.4605-1-illusion.wang%40nebula-matrix.com
