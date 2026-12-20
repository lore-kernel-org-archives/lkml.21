Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727732;
	b=0UvX/bFEWUThuPsGvpWdT0UuV7yp8OyzP1ONDhaKhmUWeifhJSEfmvsjsubUEmX4xUAW
	 fr0iUJ/IrIRTOl6NlaTb1EOgoDGLckPJc+tg3CI0oRR21l7CIJzTTZHyYTe2MC+++tbPX
	 Xq2u/6SIR3WtdajGurMBiNi9JsaaomJ7Uw6WPPdjIcoBl2e8AD18B733q6iCxBqVp84u/
	 ygfFVMBVn5/RjYnfu6ipxujGSPWc5qjFqpJsFAIMyxKFwGjps7va/FeVroVpW+vmhZgcY
	 R7j8UowSN2ynN2/VoabGQJzSIfYaDigcnA+PZEDYd8qvzrVN5coXg6d2qfoI05DPZAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727732;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FKifUniUiaI5kRFOi4DIGeaIgjLSbyifrpuGQng08W0=;
	b=OJvx6opR/oFd19ZuWHHUxY89YTcQbsuAljpzmpoYAXt2vtENuCkAx1zafhsbz2b7BGiP
	 dH46TlTL0IJQOqYNZVasMd2p0MOFR0472yvUI6uFp9zBmzjy0t3G5PXIRlCdsk5MspP0D
	 o/bWlKEpClE4MCULeYyhOFE3twwbGSTivzNVcOtbjNMZfv8+uKi+CE74QECu2Wdp4MEkE
	 Im7V+rDfZ6dyKyvmACJtAlqM7O033Ncw1K6l86cg9o18Bhy9PvL6I/Qzfcq0emlYszx9z
	 Q0diXyWGdp0x9qrN8GSpKMaHcsYAI+EyWxwjc/hkC+EGTVE3CcI0O9mZT6MJLIa1YBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPcPR6D9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62223606A337;
	Sun, 20 Dec 2026 00:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPcPR6D9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10DF01F000DA;
	Sun, 20 Dec 2026 00:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727732;
	bh=FKifUniUiaI5kRFOi4DIGeaIgjLSbyifrpuGQng08W0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VPcPR6D9M+2tuUQjF+boQHJV6vkYPRGX9WkBTqCp5O7BZipZ3IeH26Onebtngn+h9
	 Ct+JEuOMoTJ+pYixDtoevakTsGo5T06viktRNeEF2MBEyaEK9WvqHZ1SMtNS3m4kZJ
	 eMjmScAXUcB5+qwqHL6S1e5o5ta4uL6/6w36P4BLmzdyPO8VD5OXfOofmg5Buy18aw
	 yWiKSpgieGKqQdL3KTTd3ZQKfX4TbxLJ9JNNqMFJPCppDicAzvrl5hO4YeGIXoiigc
	 t17TPywfx6TosMaY3T1URwKx4QtzHMu2u2wzxC23ZPbVMnfwEcUJoMn5R+hmcgb6QD
	 Timar1pl/dl/w==
Subject: Re: [PATCH v36 net-next 7/8] net/nebula-matrix: add common/ctrl dev
 init/remove operation
From: netdev-bot+sashiko@kernel.org
To: illusion.wang@nebula-matrix.com
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 corbet@lwn.net, kuba@kernel.org, horms@kernel.org, linux-doc@vger.kernel.org,
 pabeni@redhat.com, vadim.fedorenko@linux.dev, lukas.bulwahn@redhat.com,
 edumazet@google.com, enelsonmoore@gmail.com, skhan@linuxfoundation.org,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:48:50 +0000
Message-ID: <179772773064.3147.4191163995736229910@kernel.org>
In-Reply-To: <20261218010807.4605-8-illusion.wang@nebula-matrix.com>
References: <20261218010807.4605-8-illusion.wang@nebula-matrix.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 5 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message misdescribes what happens when a mailbox
  QINFO routing entry fails its read-back.
