Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727724;
	b=2lT3dKjkGrxAnYVZxTiBTch7t/fGazHWjdlNXb6WzqXqCZUukvmyHA/9edV7TU6MEg+L
	 Iu+cVdwUfTzzRi2AyyCOl6wlPNRxX5Kq/oIX6BIYBLsQ3lbyMwfmAOwhgy9sqpBmnwOB1
	 Ru31gDFRvQGTv4fmIYxreArx52cQT5c0B0nvfNS2f46G4zrX4w4J9xzhrppbDsFDPfb4X
	 ZyZmcERyCl0WPZzv9Fvii6jLOVVlbPNbGDJWTY6eB3+O7s7nj3YaA0I+NBauvPLXVkZ68
	 pgv4oMiJrKCCjvHWpSzz1KHjWjuODs9HoDRiJ0gb6Vg+L1vwvR+ZhvzxPzHEbOZnm/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727724;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=k2Dq5a3ggMQdH0lVsEJ78iT2+OMMitAxyNKgcLdtmHc=;
	b=Jm5jMeGKNDFRVyWuciqRyK0H8e0aKJO1dOsttw5Ce5e7QCmjeFWo5DfTPLEQen5uPEci
	 D+V7zdAt7nGY2uzbzAFdA/pOCJxQLobF+5L7ol2jXxvfFW/HcdXCcdJFIldoEJyENHNXN
	 dopG6E5AQFAep/s2yxdM1FAVAK7rqqVQbjXEj+tCajb6XtvNamMrsxmmxsG7PzNPa/y2p
	 DF+paMj1bsVtXZUygaeZBJ8BCSGtuCsjstv0LTWWB4a3g8mk4sHcrOZ8MifbUntYLeqyd
	 WnLnLcktJe2R1yYI1oceXDdsc1A55N9o7kdSGe1PQUU+Nii2FYeSVs6WwT0AstqUQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh37Xsc4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BCD606A68A;
	Sun, 20 Dec 2026 00:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh37Xsc4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51691F000DE;
	Sun, 20 Dec 2026 00:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727723;
	bh=k2Dq5a3ggMQdH0lVsEJ78iT2+OMMitAxyNKgcLdtmHc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Yh37Xsc49wKE7sFY1+p9ow36OZ8/uBgBpY9oP+vWhm0mF2KOUBgWw6VvDUhqUb0pd
	 bexTDTZDtI1goxomgkA3UU19L5DhS4P0SpvieScDJ2ScoXQ1xewJTbc0/LABk4c1CB
	 vAMWZIy/KvHOB5tfr3yUSiqTtJ+Kyn8ZQbg0btz9mgONoir3MFTTEfHO7Fwd9C/UM8
	 BoFPF0QJ20VBQcdfl2RPLbgcqm+yWe+/VbVuzS5lENExUYyOsdEFNTS5yHNKCP6CDN
	 g9NtL/fPVhXGurH2cG03Q8tYRc3Ujtn8JN9o2Jmib3VtrIFn9GKdqRaIoJkH4mZI+B
	 w+3N/TvAgDMdw==
Subject: Re: [PATCH v36 net-next 2/8] net/nebula-matrix: add common resource
 implementation
From: netdev-bot+sashiko@kernel.org
To: illusion.wang@nebula-matrix.com
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 corbet@lwn.net, kuba@kernel.org, horms@kernel.org, linux-doc@vger.kernel.org,
 pabeni@redhat.com, vadim.fedorenko@linux.dev, lukas.bulwahn@redhat.com,
 edumazet@google.com, enelsonmoore@gmail.com, skhan@linuxfoundation.org,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:48:42 +0000
Message-ID: <179772772240.3147.12288352294411465374@kernel.org>
In-Reply-To: <20261218010807.4605-3-illusion.wang@nebula-matrix.com>
References: <20261218010807.4605-3-illusion.wang@nebula-matrix.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 4 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In nbl_res_wait_board_words() (nbl_resource_leonis.c),
  -EPROBE_DEFER is used as a timer for firmware readiness.
- [Medium] nbl_res_init_pf_num() validates one snapshot of k_pf_mask
  (words.pf_mask) and stores the result only as common->max_pf.
- [Medium] The readiness predicate nbl_res_board_words_ready() treats
  pf_mask == 0 as 'firmware has not programmed this yet', and the…
- [Medium] common->fw_words_settled is set in nbl_res_wait_board_words()
  (line 75) right after any failed nbl_res_board_words_ready() check.
- [Medium] nbl_hw_read_board_words() reads K_PF_MASK, TL_CFG_BUSDEV, DW6
  and DW3 as four separate MMIO reads.
