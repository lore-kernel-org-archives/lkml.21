Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727725;
	b=qXbFcJ6ZRmdCv+elkMjTiIowWDqZv+H3ErXkI1FY4xAQTo7tjWAh65GarK/IpMJWV7la
	 T5T3rNZsq7jBwCR+Ybvf4a45af4gvexceh+vF4oKL2KciKioVF+EeZpyG58mj3p/76CkC
	 gExDSqPg2ACwEzBkkGCJV2MJ8L+Fkktwup/4uwFMFOJSJaFkUPZgmdXx2eRUADhmVPoeL
	 6cKcoWWuwt3bK5eGPCutF7gcwfVv4tinZ/WG+8bwuShQEw4A79VTmFU0OrfbzsZo0WP1e
	 UvAwLBIABkUeesvlEtg8hCKi7yAqWveXIJNa9B7e8N/CVI/3KJhG0AKrnTN50vUbaJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727725;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UeTml80HMa7uXVVyBZH0r9xSnUGMubuk1jdVGDLN9ow=;
	b=OXY4pnagv4uItGhoh/AcvyZAnIMYmdkFoM+6pkQTes5TVpq3WcyVEZOOnoUxU8WXmhc2
	 EWfk2FMujK3bL2Y8xTBrvyMmHzuC+rC3wSpMePBxSs5YIzbHkMlBSDb66aOT+YcZCGBSp
	 qAXRKoB53vm/JpIRO/D02i4lL2oWl0HSbAT5XzsWtolSyTr/aMGhrBDWLXv6PW9d4rXgj
	 krzKuT1O4dT9nApQAyKASocoxNxVlScXiG5AHJEShOtJ6Hu3M7FXxhTIrjgd6TBjsEehS
	 TqYNMI4JgUYw5X6JS8gP77Ce6mEqW6d8KMkeofOOt2oE0DaN5qVO0oQm88Iur+qXq4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGo4V+JA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA62F606A686;
	Sun, 20 Dec 2026 00:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGo4V+JA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81BC81F000E4;
	Sun, 20 Dec 2026 00:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727725;
	bh=UeTml80HMa7uXVVyBZH0r9xSnUGMubuk1jdVGDLN9ow=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eGo4V+JArA2dRfjQrHiOFPLdTWg7VuO4wfFtuM6F2e17Y0LSJpRHtMxp6UfFDdeO7
	 zHoCYEPZJzrJIf1EraPF2vzJwYwOkwDJXYYrhqnhFMKKCRG7ehGF+gpo2oPmAWdVt4
	 Xs1hyZs4x4HRN1Sc3OOxW9O+QJyvLB1LKJ+ZJJSnbplutid8NsiftLmHAdDSes+P28
	 2t93SaW7Uk6SAkUt/PrVUuZsYFATJCRMblxATZuCVB00kpQ8ZHj33+Lv6w+vLwOOf/
	 lyYiQs5OuT2DDXBCjagcvyWGsx9sONem7i7w2v8vW2Zp88InomAUvx9e5Z1YxDrR6B
	 swVU0PyKnedFA==
Subject: Re: [PATCH v36 net-next 3/8] net/nebula-matrix: add intr resource
 implementation
From: netdev-bot+sashiko@kernel.org
To: illusion.wang@nebula-matrix.com
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 corbet@lwn.net, kuba@kernel.org, horms@kernel.org, linux-doc@vger.kernel.org,
 pabeni@redhat.com, vadim.fedorenko@linux.dev, lukas.bulwahn@redhat.com,
 edumazet@google.com, enelsonmoore@gmail.com, skhan@linuxfoundation.org,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:48:44 +0000
Message-ID: <179772772406.3147.11058696930519065137@kernel.org>
In-Reply-To: <20261218010807.4605-4-illusion.wang@nebula-matrix.com>
References: <20261218010807.4605-4-illusion.wang@nebula-matrix.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/nebula-matrix: stale MSI-X INFO/FID entries not scrubbed
  on kexec probe
- [Low] nbl_hw_set_mailbox_irq() (drivers/net/ethernet/nebula-
  matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c:169-189) ends by…
- [Low] net/nbl: contradictory HOST_MSIX_FID_TABLE comment for
  nbl_intr_setup_mgt()

--

net/nebula-matrix: add intr resource implementation

This adds an nbl_interrupt module that manages the chip-internal MSI-X
vector index space (net and other bitmaps) and programs the per-function
MSI-X map, INFO and FID tables. It also adds the matching leonis hardware
helpers, and enables bus mastering only after nbl_core_init() has returned.

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> index cea14ef599b75..790ba1a955b97 100644
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c

[ ... ]

> @@ -117,6 +155,148 @@ static void nbl_hw_get_fw_eth_map(struct nbl_hw_mgt *hw_mgt, u32 *eth_map)

[ ... ]

> +void nbl_hw_set_mailbox_irq(struct nbl_hw_mgt *hw_mgt, u16 func_id,
> +			    bool en_msix, u16 gvec)
> +{
> +	u32 data = 0;
> +
> +	spin_lock(&hw_mgt->reg_lock);
> +	nbl_hw_rd_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id), &data,
> +		       sizeof(data));

[ ... ]

> +	nbl_hw_wr_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id), &data,
> +		       sizeof(data));
> +	spin_unlock(&hw_mgt->reg_lock);
> +	nbl_hw_flush_writes(hw_mgt);
> +}

[ ... ]

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_interrupt.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_interrupt.c
> new file mode 100644
> index 0000000000000..672b17f53c2dd
> --- /dev/null
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_interrupt.c
> @@ -0,0 +1,860 @@

[ ... ]

> +static int __nbl_res_intr_set_mailbox_irq(struct nbl_interrupt_mgt *intr_mgt,
> +					  struct nbl_resource_mgt *res_mgt,
> +					  u16 func_id, u16 vector_id,
> +					  bool en_msix)
> +{

[ ... ]

> +	if (!en_msix) {
> +		nbl_hw_set_mailbox_irq(res_mgt->hw_mgt, func_id, false, 0);
> +		nbl_hw_flush_writes(res_mgt->hw_mgt);
> +		return 0;
> +	}

[ ... ]

> +	gvec = func_res->interrupts[vector_id];
> +	nbl_hw_set_mailbox_irq(res_mgt->hw_mgt, func_id, en_msix, gvec);
> +	nbl_hw_flush_writes(res_mgt->hw_mgt);
> +
> +	return 0;
> +}