- [Medium] nbl_dev_setup_chan_qinfo() treats !common->fw_words_settled as
  meaning "a firmware reclaim pass may still be in flight" and turns any…
- [Medium] The per-entry read-back does not do what the commit message
  says.
- [Medium] On any nbl_chan_setup_queue() failure,
  nbl_dev_setup_common_dev() (nbl_dev.c) assumes there is "Nothing to…
- [Medium] nbl: device-link ABA and torn-read races in
  nbl_probe_chip_deps()
- [Low] The comment above nbl_dev_remove_ctrl_dev() in nbl_dev.c states
  that nbl_probe_chip_deps() "re-reads the supplier's links.status and…
- [Low] The new error message in nbl_hw_cfg_mailbox_qinfo() prints the
  routing entry as "bdf %u:%u.%u", so bus and device appear in decimal.

--

net/nebula-matrix: add common/ctrl dev init/remove operation

This adds nbl_dev.c with nbl_dev_init()/nbl_dev_remove(). On the control
PF these program the mailbox QINFO routing table (each entry is now read
back to check it stuck), set up the mailbox channel queue and run
init_module. nbl_hw_init_leonis() now quiesces the stale mailbox TX/RX
QINFO entries, and pci_set_master() moves into nbl_core_init() between
resource init and nbl_dev_init().

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c
> new file mode 100644
> index 0000000000000..11e4d83e8f5e4
> --- /dev/null
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c
> @@ -0,0 +1,339 @@

[ ... ]