- [Low] The new lookup helpers log every rejected request with plain
  dev_err(), which is not ratelimited: nbl_res_func_id_to_vsi_id() at…
- [Low] net/nebula-matrix: uninitialized words.board.rsv copied in
  nbl_res_start()

--

net/nebula-matrix: add common resource implementation

This adds the control PF resource layer for the nbl driver. It takes one
snapshot of the firmware board words (PF mask, DW3, DW6 and the captured
bus) with a bounded readiness poll, then builds read-only PF/BDF, Ethernet
and VSI tables from that snapshot, and probe returns -EPROBE_DEFER if the
words are still unprogrammed when the poll expires. It also adds
VSI/PF/Eth ID conversion helpers that later patches in the series use.

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> index f2e519f4b0d98..cea14ef599b75 100644
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c

[ ... ]

> @@ -298,6 +325,43 @@ void nbl_hw_cfg_mailbox_qinfo(struct nbl_hw_mgt *hw_mgt, u16 func_id,

[ ... ]

> +/*
> + * Read the firmware board words and the captured bus together, so the
> + * four values are sampled back-to-back rather than across the allocations
> + * and setup that separate them in the probe path.  They are still four
> + * independent reads - firmware can update between them - which is why
> + * nbl_res_board_words_ready() asks for a self-consistent set before any
> + * table is built from them.
> + */
> +void nbl_hw_read_board_words(struct nbl_hw_mgt *hw_mgt,
> +			     struct nbl_board_words *words)
> +{
> +	nbl_hw_get_host_pf_mask(hw_mgt, &words->pf_mask);
> +	nbl_hw_get_real_bus(hw_mgt, &words->hw_bus);
> +	nbl_hw_get_fw_eth_map(hw_mgt, &words->eth_bitmap);
> +	nbl_hw_get_board_info(hw_mgt, &words->board);
> +}

[Severity: Medium]
Does nbl_res_board_words_ready() check that the set is self-consistent with
respect to pf_mask? It only compares DW3 with DW6:

    hweight32(words->eth_bitmap) == words->board.eth_num

pf_mask is only compared with 0 and 0xffffffff. It is never compared with
eth_num.

Suppose a snapshot combines a PF mask that is non-zero but not yet final
with final DW3/DW6 values, or the other way round. The predicate accepts it
on the first poll.

nbl_res_init_pf_num() would then reject the mask as non-contiguous. If the
mask passes, nbl_res_ctrl_dev_setup_eth_info() fails instead:

    if (res_mgt->common->max_pf != eth_info->eth_num) {
        dev_err(dev, "Invalid PF-to-port topology: ...
        return -EINVAL;
    }

Wouldn't that fail the control PF permanently with -EINVAL inside the
reprogramming window the poll is meant to cover? The equivalent DW3/DW6
mismatch gets polled again.

The code can't tell whether firmware ever shows a non-zero, non-final mask,
so this depends on firmware behaviour.

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_resource_leonis.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_resource_leonis.c
> new file mode 100644
> index 0000000000000..a5b726ad26e5b
> --- /dev/null
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_resource_leonis.c
> @@ -0,0 +1,379 @@

[ ... ]

> +#define NBL_RES_FW_READY_POLLS		10
> +#define NBL_RES_FW_READY_POLL_US	10000
> +#define NBL_RES_FW_READY_TIMEOUT_MS \
> +	(NBL_RES_FW_READY_POLLS * NBL_RES_FW_READY_POLL_US / 1000)
> +
> +/*
> + * The board words are reprogrammed by firmware after cold boot, FLR and
> + * bus reset, so a control PF probed inside that window reads words that
> + * are not valid yet.  Wait for a self-consistent set instead of treating
> + * a zero word as an invalid configuration.
> + */
> +static bool nbl_res_board_words_ready(const struct nbl_board_words *words)
> +{
> +	return words->pf_mask != 0 && words->pf_mask != 0xffffffffU &&
> +	       words->board.eth_num != 0 && words->eth_bitmap != 0 &&
> +	       hweight32(words->eth_bitmap) == words->board.eth_num;
> +}

[Severity: Medium]
Does pf_mask == 0 really mean an unprogrammed register? The kernel-doc for
nbl_hw_get_host_pf_mask() in nbl_def_hw.h says:

    All-zero mask (0x00) means all 8 PFs enabled, which is
    unsupported by the driver.

The comment in nbl_res_init_pf_num() says the same. That function relies on
the pf_num != 1/2/4 check to reject such a mask.

With this predicate, a board that reports all PFs enabled fails all 11
polls. The timeout check in nbl_res_wait_board_words() then matches on
!words->pf_mask and returns -EPROBE_DEFER with the "board info unprogrammed"
warning.

So nbl_res_init_pf_num() never sees a zero mask, and its "only 1/2/4 PFs
supported" error can't be reached. The device is deferred again on every
retry, sleeps about 100ms each time, and fw_words_settled gets set as well.

This also seems to contradict the comment above the timeout check, which
says a snapshot that is present but invalid is not deferred. Is the
documented meaning of 0 wrong, or the predicate?

> +
> +static int nbl_res_wait_board_words(struct nbl_resource_mgt *res_mgt,
> +				    struct nbl_board_words *words)
> +{

[ ... ]

> +	for (i = 0; ; i++) {
> +		nbl_hw_read_board_words(hw_mgt, words);
> +		if (nbl_res_board_words_ready(words))
> +			return 0;
> +		/*
> +		 * A cold boot, FLR or bus reset clears both driver_status
> +		 * and the board words, while a kexec or an unload that
> +		 * never reached deinit leaves both behind.  So the first
> +		 * read not being usable is what tells the two apart: it
> +		 * proves a reset preceded this probe, and the asynchronous
> +		 * reclaim pass triggered by nbl_hw_clear_stale_status()
> +		 * therefore has nothing to reclaim.  Recorded for
> +		 * nbl_dev_setup_chan_qinfo(), which programs the per-PF
> +		 * routing such a pass would clear.
> +		 */
> +		common->fw_words_settled = true;

[Severity: Medium]
Does an unusable first read really prove that a reset came before this
probe?

The flag is set after any failed nbl_res_board_words_ready() check, not
only when a reset cleared the words. That includes a snapshot that is
present but inconsistent (hweight32(eth_bitmap) != eth_num) and any
transient bad read.

Later in the series, "net/nebula-matrix: add common/ctrl dev init/remove
operation" uses the flag in nbl_dev_setup_chan_qinfo():

    if (!common->fw_words_settled)
        nbl_hw_sync_fw_cleanup();
    ...
    if (ret == -EIO && !common->fw_words_settled)
        return -EPROBE_DEFER;

Suppose nbl_hw_init_leonis()->nbl_hw_clear_stale_status() started a reclaim
pass on a stale driver_status, and the first snapshot here happens to be
unusable. Wouldn't the driver then skip the wait that is meant to cover
that pass?

The pass could then wipe the QINFO routing that was just programmed. Probe
would fail permanently with -EIO, or the mailbox would be left dead if the
wipe lands after the read-back.

The conclusion rests on a hardware property (a reset clears both
driver_status and the board words, and nothing else makes the first read
unusable). The code doesn't check that property.

The flag is also wrong in the other, harmless direction. After a cold boot,
or on the retry after a deferral (the adapter is allocated fresh), it stays
clear even though a reset happened. That only costs an extra wait.

The commit message doesn't describe this heuristic. Could it be documented,
or based on a more direct signal?

> +		if (i == NBL_RES_FW_READY_POLLS)
> +			break;
> +		usleep_range(NBL_RES_FW_READY_POLL_US,
> +			     NBL_RES_FW_READY_POLL_US + 2000);
> +	}
> +
> +	/*
> +	 * Still absent: ask for a deferred probe instead of failing the
> +	 * control PF permanently.  Sibling PFs stay deferred on this PF's
> +	 * device link, so -EINVAL here would keep the whole chip unbound
> +	 * until someone rebinds function 0 by hand.
> +	 *
> +	 * A snapshot that is present but self-inconsistent is not deferred:
> +	 * the table builders below then report the topology error that
> +	 * actually describes it, rather than hiding a broken firmware
> +	 * image behind an endless deferral.
> +	 */
> +	if (!words->pf_mask || words->pf_mask == 0xffffffffU ||
> +	    !words->board.eth_num || !words->eth_bitmap) {
> +		dev_warn_ratelimited(dev,
> +				     "board info unprogrammed after %ums, deferring probe\n",
> +				     NBL_RES_FW_READY_TIMEOUT_MS);
> +		return -EPROBE_DEFER;
> +	}

[Severity: High]
Can -EPROBE_DEFER act as a retry timer here? The driver core doesn't
re-probe deferred devices on a timer. A retry is triggered by
driver_bound() of some other device, by deferred_probe_initcall() and the
deferred_probe_timeout work during boot, or by device_unblock_probing().

The sibling PFs can't supply that bind event. nbl_probe_chip_deps() defers
them while function 0 is not DL_DEV_DRIVER_BOUND. Any device link has
function 0 as the supplier, so it re-queues the siblings, not function 0.

Take an FLR or bus reset after boot, followed by a sysfs bind or a modprobe.
If firmware needs more than about 100ms (NBL_RES_FW_READY_POLLS *
NBL_RES_FW_READY_POLL_US) to reprogram the words, wouldn't function 0 stay
on the deferred list even after firmware finishes?

The whole chip would then stay unbound until some unrelated device binds or
someone rebinds function 0 by hand. That is the outcome this comment and
the commit message say the deferral prevents.

nbl_probe() also treats the deferral as benign and logs it only at debug
level:

    if (err == -EPROBE_DEFER)
        dev_dbg(dev, "Nbl adapter init deferred: %pe\n",

The same pattern is still there at the end of the series. "net/nebula-matrix:
add common/ctrl dev init/remove operation" adds another case of it:
nbl_dev_setup_chan_qinfo() turns -EIO into -EPROBE_DEFER.

Would a longer bounded poll, or a hard failure, be more reliable than
deferral here?

[ ... ]

> +static int nbl_res_init_pf_num(struct nbl_resource_mgt *res_mgt, u32 pf_mask)
> +{

[ ... ]

> +	 * This is the only validation of the mask in the driver.  The channel
> +	 * layer reads the same raw register value to program the mailbox
> +	 * QINFO table and assumes the layout checked here, so it depends on
> +	 * this running first.  What actually orders the two is not layer
> +	 * setup - nbl_chan_init_common() runs before nbl_res_init_leonis() -
> +	 * but the QINFO programming point: it is reached from nbl_dev_init()
> +	 * via nbl_dev_setup_chan_qinfo(), long after resource init has
> +	 * finished, so the mask has already been validated by then.
> +	 */

[Severity: Medium]
Is this description of the channel layer accurate?
nbl_chan_cfg_qinfo_map_table() in nbl_channel.c uses neither the validated
snapshot nor common->max_pf. It reads K_PF_MASK from hardware again:

    nbl_hw_get_host_pf_mask(p, &pf_mask);
    for (func_id = 0; func_id < NBL_MAX_PF; func_id++) {
        if (!(pf_mask & (1 << func_id)))

The commit message says firmware reprograms the PF mask after cold boot,
FLR and bus reset, and that every table is derived from a single snapshot.

What if the value read in nbl_dev_init()->nbl_dev_setup_chan_qinfo()->
nbl_chan_cfg_qinfo_map_table() differs from the words.pf_mask validated
here? Wouldn't QINFO routing then be programmed for a PF set that pf_info,
vsi_info and max_pf were never validated or sized for?

With a narrower mask, some present PFs would get no routing. With a wider
mask, entries would be programmed for PFs that the dispatch responders then
reject.

The comments in nbl_def_hw.h and nbl_channel.c make the same
validate-then-program claim, and the code is unchanged at the end of the
series. Could the channel layer use the validated mask or max_pf instead of
reading the register again?

[ ... ]

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_resource.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_resource.c
> new file mode 100644
> index 0000000000000..b316fb8e70519
> --- /dev/null
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_resource.c
> @@ -0,0 +1,125 @@

[ ... ]

> +int nbl_res_func_id_to_vsi_id(struct nbl_resource_mgt *res_mgt, u16 func_id,
> +			      u16 type, u16 *vsi_id)
> +{

[ ... ]

> +	ret = nbl_res_pf_dev_vsi_type_to_hw_vsi_type(res_mgt, type, &dst_type);
> +	if (ret) {
> +		dev_err(dev, "Invalid vsi type %u func_id %u\n", type, func_id);
> +		return ret;
> +	}

[ ... ]

> +int nbl_res_get_eth_id(struct nbl_resource_mgt *res_mgt, u16 func_id,
> +		       u16 vsi_id, u8 *eth_num, u8 *eth_id, u8 *logic_eth_id)
> +{

[ ... ]

> +	abs_pf_id = nbl_res_vsi_id_to_pf_id(res_mgt, vsi_id);
> +	if (abs_pf_id < 0) {
> +		dev_err(dev, "Failed to get PF ID from VSI ID %u\n", vsi_id);
> +		return -EINVAL;
> +	}
> +	if (abs_pf_id != pfid) {
> +		dev_err(dev, "func_id %u does not match pf derived from vsi_id %u\n",
> +			pfid, vsi_id);
> +		return -EINVAL;
> +	}

[Severity: Low]
Should these messages be ratelimited? Later in the series,
nbl_res_func_id_to_vsi_id() and nbl_res_get_eth_id() are called from the
mailbox responders nbl_disp_chan_get_vsi_id_resp() and
nbl_disp_chan_get_eth_id_resp(). The peer PF supplies param.type and
param.vsi_id:

    ret = nbl_res_get_eth_id(disp_mgt->res_mgt, src_id,
                             le16_to_cpu(param.vsi_id), &result.eth_num,

A peer can send an invalid type, or a vsi_id that maps to no PF or to a
different PF. Each such message reaches a plain dev_err() here. Only
nbl_res_pf_dev_vsi_type_to_hw_vsi_type() uses dev_err_once().

The kernel doesn't enforce the "no PF passthrough" assumption. Once
function 0 is bound, a sibling PF can be bound to vfio-pci, as the
channel-layer commit message notes.

Could a buggy or hostile peer flood the control PF's log this way?
dev_err_ratelimited() or dev_dbg() may fit better.

[ ... ]

> @@ -0,0 +1,379 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2026 Nebula Matrix Limited.
> + */
> +#include <linux/device.h>
> +#include <linux/pci.h>
> +#include <linux/bits.h>
> +#include <linux/bitops.h>
> +#include <linux/delay.h>
> +#include "nbl_hw_leonis.h"
> +#include "nbl_resource_leonis.h"
> +
> +static struct nbl_resource_mgt *
> +nbl_res_setup_res_mgt(struct nbl_common_info *common)
> +{
> +	struct nbl_resource_info *resource_info;
> +	struct nbl_resource_mgt *res_mgt;
> +	struct device *dev = common->dev;
> +
> +	res_mgt = devm_kzalloc(dev, sizeof(*res_mgt), GFP_KERNEL);
> +	if (!res_mgt)
> +		return ERR_PTR(-ENOMEM);
> +	res_mgt->common = common;
> +
> +	resource_info =
> +		devm_kzalloc(dev, sizeof(*resource_info), GFP_KERNEL);
> +	if (!resource_info)
> +		return ERR_PTR(-ENOMEM);
> +	res_mgt->resource_info = resource_info;
> +
> +	return res_mgt;
> +}
> +
> +#define NBL_RES_FW_READY_POLLS		10
> +#define NBL_RES_FW_READY_POLL_US	10000
> +#define NBL_RES_FW_READY_TIMEOUT_MS \
> +	(NBL_RES_FW_READY_POLLS * NBL_RES_FW_READY_POLL_US / 1000)
> +
> +/*
> + * The board words are reprogrammed by firmware after cold boot, FLR and
> + * bus reset, so a control PF probed inside that window reads words that
> + * are not valid yet.  Wait for a self-consistent set instead of treating
> + * a zero word as an invalid configuration.
> + */
> +static bool nbl_res_board_words_ready(const struct nbl_board_words *words)
> +{
> +	return words->pf_mask != 0 && words->pf_mask != 0xffffffffU &&
> +	       words->board.eth_num != 0 && words->eth_bitmap != 0 &&
> +	       hweight32(words->eth_bitmap) == words->board.eth_num;
> +}
> +
> +static int nbl_res_wait_board_words(struct nbl_resource_mgt *res_mgt,
> +				    struct nbl_board_words *words)
> +{
> +	struct nbl_hw_mgt *hw_mgt = res_mgt->hw_mgt;
> +	struct nbl_common_info *common = res_mgt->common;
> +	struct device *dev = common->dev;
> +	int i;
> +
> +	for (i = 0; ; i++) {
> +		nbl_hw_read_board_words(hw_mgt, words);
> +		if (nbl_res_board_words_ready(words))
> +			return 0;
> +		/*
> +		 * A cold boot, FLR or bus reset clears both driver_status
> +		 * and the board words, while a kexec or an unload that
> +		 * never reached deinit leaves both behind.  So the first
> +		 * read not being usable is what tells the two apart: it
> +		 * proves a reset preceded this probe, and the asynchronous
> +		 * reclaim pass triggered by nbl_hw_clear_stale_status()
> +		 * therefore has nothing to reclaim.  Recorded for
> +		 * nbl_dev_setup_chan_qinfo(), which programs the per-PF
> +		 * routing such a pass would clear.
> +		 */
> +		common->fw_words_settled = true;
> +		if (i == NBL_RES_FW_READY_POLLS)
> +			break;
> +		usleep_range(NBL_RES_FW_READY_POLL_US,
> +			     NBL_RES_FW_READY_POLL_US + 2000);
> +	}
> +
> +	/*
> +	 * Still absent: ask for a deferred probe instead of failing the
> +	 * control PF permanently.  Sibling PFs stay deferred on this PF's
> +	 * device link, so -EINVAL here would keep the whole chip unbound
> +	 * until someone rebinds function 0 by hand.
> +	 *
> +	 * A snapshot that is present but self-inconsistent is not deferred:
> +	 * the table builders below then report the topology error that
> +	 * actually describes it, rather than hiding a broken firmware
> +	 * image behind an endless deferral.
> +	 */
> +	if (!words->pf_mask || words->pf_mask == 0xffffffffU ||
> +	    !words->board.eth_num || !words->eth_bitmap) {
> +		dev_warn_ratelimited(dev,
> +				     "board info unprogrammed after %ums, deferring probe\n",
> +				     NBL_RES_FW_READY_TIMEOUT_MS);
> +		return -EPROBE_DEFER;
> +	}
> +
> +	return 0;
> +}
> +
> +static int nbl_res_ctrl_dev_setup_eth_info(struct nbl_resource_mgt *res_mgt,
> +					   u32 fw_port_num, u32 eth_bitmap)
> +{
> +	struct device *dev = res_mgt->common->dev;
> +	struct nbl_eth_info *eth_info;
> +	u32 eth_num = 0;
> +	int i;
> +
> +	eth_info = devm_kzalloc(dev, sizeof(*eth_info), GFP_KERNEL);
> +	if (!eth_info)
> +		return -ENOMEM;
> +
> +	res_mgt->resource_info->eth_info = eth_info;
> +
> +	if (eth_bitmap & ~((1 << NBL_MAX_ETHERNET) - 1)) {
> +		dev_err(dev, "FW reported invalid eth_bitmap 0x%x\n",
> +			eth_bitmap);
> +		return -EINVAL;
> +	}
> +	if (fw_port_num != hweight32(eth_bitmap)) {
> +		dev_err(dev, "FW inconsistency: port_num=%u, bitmap=0x%x\n",
> +			fw_port_num, eth_bitmap);
> +		return -EINVAL;
> +	}
> +	/*
> +	 * Valid port counts are 1/2/4; 0 (invalid configuration), 3
> +	 * (unsupported topology), and >4 (exceeds hardware max) are all
> +	 * rejected with -EINVAL.
> +	 */
> +	if (fw_port_num == 0 || fw_port_num == 3 ||
> +	    fw_port_num > NBL_MAX_ETHERNET) {
> +		dev_err(dev, "FW reports %u Ethernet ports, unsupported (valid: 1/2/4)\n",
> +			fw_port_num);
> +		return -EINVAL;
> +	}
> +	eth_info->eth_num = fw_port_num;
> +	/* Intentional design constraint: each PF maps to exactly one
> +	 * Ethernet port. This couples PF identity to port identity
> +	 * and is required by nbl_res_get_eth_id() which indexes
> +	 * eth_info->eth_id[] by relative PF id.
> +	 */
> +	if (res_mgt->common->max_pf != eth_info->eth_num) {
> +		dev_err(dev, "Invalid PF-to-port topology: max_pf=%u, eth_num=%u\n",
> +			res_mgt->common->max_pf, eth_info->eth_num);
> +		return -EINVAL;
> +	}
> +
> +	/*
> +	 * Any subset of valid bitmap bits is accepted (e.g. 0/1, 0/2,
> +	 * 1/3, etc.).  Firmware only needs to report the correct count
> +	 * of active ports; no hard-coded fixed bit positions required.
> +	 * eth_id[] is filled in ascending bitmap-bit order, so the Nth
> +	 * relative PF owns the Nth logical port (max_pf == eth_num is
> +	 * enforced above).
> +	 */
> +	for (i = 0; i < NBL_MAX_ETHERNET; i++) {
> +		if ((1 << i) & eth_bitmap) {
> +			eth_info->eth_id[eth_num] = i;
> +			eth_num++;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static int nbl_res_ctrl_dev_pf_info_init(struct nbl_resource_mgt *res_mgt,
> +					 u8 hw_bus)
> +{
> +	struct nbl_common_info *common = res_mgt->common;
> +	struct nbl_pf_info *pf_info;
> +	struct device *dev = common->dev;
> +	u16 function;
> +	u16 func_id;
> +
> +	if (common->function + common->max_pf > NBL_MAX_PF) {
> +		dev_err(dev, "PF count exceeds available function space\n");
> +		return -EINVAL;
> +	}
> +	pf_info = devm_kcalloc(dev, common->max_pf,
> +			       sizeof(*pf_info), GFP_KERNEL);
> +	if (!pf_info)
> +		return -ENOMEM;
> +
> +	res_mgt->resource_info->pf_info = pf_info;
> +	/*
> +	 * Real bus number of the control PF.  The BDF table below, and the
> +	 * MSI-X and mailbox QINFO maps that consume it, are programmed with
> +	 * the bus the chip captured rather than the one the OS kept, so they
> +	 * always carry the requester ID the silicon routes on.
> +	 *
> +	 * The device number stays on the OS view: TL_CFG_BUSDEV exports only
> +	 * the bus field, and the two views cannot diverge for a PF here
> +	 * because the platform forbids passing any PF through to a VM (see
> +	 * nbl_get_func_param()), so pdev->devfn is the physical devfn.
> +	 */
> +	common->hw_bus = hw_bus;
> +
> +	for (func_id = 0; func_id < common->max_pf; func_id++) {
> +		pf_info = res_mgt->resource_info->pf_info + func_id;
> +		function = common->function + func_id;
> +		pf_info->bdf = PCI_DEVID(common->hw_bus,
> +					 PCI_DEVFN(common->devid, function));
> +	}
> +
> +	return 0;
> +}
> +
> +static int nbl_res_ctrl_dev_vsi_info_init(struct nbl_resource_mgt *res_mgt)
> +{
> +	struct nbl_eth_info *eth_info = res_mgt->resource_info->eth_info;
> +	struct nbl_common_info *common = res_mgt->common;
> +	struct device *dev = common->dev;
> +	struct nbl_vsi_info *vsi_info;
> +	int i;
> +
> +	vsi_info = devm_kzalloc(dev, sizeof(*vsi_info), GFP_KERNEL);
> +	if (!vsi_info)
> +		return -ENOMEM;
> +
> +	res_mgt->resource_info->vsi_info = vsi_info;
> +	/*
> +	 * case 1 one port(1pf)
> +	 * pf0 (NBL_VSI_SERV_PF_DATA_TYPE) vsi is 0
> +	 * case 2 two port(2pf)
> +	 * pf0,pf1(NBL_VSI_SERV_PF_DATA_TYPE) vsi is 0,512
> +	 * case 3 four port(4pf)
> +	 * pf0,pf1,pf2,pf3(NBL_VSI_SERV_PF_DATA_TYPE) vsi is 0,256,512,768
> +	 */
> +
> +	vsi_info->num = eth_info->eth_num;
> +	/*
> +	 * eth_num can be 1/2/4:
> +	 * - 2/4 ports use dedicated gap constants;
> +	 * - 1 port falls back to NBL_DEFAULT_VSI_ID_GAP (1024).
> +	 * All three values produce valid base_id offsets.
> +	 */
> +	for (i = 0; i < vsi_info->num; i++) {
> +		vsi_info->serv_info[i][NBL_VSI_SERV_PF_DATA_TYPE].base_id =
> +			i * nbl_vsi_id_gap(vsi_info->num);
> +		vsi_info->serv_info[i][NBL_VSI_SERV_PF_DATA_TYPE].num = 1;
> +	}
> +
> +	return 0;
> +}
> +
> +static int nbl_res_init_pf_num(struct nbl_resource_mgt *res_mgt, u32 pf_mask)
> +{
> +	u32 exp_contiguous_mask = 0;
> +	u32 pf_num = 0;
> +	int i;
> +
> +	/*
> +	 * k_pf_mask register rule:
> +	 * bit N == 0  -> PF#N enabled; bit N == 1 -> PF#N masked out.
> +	 * Hardware constraint: bit0 is PF0's mask bit; driver requires
> +	 * PF0 enabled as management PF, so bit0 must be clear.
> +	 * All-zero pf_mask means all PF0~PF7 are enabled, which is unsupported
> +	 * by the driver
> +	 *
> +	 * Product firmware constraint: only 3 valid configurations supported:
> +	 * 1 PF  (PF0 only): pf_num = 1, mask = 0xfe
> +	 * 2 PFs (PF0,PF1):  pf_num = 2, mask = 0xfc
> +	 * 4 PFs (PF0~PF3): pf_num = 4, mask = 0xf0
> +	 * No other PF count or sparse/non-contiguous PF layout is allowed.
> +	 *
> +	 * This is the only validation of the mask in the driver.  The channel
> +	 * layer reads the same raw register value to program the mailbox
> +	 * QINFO table and assumes the layout checked here, so it depends on
> +	 * this running first.  What actually orders the two is not layer
> +	 * setup - nbl_chan_init_common() runs before nbl_res_init_leonis() -
> +	 * but the QINFO programming point: it is reached from nbl_dev_init()
> +	 * via nbl_dev_setup_chan_qinfo(), long after resource init has
> +	 * finished, so the mask has already been validated by then.
> +	 */
> +	for (i = 0; i < NBL_MAX_PF; i++) {
> +		if (!(pf_mask & (1 << i)))
> +			pf_num++;
> +	}
> +
> +	/*
> +	 * Sanity check: enabled PFs must be contiguous starting from PF0.
> +	 * Current resource framework uses relative PF id, sparse PF layout
> +	 * will cause mismatch between resource layer and hardware func_id.
> +	 */
> +	for (i = 0; i < pf_num; i++)
> +		exp_contiguous_mask |= BIT(i);
> +	if ((pf_mask & exp_contiguous_mask) != 0) {
> +		dev_err(res_mgt->common->dev,
> +			"pf_mask 0x%08x: non-contiguous enabled PF, unsupported\n",
> +			pf_mask);
> +		return -EINVAL;
> +	}
> +
> +	/* Only allow product-specified PF count: 1 / 2 / 4 */
> +	if (pf_num != 1 && pf_num != 2 && pf_num != 4) {
> +		dev_err(res_mgt->common->dev,
> +			"Invalid pf_num=%u (mask=0x%08x), only 1/2/4 PFs supported\n",
> +			pf_num, pf_mask);
> +		return -EINVAL;
> +	}
> +
> +	res_mgt->common->max_pf = pf_num;
> +
> +	return 0;
> +}
> +
> +static void nbl_res_init_board_info(struct nbl_resource_mgt *res_mgt,
> +				    const struct nbl_board_words *words)
> +{
> +	res_mgt->resource_info->board_info = words->board;
> +}
> +
> +static int nbl_res_start(struct nbl_resource_mgt *res_mgt)
> +{
> +	struct nbl_common_info *common = res_mgt->common;
> +	struct nbl_board_words words;
> +	int ret = 0;
> +
> +	if (common->has_ctrl) {
> +		ret = nbl_res_wait_board_words(res_mgt, &words);
> +		if (ret)
> +			return ret;
> +
> +		nbl_res_init_board_info(res_mgt, &words);
> +
> +		ret = nbl_res_init_pf_num(res_mgt, words.pf_mask);
> +		if (ret)
> +			return ret;
> +
> +		ret = nbl_res_ctrl_dev_pf_info_init(res_mgt, words.hw_bus);
> +		if (ret)
> +			return ret;
> +
> +		ret = nbl_res_ctrl_dev_setup_eth_info(res_mgt,
> +						      words.board.eth_num,
> +						      words.eth_bitmap);
> +		if (ret)
> +			return ret;
> +
> +		ret = nbl_res_ctrl_dev_vsi_info_init(res_mgt);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +int nbl_res_init_leonis(struct nbl_adapter *adap)
> +{
> +	struct nbl_common_info *common = &adap->common;
> +	struct nbl_resource_mgt *res_mgt;
> +	int ret;
> +
> +	res_mgt = nbl_res_setup_res_mgt(common);
> +	if (IS_ERR(res_mgt)) {
> +		ret = PTR_ERR(res_mgt);
> +		return ret;
> +	}
> +	res_mgt->hw_mgt = adap->intf.hw_mgt;
> +
> +	ret = nbl_res_start(res_mgt);
> +	if (ret)
> +		return ret;
> +
> +	adap->core.res_mgt = res_mgt;
> +
> +	return 0;
> +}
> +
> +void nbl_res_remove_leonis(struct nbl_adapter *adap)
> +{
> +	/*
> +	 * No resource release here because all memory uses devm managed
> +	 * allocation
> +	 */
> +}

[Severity: Low]
Should words be zero-initialized here? nbl_hw_read_board_words()
fills pf_mask, hw_bus and eth_bitmap. For words->board, though,
nbl_hw_get_board_info() only writes eth_num, eth_speed and
p4_version. The five rsv[] bytes of struct nbl_board_port_info keep
whatever was on the stack.

nbl_res_init_board_info() then copies the whole struct into
res_mgt->resource_info->board_info. The rsv[] bytes of an object that
devm_kzalloc() had zeroed end up holding stale stack data, and KMSAN
would flag any later read of them.

Nothing later in the series reads rsv[]. The board_info consumers in
nbl_chip.c only look at eth_num and eth_speed, so this does not leak
anything yet.

However, nbl_board_port_info lives in nbl_def_channel.h and is
static_assert'ed to 8 bytes, which looks like a mailbox wire format.
If the struct is ever sent to a peer PF as-is, those stack bytes go
with it.

Would initializing words to {} in nbl_res_start(), or clearing
*board_info at the top of nbl_hw_get_board_info(), be enough here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218010807.4605-1-illusion.wang%40nebula-matrix.com