[Severity: Low]
This isn't a bug, but are both flushes needed here?

nbl_hw_set_mailbox_irq() already ends with nbl_hw_flush_writes(hw_mgt),
and __nbl_res_intr_set_mailbox_irq() is its only caller. On both the
disable and the enable path, the caller calls nbl_hw_flush_writes() again
right after the helper returns. So every mailbox IRQ toggle reads
NBL_HW_DUMMY_REG twice in a row, and the second read has no writes left
to order.

Nothing in the code says whether the helper or the caller owns the flush.
The same pattern is still there at the end of the series, where this is
reached from nbl_dev_enable_mailbox_irq(), nbl_dev_disable_mailbox_irq(),
the destroy and reconfigure teardown, and the sibling-PF set_mailbox_irq
RPC responder.

Could one of the two flushes be dropped, either in the helper or in
__nbl_res_intr_set_mailbox_irq()?

[ ... ]

> @@ -0,0 +1,860 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2026 Nebula Matrix Limited.
> + */
> +#include <linux/device.h>
> +#include <linux/delay.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/bitfield.h>
> +#include "nbl_interrupt.h"
> +
> +#define NBL_MSIX_DMA_SYNC_MIN_US	1000 /* us */
> +#define NBL_MSIX_DMA_SYNC_MAX_US	1200 /* us */
> +
> +/*
> + * Bounded best-effort wait for in-flight pcompleter fetches of a MSI-X
> + * map table after that entry's VALID bit has been cleared and flushed.
> + *
> + * The chip exposes no idle/completion status for those fetches, so the
> + * only ordering available is: clear VALID -> flush_write() -> wait.  The
> + * window is sized well above the tables' worst-case fetch/response
> + * latency; it is not a guarantee, so it is never what makes coherent
> + * memory freeable.  A per-function destroy only returns the global
> + * vector ids to the pool and leaves the table allocated for the
> + * function's lifetime (see
> + * __nbl_res_intr_complete_destroy_msix_map()); what the window does
> + * protect is the vector set a reconfiguration hands to another function.
> + *
> + * Those are bus-master reads tagged with the control PF's BDF, so
> + * pci_clear_master() is the only other lever.  A table that was ever
> + * armed is freed in nbl_intr_mgt_stop(), which nbl_remove() reaches
> + * through nbl_core_remove() after clearing bus mastering: the device
> + * cannot start a new fetch and this window covers the ones already in
> + * flight.  The only other free is the error path of
> + * nbl_res_intr_cfg_msix_map(), and that one drops a table it has just
> + * allocated and never armed, so no fetch can target it.
> + */
> +static void nbl_intr_quiesce_wait(void)
> +{
> +	usleep_range(NBL_MSIX_DMA_SYNC_MIN_US, NBL_MSIX_DMA_SYNC_MAX_US);
> +}
> +
> +/*
> + * Release global vector IDs back to intr_net_bmap / intr_other_bmap.
> + * Caller must hold intr_mgt->lock, passing the intr_mgt it locked:
> + * nbl_intr_mgt_stop() clears res_mgt->intr_mgt while a caller may
> + * already be blocked on that mutex, so it must not be re-read here.
> + */
> +static void nbl_intr_release_bitmap(struct nbl_interrupt_mgt *intr_mgt,
> +				    struct nbl_resource_mgt *res_mgt,
> +				    u16 *vec_buf, u16 cnt)
> +{
> +	u16 bit;
> +	u16 i;
> +
> +	lockdep_assert_held(&intr_mgt->lock);
> +
> +	if (!vec_buf || cnt == 0)
> +		return;
> +
> +	for (i = 0; i < cnt; i++) {
> +		u16 intr_index = vec_buf[i];
> +
> +		if (intr_index >= NBL_NET_INTR_BASE) {
> +			bit = intr_index - NBL_NET_INTR_BASE;
> +			if (bit < NBL_MAX_NET_INTERRUPT)
> +				clear_bit(bit, intr_mgt->intr_net_bmap);
> +			else
> +				dev_warn(res_mgt->common->dev,
> +					 "invalid net intr index %u\n",
> +					 intr_index);
> +		} else {
> +			if (intr_index < NBL_MAX_OTHER_INTERRUPT)
> +				clear_bit(intr_index,
> +					  intr_mgt->intr_other_bmap);
> +			else
> +				dev_warn(res_mgt->common->dev,
> +					 "invalid other intr index %u\n",
> +					 intr_index);
> +		}
> +	}
> +}
> +
> +/*
> + * Internal (unlocked) mailbox IRQ bind.  Caller must hold
> + * intr_mgt->lock, passing the intr_mgt it locked (see
> + * nbl_intr_release_bitmap()).
> + *
> + * The disable path deliberately carries no state check: the teardown
> + * sequence uses it to disarm routing while func_res->state is still
> + * CONFIGURED, and it stays harmless after nbl_intr_mgt_stop() because
> + * the hardware op ignores gvec when en_msix=false.  Only the enable
> + * path is gated by the stopping latch and the per-function state.
> + */
> +static int __nbl_res_intr_set_mailbox_irq(struct nbl_interrupt_mgt *intr_mgt,
> +					  struct nbl_resource_mgt *res_mgt,
> +					  u16 func_id, u16 vector_id,
> +					  bool en_msix)
> +{
> +	struct nbl_common_info *common = res_mgt->common;
> +	struct device *dev = common->dev;
> +	struct nbl_func_interrupt_resource_mng *func_res;
> +	u16 gvec;
> +
> +	lockdep_assert_held(&intr_mgt->lock);
> +
> +	/*
> +	 * func_intr_res[] is indexed by the raw hardware function id; this
> +	 * bound check is the only guard on this path, so it is what keeps
> +	 * VF ids out.  Whether the PF is present on this board is not
> +	 * checked here: callers pass either common->mgt_pf or an id that
> +	 * nbl_res_intr_cfg_msix_map() has validated.
> +	 */
> +	if (func_id >= NBL_MAX_PF) {
> +		dev_err(dev, "func_id %u out of range\n", func_id);
> +		return -EINVAL;
> +	}
> +
> +	if (!en_msix) {
> +		nbl_hw_set_mailbox_irq(res_mgt->hw_mgt, func_id, false, 0);
> +		nbl_hw_flush_writes(res_mgt->hw_mgt);
> +		return 0;
> +	}
> +
> +	/*
> +	 * Enable path: the map must be live and not under teardown,
> +	 * otherwise routing would point at a vector that the complete
> +	 * phase is about to release and never re-disables.
> +	 */
> +	if (intr_mgt->stopping)
> +		return -ESHUTDOWN;
> +
> +	func_res = &intr_mgt->func_intr_res[func_id];
> +	if (func_res->state != NBL_INTR_FUNC_CONFIGURED) {
> +		dev_err(dev, "func %u MSIX map not configured (state %u)\n",
> +			func_id, func_res->state);
> +		return -ENODEV;
> +	}
> +
> +	if (vector_id >= func_res->num_interrupts) {
> +		dev_err(dev, "vector_id %u out of range (max %u)\n",
> +			vector_id, func_res->num_interrupts - 1);
> +		return -EINVAL;
> +	}
> +
> +	gvec = func_res->interrupts[vector_id];
> +	nbl_hw_set_mailbox_irq(res_mgt->hw_mgt, func_id, en_msix, gvec);
> +	nbl_hw_flush_writes(res_mgt->hw_mgt);
> +
> +	return 0;
> +}
> +
> +/*
> + * Internal (unlocked) MSI-X map teardown prepare phase: only hardware
> + * register operations. The DMA address is retained and only the VALID
> + * bit is cleared; zeroing the address (Stage 2) is deferred to the
> + * complete phase after the hardware-DMA quiesce window.
> + *
> + * Caller must hold intr_mgt->lock.
> + */
> +static int
> +__nbl_res_intr_prepare_destroy_msix_map(struct nbl_interrupt_mgt *intr_mgt,
> +					struct nbl_resource_mgt *res_mgt,
> +					u16 func)
> +{
> +	struct nbl_func_interrupt_resource_mng *func_res;
> +	u16 *interrupts;
> +	u16 intr_num, i;
> +	int ret;
> +
> +	lockdep_assert_held(&intr_mgt->lock);
> +
> +	if (func >= NBL_MAX_PF) {
> +		dev_err(res_mgt->common->dev, "Invalid func_id %u\n", func);
> +		return -EINVAL;
> +	}
> +
> +	func_res = &intr_mgt->func_intr_res[func];
> +	if (func_res->state != NBL_INTR_FUNC_CONFIGURED)
> +		return 0;
> +
> +	interrupts = func_res->interrupts;
> +	intr_num = func_res->num_interrupts;
> +
> +	/* Step 0: disable mailbox IRQ routing before tearing down map */
> +	ret = __nbl_res_intr_set_mailbox_irq(intr_mgt, res_mgt, func, 0, false);
> +	if (ret) {
> +		dev_err(res_mgt->common->dev,
> +			"disable mailbox irq failed, func=%u ret=%d\n",
> +			func, ret);
> +		return ret;
> +	}
> +
> +	/* Step 1: invalidate each MSIX info entry in hardware first */
> +	for (i = 0; i < intr_num; i++) {
> +		nbl_hw_cfg_msix_info(res_mgt->hw_mgt, func, false,
> +				     interrupts[i], 0, 0, 0, false);
> +	}
> +	nbl_hw_flush_writes(res_mgt->hw_mgt);
> +
> +	/*
> +	 * Stage 1: retain the DMA address, only clear the VALID bit.
> +	 * Stage 2 runs after the quiesce window in the complete phase.
> +	 */
> +	nbl_hw_cfg_msix_map(res_mgt->hw_mgt, func, false,
> +			    func_res->msix_map_table.dma, 0, 0, 0);
> +	nbl_hw_flush_writes(res_mgt->hw_mgt);
> +
> +	func_res->state = NBL_INTR_FUNC_DESTROYING;
> +
> +	return 0;
> +}
> +
> +/*
> + * __nbl_res_intr_complete_destroy_msix_map - finish hardware teardown and
> + * release vector bitmap and interrupt buffer after the hardware quiesce
> + * window has elapsed.  The coherent map table is deliberately kept (see
> + * below) and released only by nbl_intr_mgt_stop().
> + *
> + * Caller must hold intr_mgt->lock.
> + */
> +static int
> +__nbl_res_intr_complete_destroy_msix_map(struct nbl_interrupt_mgt *intr_mgt,
> +					 struct nbl_resource_mgt *res_mgt,
> +					 u16 func_id)
> +{
> +	struct nbl_func_interrupt_resource_mng *func_res;
> +	struct device *dev = res_mgt->common->dev;
> +	u16 *interrupts;
> +	u16 intr_num;
> +
> +	lockdep_assert_held(&intr_mgt->lock);
> +
> +	if (func_id >= NBL_MAX_PF) {
> +		dev_err(dev, "Invalid func_id %u\n", func_id);
> +		return -EINVAL;
> +	}
> +
> +	func_res = &intr_mgt->func_intr_res[func_id];
> +	if (func_res->state != NBL_INTR_FUNC_DESTROYING)
> +		return 0;
> +
> +	/*
> +	 * Stage 2: the quiesce window has elapsed, it is now safe to
> +	 * zero the DMA base address in the hardware map register.
> +	 */
> +	nbl_hw_cfg_msix_map(res_mgt->hw_mgt, func_id, false, 0, 0, 0, 0);
> +	nbl_hw_flush_writes(res_mgt->hw_mgt);
> +
> +	interrupts = func_res->interrupts;
> +	intr_num = func_res->num_interrupts;
> +
> +	if (interrupts) {
> +		nbl_intr_release_bitmap(intr_mgt, res_mgt, interrupts,
> +					intr_num);
> +		kfree(interrupts);
> +	}
> +
> +	/*
> +	 * The coherent table is kept, not freed here.
> +	 *
> +	 * A sibling PF can reach this teardown at runtime while the control
> +	 * PF stays bus master.  The pcompleter fetches the table with the
> +	 * control PF's BDF, and the quiesce window above is best-effort -
> +	 * the chip reports no fetch completion - so freeing here would let
> +	 * a late fetch read reused memory.  Keeping the table for the
> +	 * function's lifetime removes that exposure, and a later
> +	 * configuration of the same function reuses the buffer instead of
> +	 * allocating a new one.  nbl_intr_mgt_stop() frees every table,
> +	 * after the last window has passed and with bus mastering already
> +	 * off.
> +	 */
> +
> +	func_res->interrupts = NULL;
> +	func_res->num_interrupts = 0;
> +	func_res->num_net_interrupts = 0;
> +	func_res->state = NBL_INTR_FUNC_IDLE;
> +
> +	return 0;
> +}
> +
> +/*
> + * Internal (unlocked) MSI-X map teardown.  Caller must hold
> + * intr_mgt->lock for the whole sequence, including the hardware-DMA
> + * quiesce window: dropping the lock would let a concurrent caller (or
> + * nbl_intr_mgt_stop()) install/free state against this teardown.
> + *
> + * This is used for the single function synchronous destroy path.
> + */
> +static int __nbl_res_intr_destroy_msix_map(struct nbl_interrupt_mgt *intr_mgt,
> +					   struct nbl_resource_mgt *res_mgt,
> +					   u16 func_id)
> +{
> +	int ret;
> +
> +	lockdep_assert_held(&intr_mgt->lock);
> +
> +	if (intr_mgt->stopping)
> +		return -ESHUTDOWN;
> +
> +	ret = __nbl_res_intr_prepare_destroy_msix_map(intr_mgt, res_mgt,
> +						      func_id);
> +	if (ret)
> +		return ret;
> +	/*
> +	 * prepare() only transitions CONFIGURED functions; an IDLE func
> +	 * has nothing to wait for or complete.
> +	 */
> +	if (intr_mgt->func_intr_res[func_id].state !=
> +	    NBL_INTR_FUNC_DESTROYING)
> +		return 0;
> +
> +	nbl_intr_quiesce_wait();
> +
> +	return __nbl_res_intr_complete_destroy_msix_map(intr_mgt, res_mgt,
> +							func_id);
> +}
> +
> +int nbl_res_intr_destroy_msix_map(struct nbl_resource_mgt *res_mgt,
> +				  u16 func_id)
> +{
> +	struct nbl_interrupt_mgt *intr_mgt = res_mgt->intr_mgt;
> +	int ret;
> +
> +	if (!intr_mgt)
> +		return -EINVAL;
> +
> +	mutex_lock(&intr_mgt->lock);
> +	ret = __nbl_res_intr_destroy_msix_map(intr_mgt, res_mgt, func_id);
> +	mutex_unlock(&intr_mgt->lock);
> +
> +	return ret;
> +}
> +
> +/**
> + * nbl_res_intr_cfg_msix_map - allocate & program MSI-X mapping table
> + * @res_mgt: resource management instance
> + * @func_id: target function identifier
> + * @num_net_msix: required net data interrupt vectors
> + * @num_others_msix: required control interrupt vectors
> + * @net_msix_mask_en: enable mask for net interrupt entries
> + *
> + * Allocate interrupt vectors; MSIX coherent DMA table is allocated once
> + * per function on first configuration, entries are rewritten while the
> + * map is invalidated on subsequent reconfigurations. No free/realloc of
> + * DMA table on vector count changes. This removes the DMA table
> + * free/realloc cycle. On reconfiguration the map VALID bit is cleared
> + * and the hardware-DMA quiesce window is observed (lock held) before old
> + * vectors are recycled and the table is rewritten.
> + *
> + * Reconfiguration transiently needs room for the whole new vector set on
> + * top of the old one, because the old set is only released after the new
> + * allocation has succeeded (a failed reconfiguration must leave the old
> + * configuration intact).  The bitmap pools are therefore sized for peak,
> + * not maximum, concurrent use: a reconfigure of the same or a smaller
> + * size still fails with -EAGAIN when the pool is nearly exhausted.  The
> + * expected use is one non-net vector per PF, far below
> + * NBL_MAX_OTHER_INTERRUPT.
> + *
> + * Serialization: this function takes intr_mgt->lock internally to
> + * protect the global vector bitmaps and per-function state against
> + * concurrent callers.
> + *
> + * Return: 0 on success, negative errno on failure
> + */
> +int nbl_res_intr_cfg_msix_map(struct nbl_resource_mgt *res_mgt,
> +			      u16 func_id, u16 num_net_msix,
> +			      u16 num_others_msix,
> +			      bool net_msix_mask_en)
> +{
> +	struct nbl_interrupt_mgt *intr_mgt = res_mgt->intr_mgt;
> +	struct nbl_common_info *common = res_mgt->common;
> +	struct nbl_msix_map_table *official_tbl;
> +	struct nbl_msix_map *msix_map_entries;
> +	struct device *dev = common->dev;
> +	u16 requested, intr_index;
> +	u8 bus, devid, function;
> +	bool entry_masked = false;
> +	u16 *tmp_interrupts = NULL;
> +	u16 allocated_cnt = 0;
> +	u16 *old_interrupts;
> +	u16 old_num;
> +	bool had_config;
> +	bool tbl_alloc = false;
> +	int ret = 0;
> +	u16 gvec;
> +	u16 i, j;
> +
> +	if (!intr_mgt)
> +		return -EINVAL;
> +
> +	if (!common->has_ctrl)
> +		return -EINVAL;
> +
> +	if (func_id >= NBL_MAX_PF) {
> +		dev_err(dev, "Invalid func_id %u\n", func_id);
> +		return -EINVAL;
> +	}
> +
> +	if (num_net_msix == 0 && num_others_msix == 0) {
> +		dev_err(dev, "MSI-X vector count cannot both be zero\n");
> +		return -EINVAL;
> +	}
> +
> +	if (num_net_msix > NBL_MSIX_MAP_TABLE_MAX_ENTRIES ||
> +	    num_others_msix > NBL_MSIX_MAP_TABLE_MAX_ENTRIES) {
> +		dev_err(dev, "MSI-X count out of limit: net=%u, others=%u\n",
> +			num_net_msix, num_others_msix);
> +		return -EINVAL;
> +	}
> +
> +	if (check_add_overflow(num_net_msix, num_others_msix, &requested) ||
> +	    requested > NBL_MSIX_MAP_TABLE_MAX_ENTRIES) {
> +		dev_err(dev, "Total MSI-X vectors %u exceeds maximum %u\n",
> +			requested, NBL_MSIX_MAP_TABLE_MAX_ENTRIES);
> +		return -EINVAL;
> +	}
> +
> +	ret = nbl_res_func_id_to_bdf(res_mgt, func_id, &bus, &devid, &function);
> +	if (ret) {
> +		if (ret == -EOPNOTSUPP)
> +			dev_err(dev,
> +				"MSI-X mapping: func_id=%u is not a PF present on this board\n",
> +				func_id);
> +		return ret;
> +	}
> +
> +	mutex_lock(&intr_mgt->lock);
> +	official_tbl = &intr_mgt->func_intr_res[func_id].msix_map_table;
> +
> +	/* Reject new configs once global teardown has started */
> +	if (intr_mgt->stopping) {
> +		ret = -ESHUTDOWN;
> +		goto out_unlock;
> +	}
> +
> +	had_config = intr_mgt->func_intr_res[func_id].state ==
> +		     NBL_INTR_FUNC_CONFIGURED;
> +
> +	/*
> +	 * Phase1: allocate global vector array first.
> +	 * Allocate the fixed-size MSIX DMA table only ONCE for this function.
> +	 */
> +	tmp_interrupts = kcalloc(requested, sizeof(*tmp_interrupts),
> +				 GFP_KERNEL);
> +	if (!tmp_interrupts) {
> +		ret = -ENOMEM;
> +		goto out_unlock;
> +	}
> +	/* Allocate MSIX DMA table once per function */
> +	if (!official_tbl->base_addr) {
> +		official_tbl->size =
> +			sizeof(struct nbl_msix_map) *
> +			NBL_MSIX_MAP_TABLE_MAX_ENTRIES;
> +		official_tbl->base_addr = dma_alloc_coherent(dev,
> +							     official_tbl->size,
> +							     &official_tbl->dma,
> +							     GFP_KERNEL);
> +		if (!official_tbl->base_addr) {
> +			dev_err(dev, "Failed to allocate DMA memory for MSIX table\n");
> +			ret = -ENOMEM;
> +			goto release_vecs_unlock;
> +		}
> +		tbl_alloc = true;
> +	}
> +
> +	/* Allocate net interrupt vectors */
> +	for (i = 0; i < num_net_msix; i++) {
> +		intr_index = find_first_zero_bit(intr_mgt->intr_net_bmap,
> +						 NBL_MAX_NET_INTERRUPT);
> +		if (intr_index == NBL_MAX_NET_INTERRUPT) {
> +			dev_err(dev, "No free net interrupt vectors left\n");
> +			ret = -EAGAIN;
> +			goto release_vecs_unlock;
> +		}
> +		tmp_interrupts[i] = intr_index + NBL_NET_INTR_BASE;
> +		set_bit(intr_index, intr_mgt->intr_net_bmap);
> +		allocated_cnt++;
> +	}
> +
> +	/* Allocate other interrupt vectors */
> +	for (; i < requested; i++) {
> +		intr_index =
> +			find_first_zero_bit(intr_mgt->intr_other_bmap,
> +					    NBL_MAX_OTHER_INTERRUPT);
> +		if (intr_index == NBL_MAX_OTHER_INTERRUPT) {
> +			dev_err(dev, "No free control interrupt vectors left\n");
> +			ret = -EAGAIN;
> +			goto release_vecs_unlock;
> +		}
> +		tmp_interrupts[i] = intr_index;
> +		set_bit(intr_index, intr_mgt->intr_other_bmap);
> +		allocated_cnt++;
> +	}
> +
> +	/*
> +	 * Phase2: quiesce the old hardware MSIX config before touching
> +	 * the live DMA table. Same sequence as destroy:
> +	 *   disable mailbox routing -> invalidate per-vector INFO ->
> +	 *   clear map VALID -> flush -> wait for in-flight table fetches.
> +	 * The lock stays held across the wait, so no concurrent caller
> +	 * can program the quiesced function. Only then are old vectors
> +	 * recycled.
> +	 * NOTE: NO DMA table free here.
> +	 */
> +	if (had_config) {
> +		old_interrupts =
> +			intr_mgt->func_intr_res[func_id].interrupts;
> +		old_num = intr_mgt->func_intr_res[func_id].num_interrupts;
> +
> +		ret = __nbl_res_intr_set_mailbox_irq(intr_mgt, res_mgt, func_id,
> +						     0, false);
> +		if (ret) {
> +			dev_err(dev, "%s: disable old mailbox irq failed, keep old config\n",
> +				__func__);
> +			goto release_vecs_unlock;
> +		}
> +		for (j = 0; j < old_num; j++) {
> +			nbl_hw_cfg_msix_info(res_mgt->hw_mgt, func_id,
> +					     false, old_interrupts[j],
> +					     0, 0, 0, false);
> +		}
> +		nbl_hw_cfg_msix_map(res_mgt->hw_mgt, func_id,
> +				    false, official_tbl->dma, 0, 0, 0);
> +		nbl_hw_flush_writes(res_mgt->hw_mgt);
> +
> +		nbl_intr_quiesce_wait();
> +
> +		nbl_intr_release_bitmap(intr_mgt, res_mgt, old_interrupts,
> +					old_num);
> +		kfree(old_interrupts);
> +		intr_mgt->func_intr_res[func_id].interrupts = NULL;
> +		intr_mgt->func_intr_res[func_id].num_interrupts = 0;
> +		intr_mgt->func_intr_res[func_id].num_net_interrupts = 0;
> +	}
> +
> +	/* Swap new vector array into func state */
> +	intr_mgt->func_intr_res[func_id].interrupts = tmp_interrupts;
> +	intr_mgt->func_intr_res[func_id].num_interrupts = requested;
> +	intr_mgt->func_intr_res[func_id].num_net_interrupts = num_net_msix;
> +	tmp_interrupts = NULL;
> +
> +	/*
> +	 * The table is rewritten in place while the map is invalid, so the
> +	 * device cannot observe a torn old/new mix.  No invalidate or
> +	 * quiesce window is needed first on either path: nbl_intr_setup_mgt()
> +	 * scrubbed every entry at init, a completed destroy leaves VALID
> +	 * clear, a failed configuration returns before arming anything, and
> +	 * the reconfiguration branch above has just cleared it.
> +	 *
> +	 * Only entries beyond requested count need explicit zeroing.
> +	 */
> +	msix_map_entries = official_tbl->base_addr;
> +	memset(msix_map_entries + requested, 0,
> +	       (NBL_MSIX_MAP_TABLE_MAX_ENTRIES - requested) *
> +	       sizeof(*msix_map_entries));
> +
> +	for (i = 0; i < requested; i++) {
> +		gvec = intr_mgt->func_intr_res[func_id].interrupts[i];
> +		msix_map_entries[i].data =
> +			cpu_to_le16(FIELD_PREP(NBL_MSIX_MAP_VALID_MASK, 1) |
> +				    FIELD_PREP(NBL_MSIX_MAP_INDEX_MASK,
> +					       gvec));
> +	}
> +
> +	/* Ensure coherent table writes are visible before HW fetch/enable */
> +	dma_wmb();
> +
> +	/* Enable per-vector INFO entries after the table is published */
> +	for (i = 0; i < requested; i++) {
> +		gvec = intr_mgt->func_intr_res[func_id].interrupts[i];
> +		entry_masked = (i < num_net_msix && net_msix_mask_en);
> +		nbl_hw_cfg_msix_info(res_mgt->hw_mgt, func_id, true,
> +				     gvec, bus, devid, function,
> +				     entry_masked);
> +	}
> +	nbl_hw_flush_writes(res_mgt->hw_mgt);
> +
> +	/*
> +	 * Point the map at the table last and set VALID.
> +	 *
> +	 * cfg_msix_map uses the control PF's own BDF (common->hw_bus etc.),
> +	 * not the target function's BDF.  This BDF tags the pcompler DMA
> +	 * read of the MSI-X map table as originating from the control PF.
> +	 * The target function's BDF (bus/devid/function from
> +	 * nbl_res_func_id_to_bdf) is used only in cfg_msix_info for the
> +	 * host_msix_ctrl table entry BDF filtering.
> +	 */
> +	nbl_hw_cfg_msix_map(res_mgt->hw_mgt, func_id, true,
> +			    official_tbl->dma, common->hw_bus,
> +			    common->devid, common->function);
> +	nbl_hw_flush_writes(res_mgt->hw_mgt);
> +
> +	intr_mgt->func_intr_res[func_id].state = NBL_INTR_FUNC_CONFIGURED;
> +	mutex_unlock(&intr_mgt->lock);
> +	return 0;
> +
> +release_vecs_unlock:
> +	nbl_intr_release_bitmap(intr_mgt, res_mgt, tmp_interrupts,
> +				allocated_cnt);
> +	kfree(tmp_interrupts);
> +	/*
> +	 * Release the DMA table only if this call allocated it.  A table
> +	 * left behind by a completed destroy must survive a failed
> +	 * reconfigure: it was kept on purpose, because a late pcompleter
> +	 * fetch may still read it, so freeing it here would hand that
> +	 * fetch recycled memory while the control PF is still bus master.
> +	 */
> +	if (tbl_alloc) {
> +		dma_free_coherent(dev, official_tbl->size,
> +				  official_tbl->base_addr,
> +				  official_tbl->dma);
> +		official_tbl->base_addr = NULL;
> +		official_tbl->dma = 0;
> +		official_tbl->size = 0;
> +	}
> +out_unlock:
> +	mutex_unlock(&intr_mgt->lock);
> +	return ret;
> +}
> +
> +/**
> + * nbl_res_intr_set_mailbox_irq - bind mailbox IRQ to specified vector
> + * @res_mgt: resource management instance
> + * @func_id: target function identifier
> + * @vector_id: index inside local interrupt array
> + * @en_msix: enable/disable mailbox interrupt
> + *
> + * Serialization: takes intr_mgt->lock internally and passes the
> + * pointer it read (before taking the lock) down to the helpers, which
> + * must not re-read res_mgt->intr_mgt: nbl_intr_mgt_stop() clears that
> + * pointer while a caller may already be blocked on this mutex.
> + *
> + * Return: 0 on success, negative errno on parameter or state check
> + * failure.  The hardware op is void and cannot report failure.
> + */
> +int nbl_res_intr_set_mailbox_irq(struct nbl_resource_mgt *res_mgt,
> +				 u16 func_id, u16 vector_id,
> +				 bool en_msix)
> +{
> +	struct nbl_interrupt_mgt *intr_mgt = res_mgt->intr_mgt;
> +	struct nbl_common_info *common = res_mgt->common;
> +	int ret;
> +
> +	if (!intr_mgt)
> +		return -EINVAL;
> +
> +	if (!common->has_ctrl)
> +		return -EINVAL;
> +
> +	mutex_lock(&intr_mgt->lock);
> +	ret = __nbl_res_intr_set_mailbox_irq(intr_mgt, res_mgt, func_id,
> +					     vector_id, en_msix);
> +	mutex_unlock(&intr_mgt->lock);
> +
> +	return ret;
> +}
> +
> +/*
> + * Reset the software state and invalidate every function's hardware MSI-X
> + * map entry once.  The chip-internal tables (FUNCTION_MSIX_MAP,
> + * PADPT_HOST_MSIX_INFO, HOST_MSIX_FID_TABLE) can survive a kexec or a
> + * forced unload without FLR and there is no .shutdown callback to scrub
> + * them.  Only FUNCTION_MSIX_MAP is scrubbed here: it is indexed by
> + * func_id (NBL_PCOMPLETER_FUNCTION_MSIX_MAP()), and this driver rejects
> + * any func_id >= NBL_MAX_PF, so the NBL_MAX_PF (8) entries are every
> + * entry a previous instance of this driver can have left VALID.  The
> + * function field inside an entry (NBL_FUNCTION_MSIX_MAP_FUNCTION_MASK)
> + * is the BDF tag its fetch carries, not the entry index: it holds the
> + * control PF's function in every entry, so it says nothing about which
> + * entries are in use.  The 10-bit FID mask belongs to
> + * HOST_MSIX_FID_TABLE, a separate table indexed by FID.  One register
> + * write each, after which the pcompleter can no longer fetch a stale
> + * table that points into memory this kernel may have reallocated.  The
> + * INFO/FID tables are indexed by global vector id and are not cleared;

[Severity: Medium]
Is it safe to leave PADPT_HOST_MSIX_INFO and
PCOMPLETER_HOST_MSIX_FID_TABLE untouched at probe?

The comment above nbl_intr_setup_mgt() says all three chip tables
survive a kexec or a forced unload without FLR, and there is no
.shutdown callback to clear them. Only the NBL_MAX_PF
FUNCTION_MSIX_MAP entries are scrubbed, so any INFO/FID entries the
previous kernel armed are still VALID when this driver takes over.

The comment then says a map entry is always invalidated before it is
armed. That holds for FUNCTION_MSIX_MAP, but not for the per-vector
INFO/FID entries. On the first nbl_res_intr_cfg_msix_map() call for a
function, had_config is false, so the teardown loop is skipped and
nbl_hw_cfg_msix_info(..., true, gvec, ...) is called directly. That
rewrites PADPT_HOST_MSIX_INFO(gvec) while
PCOMPLETER_HOST_MSIX_FID_TABLE(gvec) may still have VLD set from the
old kernel. nbl_hw_cfg_msix_info() itself documents the opposite
rule: clear FID VLD first on teardown, then write INFO before FID on
enable.

The new kernel's vector assignment also does not have to match the
old one. Suppose this kernel hands PF1 a gvec that the previous kernel
had bound to PF0. The INFO entry is then rewritten with PF1's BDF
while the FID entry still names PF0 with VLD set, until the FID write
lands. Any stale gvec that is never reallocated stays VALID in both
tables for the life of the driver.

Would it make sense to clear the INFO and FID entries for the whole
vector space in nbl_intr_setup_mgt(), FID first, next to the map
scrub? Or does the hardware make stale INFO/FID entries harmless once
the map entry is invalid? If so, could the comment say that instead
of claiming every entry is invalidated before it is armed?

> + * instead a map entry is always invalidated by
> + * nbl_res_intr_cfg_msix_map() and by the teardown paths before it is
> + * armed for a new configuration.
> + *
> + * No sibling PF is live at this point: the device links make them probe
> + * only after this PF and remove before it, so clearing all NBL_MAX_PF
> + * entries cannot disturb a running function.
> + */
> +static struct nbl_interrupt_mgt *
> +nbl_intr_setup_mgt(struct nbl_resource_mgt *res_mgt)
> +{
> +	struct device *dev = res_mgt->common->dev;
> +	struct nbl_interrupt_mgt *intr_mgt;
> +	u16 func_id;
> +	int err;
> +
> +	intr_mgt = devm_kzalloc(dev, sizeof(*intr_mgt), GFP_KERNEL);
> +	if (!intr_mgt)
> +		return ERR_PTR(-ENOMEM);
> +
> +	err = devm_mutex_init(dev, &intr_mgt->lock);
> +	if (err)
> +		return ERR_PTR(err);
> +
> +	intr_mgt->stopping = false;
> +	bitmap_zero(intr_mgt->intr_net_bmap, NBL_MAX_NET_INTERRUPT);
> +	bitmap_zero(intr_mgt->intr_other_bmap, NBL_MAX_OTHER_INTERRUPT);
> +
> +	/*
> +	 * Invalidate any map entry left VALID by a previous kernel.  One
> +	 * flush plus one quiesce window covers the outstanding table
> +	 * fetches, same as the teardown paths do.
> +	 *
> +	 * This is the scrub that makes it safe to enable bus mastering:
> +	 * nbl_probe() calls it with bus mastering still clear, so no new
> +	 * fetch can start while these entries are still VALID.  That
> +	 * holds for an orderly kexec, which clears bus mastering in
> +	 * device_shutdown(); a crash kernel can enter with it enabled,
> +	 * but then the tables are still the ones the crashed kernel
> +	 * allocated, since the dump kernel runs in the crashkernel
> +	 * reservation.
> +	 */
> +	for (func_id = 0; func_id < NBL_MAX_PF; func_id++)
> +		nbl_hw_cfg_msix_map(res_mgt->hw_mgt, func_id,
> +				    false, 0, 0, 0, 0);
> +	nbl_hw_flush_writes(res_mgt->hw_mgt);
> +	nbl_intr_quiesce_wait();
> +
> +	return intr_mgt;
> +}
> +
> +int nbl_intr_mgt_start(struct nbl_resource_mgt *res_mgt)
> +{
> +	struct nbl_interrupt_mgt *intr_mgt;
> +	int ret;
> +
> +	intr_mgt = nbl_intr_setup_mgt(res_mgt);
> +	if (IS_ERR(intr_mgt)) {
> +		ret = PTR_ERR(intr_mgt);
> +		return ret;
> +	}
> +
> +	res_mgt->intr_mgt = intr_mgt;
> +	return 0;
> +}
> +
> +/*
> + * nbl_intr_mgt_stop - global control-PF interrupt teardown
> + *
> + * Phase 1 sets the stopping latch and invalidates every configured
> + * function's hardware map entry while holding the lock.  The lock is
> + * dropped for the global quiesce window, so a caller that races the
> + * window is rejected by the latch (checked under the lock), not by the
> + * lock being held.
> + *
> + * The latch is what rejects a caller that raced the window; it is not
> + * what makes the manager safe to touch.  No caller is in flight here by
> + * construction: nbl_remove() clears bus mastering and stops the device
> + * before reaching this point, and every sibling PF - the only remote
> + * source of these calls - is unbound first through its
> + * DL_FLAG_AUTOPROBE_CONSUMER device link.  A caller that did latch the
> + * pointer earlier and then gets in under the lock hits the latch
> + * instead:
> + *   - the config path, destroy_msix_map and the enable path of
> + *     nbl_res_intr_set_mailbox_irq() report -ESHUTDOWN.  The latch is
> + *     checked ahead of that path's per-function state check, so its
> + *     -ENODEV is only reachable while the manager is not stopping.
> + *   - the en_msix=false disable path consults neither and returns 0,
> + *     which is what lets teardown disarm routing after the latch is set.
> + * Once this returns res_mgt->intr_mgt is NULL and the public entry
> + * points report -EINVAL.
> + */
> +void nbl_intr_mgt_stop(struct nbl_resource_mgt *res_mgt)
> +{
> +	struct nbl_interrupt_mgt *intr_mgt = res_mgt->intr_mgt;
> +	struct nbl_msix_map_table *msix_tbl;
> +	u16 func_id;
> +	int ret;
> +
> +	if (!intr_mgt)
> +		return;
> +
> +	/*
> +	 * Phase 1: set the stopping latch and invalidate all hardware
> +	 * MSIX map entries.  A caller racing the quiesce window below is
> +	 * either still waiting for the lock, in which case it observes
> +	 * stopping == true at its next checkpoint once it is let in, or
> +	 * it already holds the lock, in which case this phase waits for
> +	 * it to finish.  The latch is never cleared.
> +	 *
> +	 * The en_msix=false mailbox path is exempt from the latch on
> +	 * purpose: this phase and the per-function teardown use it to
> +	 * disarm routing, and it only rewrites bits that are already
> +	 * clear by then.
> +	 */
> +	mutex_lock(&intr_mgt->lock);
> +	intr_mgt->stopping = true;
> +	for (func_id = 0; func_id < NBL_MAX_PF; func_id++) {
> +		if (intr_mgt->func_intr_res[func_id].state ==
> +		    NBL_INTR_FUNC_CONFIGURED) {
> +			dev_info(res_mgt->common->dev,
> +				 "intr_mgt_stop: preparing destroy map for func %u\n",
> +				 func_id);
> +			ret = __nbl_res_intr_prepare_destroy_msix_map(intr_mgt,
> +								      res_mgt,
> +								      func_id);
> +			if (ret)
> +				dev_warn(res_mgt->common->dev,
> +					 "intr_mgt_stop: prepare destroy map for func %u failed: %d\n",
> +					 func_id, ret);
> +		}
> +	}
> +	mutex_unlock(&intr_mgt->lock);
> +
> +	/*
> +	 * Global quiesce: wait for straggler DMA table reads after all
> +	 * MSIX map entries have been invalidated in hardware, before
> +	 * freeing coherent memory.  Best-effort only, see
> +	 * nbl_intr_quiesce_wait().
> +	 */
> +	nbl_intr_quiesce_wait();
> +
> +	/* Phase2: safely release MSIX coherent memory and intr resources */
> +	mutex_lock(&intr_mgt->lock);
> +	for (func_id = 0; func_id < NBL_MAX_PF; func_id++) {
> +		if (intr_mgt->func_intr_res[func_id].state ==
> +		    NBL_INTR_FUNC_DESTROYING) {
> +			ret = __nbl_res_intr_complete_destroy_msix_map(intr_mgt,
> +								       res_mgt,
> +								       func_id);
> +			if (ret)
> +				dev_warn(res_mgt->common->dev,
> +					 "intr_mgt_stop: complete destroy map for func %u failed: %d\n",
> +					 func_id, ret);
> +		}
> +	}
> +	/*
> +	 * Free every coherent MSI-X table.  The per-function destroy path
> +	 * keeps them alive on purpose (see
> +	 * __nbl_res_intr_complete_destroy_msix_map()), so this is the only
> +	 * place an armed table is released; the other free, in the error
> +	 * path of nbl_res_intr_cfg_msix_map(), drops a table that was never
> +	 * armed.  nbl_remove() has already cleared bus mastering, and the
> +	 * window above has elapsed, so no pcompleter fetch can still be in
> +	 * flight.
> +	 */
> +	for (func_id = 0; func_id < NBL_MAX_PF; func_id++) {
> +		msix_tbl = &intr_mgt->func_intr_res[func_id].msix_map_table;
> +		if (!msix_tbl->base_addr)
> +			continue;
> +		dma_free_coherent(res_mgt->common->dev, msix_tbl->size,
> +				  msix_tbl->base_addr, msix_tbl->dma);
> +		msix_tbl->base_addr = NULL;
> +		msix_tbl->dma = 0;
> +		msix_tbl->size = 0;
> +	}
> +
> +	/*
> +	 * Unpublish last.  Readers do not synchronize on intr_mgt->lock,
> +	 * so this only has to happen after every hardware access and
> +	 * every free above; a caller that latched the pointer earlier is
> +	 * rejected by the stopping latch.
> +	 */
> +	res_mgt->intr_mgt = NULL;
> +	mutex_unlock(&intr_mgt->lock);
> +}

[Severity: Low]
This isn't a bug, but the comment above nbl_intr_setup_mgt()
contradicts itself about how HOST_MSIX_FID_TABLE is indexed.

It first says the 10-bit FID mask belongs to HOST_MSIX_FID_TABLE, a
separate table indexed by FID. A few lines later the same comment says
the INFO/FID tables are indexed by global vector id and are not
cleared.

The code matches the second statement. nbl_hw_cfg_msix_info() writes
NBL_PCOMPLETER_HOST_MSIX_FID_TABLE(interrupt_id), so the table is
indexed by the global vector id. func_id is the value stored in the
NBL_PCOMPLETER_HOST_MSIX_FID_TABLE_FID_MASK field of each entry.

This is the comment someone auditing the kexec scrub will read to
decide which tables need clearing. Could the first sentence be
corrected to say that HOST_MSIX_FID_TABLE is indexed by global vector
id and stores the FID? The text is unchanged at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218010807.4605-1-illusion.wang%40nebula-matrix.com