> +/* ----------  Channel config  ---------- */
> +static int nbl_dev_setup_chan_qinfo(struct nbl_dev_mgt *dev_mgt, u8 chan_type)
> +{
> +	struct nbl_channel_mgt *chan_mgt = dev_mgt->chan_mgt;
> +	struct nbl_common_info *common = dev_mgt->common;
> +	int ret;
> +
> +	if (!nbl_chan_check_queue_exist(chan_mgt, chan_type))
> +		return 0;
> +
> +	/*

[ ... ]

> +	 * The pass that reclaims this routing is driven by the driver_status
> +	 * 1 -> 0 transition, so whether it can still be running here is what
> +	 * common->fw_words_settled records: a probe that had to re-read the
> +	 * board words saw a reset, which leaves driver_status clear and the
> +	 * pass with nothing to reclaim, while a probe that inherited both is
> +	 * the kexec or rebind case that can still race it.  That case waits
> +	 * one more bounded window right before the write.
> +	 */
> +	if (!common->fw_words_settled)
> +		nbl_hw_sync_fw_cleanup();

[Severity: Medium]
The commit message says:

    Each routing entry is read back immediately after it is programmed, and
    a write that does not stick is retried before the probe is failed with
    -EIO.

Is this still accurate? When fw_words_settled is clear,
nbl_dev_setup_chan_qinfo() sleeps once more in nbl_hw_sync_fw_cleanup()
before the routing writes. It then turns the -EIO from
nbl_chan_cfg_qinfo_map_table() into -EPROBE_DEFER (in the next hunk).

The only place that sets the flag is nbl_res_wait_board_words(), and that
only happens when the first board-word read is unusable:

drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_resource_leonis.c:nbl_res_wait_board_words() {
    ...
		common->fw_words_settled = true;
    ...
}

So the flag stays 0 on an ordinary cold boot, on kexec, on rebind and on
every deferred retry. In practice the extra sleep and the deferral are
the normal control PF behaviour, and the hard -EIO the message describes
almost never happens. nbl_probe() also reports -EPROBE_DEFER only at
dev_dbg level.

Could the commit message mention the deferral and the extra wait?

> +
> +	/*
> +	 * The op programs one routing entry per unmasked PF and reads each
> +	 * one back.  A mismatch that survives the op's own retries means the
> +	 * entry did not stick, which would leave the inter-PF mailbox dead
> +	 * and surface only as RPC timeouts on the sibling PFs.
> +	 *
> +	 * If the pass can still be in flight, ask for a deferred probe: the
> +	 * retry reruns this function once the pass is over, and the rewrite
> +	 * then sticks.  With no pass in flight the same mismatch is a
> +	 * programming failure that a retry cannot fix.
> +	 */
> +	ret = nbl_chan_cfg_qinfo_map_table(chan_mgt, common->hw_bus,
> +					   common->devid);
> +	if (ret == -EIO && !common->fw_words_settled)
> +		return -EPROBE_DEFER;

[Severity: Medium]
Does fw_words_settled actually show whether a firmware reclaim pass can
still be running here?

The flag only records whether the board words had to be re-read. A pass
is only started if this probe moved driver_status from 1 to 0.
nbl_hw_clear_stale_status() knows whether it did, but does not pass that
on:

nbl_hw_clear_stale_status() {
    ...
	status = nbl_hw_rd32(hw_mgt, NBL_DRIVER_STATUS_REG);
	if (!(status & BIT(NBL_DRIVER_STATUS_BIT)))
		return;
    ...
}

On a cold boot or a deferred retry the bit is already clear, so no pass
starts, yet a read-back mismatch is still deferred. The retry also gets
a freshly devm_kzalloc'ed adapter, so fw_words_settled is 0 again and the
same path repeats.

The comment above says "With no pass in flight the same mismatch is a
programming failure that a retry cannot fix", but that case never turns
into -EIO.

Could a persistent mismatch (a register that won't latch, or a link
returning all-ones) loop as -EPROBE_DEFER indefinitely? Each retry would
also print another dev_err() from nbl_hw_cfg_mailbox_qinfo(), and that
message is not ratelimited.

Nothing triggers a retry when the firmware pass finishes, either. The
driver core re-runs deferred probes when another device binds, at the
late_initcall, or from the deferred probe timeout work. The sibling PFs
are themselves deferred in nbl_probe_chip_deps() until func 0 binds, so
they cannot provide that trigger.

After a post-boot modprobe, could even a transient deferral leave the
control PF, and every sibling linked to it, unbound?

The handling is also inconsistent. The same firmware pass clears the
TX/RX QINFO cfg entries, but an -EIO from nbl_hw_config_mailbox_queue()
comes back through nbl_chan_setup_queue() to nbl_dev_setup_common_dev(),
which returns it as a hard failure rather than a deferral.

[ ... ]

> +	ret = nbl_dev_setup_chan_queue(dev_mgt, NBL_CHAN_TYPE_MAILBOX);
> +	if (ret) {
> +		/*
> +		 * Nothing to unwind: chan_info->active is only set on a
> +		 * successful setup_queue(), so a failed one left no
> +		 * sender, no registered work item and no mailbox
> +		 * traffic.  Calling teardown_queue() here would only
> +		 * take its "channel not active" early exit and emit a
> +		 * misleading duplicate-teardown warning.  The partially
> +		 * allocated DMA rings are intentionally kept until devres
> +		 * releases them at detach (chan_info->dma_allocated
> +		 * blocks a re-setup).
> +		 */
> +		return ret;
> +	}

[Severity: Medium]
Is there really nothing to unwind in hardware here?

nbl_chan_setup_queue() programs TX before RX:

nbl_chan_setup_queue() {
    ...
	err = nbl_chan_config_queue(chan_mgt, chan_info, true); /* tx */
	if (err)
		return err;
	err = nbl_chan_config_queue(chan_mgt, chan_info, false); /* rx */
	if (err)
		return err;
    ...
}

nbl_hw_config_mailbox_queue() writes the ring base, size and QUEUE_EN=1,
and only then reads the entry back:

nbl_hw_config_mailbox_queue() {
    ...
	cfg_tbl.data[3] = FIELD_PREP(NBL_MAILBOX_QINFO_CFG_QUEUE_RST_MASK, 0) |
			  FIELD_PREP(NBL_MAILBOX_QINFO_CFG_QUEUE_EN_MASK, 1);
    ...
	return -EIO;
}

The commit message says the firmware reclaim pass can make the RX
read-back fail. If it does, the TX QINFO entry stays enabled and points
at the dmam_alloc_coherent rings. A failed TX or RX verify can also leave
a partly enabled entry.

active stays false, so nbl_chan_teardown_queue() would take its early
exit even if it were called. The nbl_core_init() unwind only clears bus
mastering:

out_clear_master:
	pci_clear_master(pdev);
	nbl_disp_remove(adapter);

The probe then fails and devres frees the rings, while the device still
has a QUEUE_EN entry whose base points at freed memory.

Isn't this the same stale QINFO problem that nbl_hw_stop_mailbox_txq()
and nbl_hw_stop_mailbox_rxq() in nbl_hw_init_leonis() now fix for kexec?
Here it is only cleaned up if nbl binds again. Another driver such as
vfio-pci that turns bus mastering back on first could expose it.

Should this path call the stop helpers before returning? The final patch
in the series does not change this path.

[ ... ]

> +/*
> + * Tear down control device: deinit_module sets driver_status=false

[ ... ]

> + * binds - both of which device_links_busy() reports as busy.  That
> + * function is deliberately lock-free, so it is the link state, not a
> + * lock, that a supplier cannot slip past: it re-reads the supplier's
> + * links.status and the new link's status after device_link_add() and
> + * defers if the control PF started unbinding in between, so even a
> + * sibling's first probe cannot come out of it holding a
> + * SUPPLIER_UNBIND link.

[Severity: Medium]
The teardown ordering in this comment depends on
nbl_probe_chip_deps() always leaving the sibling's new link in
DL_STATE_CONSUMER_PROBE. Is that guaranteed?

Both checks around device_link_add() are lock-free reads of
mgt->dev.links.status and mgt->dev.driver, and neither looks at the
link. On a sibling's first probe, before the link exists:

- the sibling passes the pre-check while func 0 is bound to nbl
- func 0 starts unbinding; device_links_busy() finds no consumer link,
  sets links.status to DL_DEV_UNBINDING and returns false
- device_link_add() runs and device_link_init_status() starts the
  link in DL_STATE_SUPPLIER_UNBIND (or DL_STATE_DORMANT if the unbind
  has already finished)
- func 0 finishes unbinding and binds to nbl again:
  device_links_driver_cleanup() leaves the link DORMANT, and
  device_links_driver_bound() for func 0 moves it to
  DL_STATE_AVAILABLE and sets links.status back to
  DL_DEV_DRIVER_BOUND
- the post-check sees DL_DEV_DRIVER_BOUND and the nbl driver, and
  returns 0

The sibling then continues into nbl_core_init() with the link in
DL_STATE_AVAILABLE. When it finishes probing,
device_links_driver_bound() for the sibling hits the WARN_ON() for a
link that is not in DL_STATE_CONSUMER_PROBE. If func 0 is unbound
again before that, device_links_busy() does not count an AVAILABLE
link as busy, so nbl_remove() on func 0 can run
nbl_dev_remove_ctrl_dev(), with its firmware QINFO reclaim, and
nbl_res_remove_leonis() underneath the sibling's mailbox setup. The
sibling's bind then forces the link to DL_STATE_ACTIVE,
device_links_driver_cleanup() for func 0 warns, and the sibling stays
bound while func 0 is unbound.

The two reads in the post-check are not a consistent snapshot
either. If func 0 is moved to another driver such as vfio-pci in that
window and then back to nbl, links.status can be sampled while it is
bound to vfio-pci, and dev.driver after really_probe() has already
set it to nbl but before func 0 has finished probing. The sibling
would then reach its mailbox setup before func 0's nbl_dev_init() has
programmed the QINFO routing.

This needs root to unbind and rebind func 0 during a narrow window,
but the comment presents the ordering as a hard guarantee that
nbl_dev_remove() relies on.

Could the first probe, the one that creates the link, add it and
then return -EPROBE_DEFER, so that the probe which actually proceeds
has always gone through device_links_check_suppliers()? That check
runs under device_links_write_lock() and serializes against
device_links_busy(), which the lock-free reads here cannot do. Or is
there another way you had in mind to close this window?

[Severity: Low]
This isn't a bug, but does this comment match nbl_probe_chip_deps()?
After device_link_add(), that function only re-reads the supplier's
state:

	if (READ_ONCE(mgt->dev.links.status) != DL_DEV_DRIVER_BOUND ||
	    READ_ONCE(mgt->dev.driver) != pdev->dev.driver) {

Its own comment says the returned link pointer "is good for the NULL
check only", because the driver core can free the link. It also says the
unbind race is covered "without reading link->status".

Could this comment be corrected so a later change doesn't add a
link->status read based on it? The final patch in the series leaves this
comment unchanged.

[ ... ]

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> index 35901ddcfa2af..a914d4c9be138 100644
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c

[ ... ]

> @@ -1276,25 +1291,67 @@ static void nbl_hw_get_real_bus(struct nbl_hw_mgt *hw_mgt, u8 *bus)

[ ... ]

> +	for (i = 0; i < NBL_QINFO_MAP_VERIFY_RETRIES; i++) {
> +		spin_lock(&hw_mgt->reg_lock);
> +		nbl_hw_rd_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id),
> +			       &data, sizeof(data));
> +		data = (data & ~mask) | want;
> +		nbl_hw_wr_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id),
> +			       &data, sizeof(data));
> +		nbl_hw_rd_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id),
> +			       &got, sizeof(got));
> +		spin_unlock(&hw_mgt->reg_lock);
> +
> +		if ((got & mask) == want)
> +			return 0;

[Severity: Medium]
Does this read-back catch the race the commit message describes?

Each entry is checked once, a few MMIO accesses after its write. Then
nbl_chan_cfg_qinfo_map_table() moves on to the next func_id:

	for (func_id = 0; func_id < NBL_MAX_PF; func_id++) {
		if (!(pf_mask & (1 << func_id))) {
			ret = nbl_hw_cfg_mailbox_qinfo(p, func_id, bus,
						       devid, func_id);

For a given entry K there are three cases:

- A pass that clears K before it is written does no harm, because the
  write sticks.
- A clear between the write and the read-back is caught.
- A clear that lands after K's read-back is never seen. That covers the
  rest of the loop, queue setup and init_module.

If the pass is still running when the sync window ends, the third case
seems the most likely. The probe then succeeds, nbl_hw_init_module() sets
driver_status, and the routing quietly differs from what was programmed.
That is the RPC timeout symptom on the sibling PFs that the commit
message says this prevents.

The TX/RX QINFO cfg entries that nbl_chan_setup_queue() writes later have
the same gap. Its own comment admits the window between the read-back and
the doorbell is not covered.

Is a final re-check of the routing table and cfg entries needed once
programming is complete?

> +
> +		if (i + 1 < NBL_QINFO_MAP_VERIFY_RETRIES)
> +			usleep_range(NBL_QINFO_MAP_VERIFY_MIN_US,
> +				     NBL_QINFO_MAP_VERIFY_MAX_US);
> +	}
> +
> +	dev_err(hw_mgt->common->dev,
> +		"qinfo %u (bdf %u:%u.%u) mismatch, read 0x%08x\n",
> +		func_id, bus, devid, function, got);

[Severity: Low]
This isn't a bug, but the bus and device here are printed in decimal. The
dev_err() prefix, lspci and pci_name() all use hex, so a bus of 0x3b
shows up as 59. Would %02x:%02x.%u be easier to match against the
device?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218010807.4605-1-illusion.wang%40nebula-matrix.com
