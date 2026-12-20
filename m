Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727733;
	b=Mjpt2hvaQyeGR+qEuUPWuMFIQqrdryyZyhLXVTUnXrbEddFHtDiPelFi544yYYM6DnPY
	 a5bamUmh5TsH+J+jYMMCqg32vKVgi7tEmUfEjD03dzGM9V5fgW/6skdxR86qEzAfMnbgk
	 nWUyXw/I3M1rfzvDYNCipD1JkjHe7wZA5bG4VCsPWo6DAbfthxQcG5N5M2IU/eyItmFX5
	 EHi4vhoOZeXmsAgBYifd4xXepMor7HjaLKrg+lAsxZkugPAxMfz1/qBRutwl24v3BUmNB
	 YVBNgRfrpu5cR9KQtjq4sCvW762zCRjVa4gPbpnkDvE5n/NqqI5lKfKpi1zhEbtv6IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727733;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ra9T84FIvhSgM3Y/W6FDQRgkOa6kTwlVfFbNs7rDyrI=;
	b=sKBPfPs1zpSA7xP+JSqAsoJOt/jyhF8MGkQyteX23IP5kxZNATxXyKZn2yVOwQYnAQ1R
	 ZuS4ops9cTOJOAeme6T0WxTW2V14kootHiGSVqLqkghWvYA3HpJzA8fwVjNxxaLHwgoKF
	 bIh+DNUk8lDeF0Em70D9tCZehxxZg+v5gfk5dZjZN6n+h4FwiVnTxUd/0zncjEET24HoB
	 MO9sMlk5Xyq1yY5jqQh/m+bkIyAkI7qkjNkW1qG8Lf38YvR6B9w5PAwFJcTT2O+MK00w7
	 Or1WjXvAoB7lGghjiGqhOvHeaC9Ybh+ptZ2VXpxx2nnFa2n6NkV38EcDC7Q5e0HZdLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGxITsbs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B204F606A695;
	Sun, 20 Dec 2026 00:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGxITsbs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AEC11F000D9;
	Sun, 20 Dec 2026 00:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727733;
	bh=Ra9T84FIvhSgM3Y/W6FDQRgkOa6kTwlVfFbNs7rDyrI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TGxITsbsNpGprKaVIP5Javy+B0z/fy7axO9/aG2050TZTo2ehdpgQws+jSQKwMCUn
	 6DyGIobLg/DGZxYKiS7HvqVLfbyvJseGVQBB+3kMm7YH/XJtHFDwmk2stdwXCt+jln
	 21sbzZoSo590u8e1w0LCnRpZX/9PB0ep8Og2UvGYKRIQQQemwK9D6AVdVlQbxWrs2t
	 P6mXLewA8vJg7M/cFvzG17q4Kw92UbUyRb8hb8Lt6fL/ZUpUo36fLNJPwfIhdvIrzn
	 wtE5UVsh8iOX3SEFtliOwwtvi9PTgJ4trZ30y8TUKBeDi57S09PKQ3UV2i/xIwRMbz
	 ZTfVpwE6UVEDg==
Subject: Re: [PATCH v36 net-next 8/8] net/nebula-matrix: add common dev
 start/stop operation
From: netdev-bot+sashiko@kernel.org
To: illusion.wang@nebula-matrix.com
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 corbet@lwn.net, kuba@kernel.org, horms@kernel.org, linux-doc@vger.kernel.org,
 pabeni@redhat.com, vadim.fedorenko@linux.dev, lukas.bulwahn@redhat.com,
 edumazet@google.com, enelsonmoore@gmail.com, skhan@linuxfoundation.org,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:48:52 +0000
Message-ID: <179772773216.3147.10976390645055462481@kernel.org>
In-Reply-To: <20261218010807.4605-9-illusion.wang@nebula-matrix.com>
References: <20261218010807.4605-9-illusion.wang@nebula-matrix.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message gives the wrong teardown order.
- [Low] nbl_dev_start() adds two probe-fatal RPCs, disp_ops->get_vsi_id()
  and disp_ops->get_eth_id(), and nothing reads their results.
- [Low] Two comments added by this patch describe the code wrongly.
- [Low] The comment on the final cancel_work_sync() in nbl_dev_stop()
  (nbl_dev.c ~703-708) says 'destroy_msix_map() sends ack-requested…

--

net/nebula-matrix: add common dev start/stop operation

This adds nbl_dev_start() and nbl_dev_stop(), called from nbl_probe() and
nbl_remove() through nbl_core_start() and nbl_core_stop().  Start sets up
the MSI-X map, fetches the VSI/ETH ids, allocates the vectors and arms the
mailbox IRQ, and stop tears them down.  nbl_probe() also now rejects a
function that has neither the ctrl nor the net capability.

> Start configures the device MSI-X map, resolves the VSI/ETH identity,
> allocates the MSI-X vectors and arms the mailbox interrupt.  Stop does
> the reverse: release the kernel vectors, destroy the hardware map and
> free the mailbox IRQ.

[Severity: Low]
Does this match what nbl_dev_stop() does?  The code runs:

nbl_dev_stop()
    nbl_dev_disable_mailbox_irq()     /* clear IRQ_RDY, set_mailbox_irq(false) */
    nbl_dev_free_mailbox_irq()
    nbl_dev_clear_interrupt_scheme()  /* pci_free_irq_vectors() */
    nbl_dev_destroy_msix_map()
    cancel_work_sync(&common_dev->clean_mbx_task)

The mailbox IRQ is freed first, not last.  The set_mailbox_irq(false)
request, which is a mailbox RPC to the peer on non-control PFs, is not
mentioned at all.

The order in the code looks correct.  The comments in
nbl_dev_clear_interrupt_scheme() and nbl_chan_teardown_queue() depend on
the IRQ being freed before pci_free_irq_vectors().

Could the commit message be updated to describe the actual order?

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c
> index 11e4d83e8f5e4..ef1379075d87c 100644
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c

[ ... ]

> @@ -337,3 +580,130 @@ void nbl_dev_remove(struct nbl_adapter *adapter)
>  	if (common->has_ctrl)
>  		nbl_dev_remove_ctrl_dev(adapter);
>  }
> +
> +/* ----------  Dev start process  ---------- */
> +int nbl_dev_start(struct nbl_adapter *adapter)
> +{

[ ... ]

> +	ret = nbl_dev_cfg_msix_map(dev_mgt);
> +	if (ret)
> +		goto err_destroy_map;
> +
> +	/* Fetch VSI/ETH identity after cfg_msix_map */
> +	ret = disp_ops->get_vsi_id(priv, NBL_VSI_DATA, &common->vsi_id);
> +	if (ret)
> +		goto err_destroy_map;
> +	ret = disp_ops->get_eth_id(priv, common->vsi_id, &common->eth_num,
> +				   &common->eth_id, &common->logic_eth_id);
> +	if (ret)
> +		goto err_destroy_map;

[Severity: Low]
Does anything use common->vsi_id, common->eth_id, common->eth_num or
common->logic_eth_id yet?  These appear to be the only writes to them in
the driver.  The only reader of vsi_id is the get_eth_id call right after
it.

A failure in either call still aborts probe through err_destroy_map.  On a
sibling PF that includes -ETIMEDOUT from the mailbox RPC.  The responder
side in nbl_res_get_eth_id() can also fail:

    if (abs_pf_id != pfid) { ... return -EINVAL; }
    ...
    if (rel_pf_id >= eth_info->eth_num) { ... return -ERANGE; }

The comment in nbl_dev_setup_common_dev() says "Nothing consumes these ids
yet".  The commit message lists resolving the VSI/ETH identity as a start
step but does not say the results are unused.

Could these two RPCs wait for the patch that adds their consumer, so probe
does not gain new ways to fail on data nothing reads?

[ ... ]

> +void nbl_dev_stop(struct nbl_adapter *adapter)
> +{
> +	struct nbl_dev_mgt *dev_mgt = adapter->core.dev_mgt;
> +	struct nbl_dev_common *common_dev = dev_mgt->common_dev;
> +	int ret;
> +
> +	ret = nbl_dev_disable_mailbox_irq(dev_mgt);
> +	if (ret)
> +		dev_err(dev_mgt->common->dev,
> +			"Failed to disable mailbox IRQ: %d\n", ret);
> +	nbl_dev_free_mailbox_irq(dev_mgt);

[ ... ]

> +	ret = nbl_dev_destroy_msix_map(dev_mgt);
> +	if (ret)
> +		dev_err(dev_mgt->common->dev,
> +			"Failed to destroy MSI-X map: %d\n", ret);
> +
> +	/*
> +	 * destroy_msix_map() sends ack-requested messages which may
> +	 * requeue clean_mbx_task via polling send path.  Drain work
> +	 * after the operation.
> +	 */
> +	cancel_work_sync(&common_dev->clean_mbx_task);
> +}

[Severity: Low]
Is this comment accurate for both PF types?

On the control PF, destroy_msix_map points to nbl_disp_destroy_msix_map(),
which makes a local call:

static int nbl_disp_destroy_msix_map(struct nbl_dispatch_mgt *disp_mgt)
{
	struct nbl_common_info *common = disp_mgt->common;

	return nbl_res_intr_destroy_msix_map(disp_mgt->res_mgt, common->mgt_pf);
}

It sends no ack-requested message, so it never reaches the polling-path
queue_work() in nbl_chan_send_msg().

On a non-control PF, nbl_dev_disable_mailbox_irq() runs earlier in
nbl_dev_stop().  It clears IRQ_RDY and then sends
nbl_disp_chan_set_mailbox_irq_req() with ack=1 in polling mode, which can
also requeue clean_mbx_task.  The comment does not mention that source.

The drain runs after both RPCs, so the behaviour is fine.  Could the
comment name the actual requeue sources?

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c
> index 59999f0fd2a60..dc2087abfc6f6 100644
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c

[ ... ]

> @@ -382,6 +422,11 @@ static void nbl_remove(struct pci_dev *pdev)
>  	 * nbl_intr_quiesce_wait()).  Clearing Bus Master Enable first
>  	 * keeps the device from starting a new fetch at all, so that
>  	 * residual window only covers requests already in flight.
> +	 *
> +	 * nbl_core_stop() above has already torn down this function's own
> +	 * map, so what is left to protect here is the control PF's table of
> +	 * per-function entries, freed from nbl_intr_mgt_stop() inside
> +	 * nbl_core_remove().
>  	 */
>  	pci_clear_master(pdev);

[Severity: Low]
Does this hold on a non-control PF?  nbl_res_remove_leonis() only calls
nbl_intr_mgt_stop() on the control PF:

	if (common->has_ctrl && res_mgt->intr_mgt)
		nbl_intr_mgt_stop(res_mgt);

So on a sibling PF, nbl_core_remove() does not free any map table.

Also, nbl_dev_stop() treats destroy_msix_map as best-effort and only logs
a failure.  The claim that the function's own map "has already torn down"
is not guaranteed, and after a failed destroy the entry stays VALID.

The comment added above the capability check in nbl_probe() has a similar
problem:

    leaves has_ctrl and has_net both clear.  That means a VF, or a
    foreign device at a function other than 0

VFs never reach this check, because the earlier pdev->is_virtfn check in
nbl_probe() returns -EOPNOTSUPP first.

The same comment lists cfg_msix_map, get_vsi_id, get_eth_id and
destroy_msix_map as the NULL ops nbl_dev_start() would call.  It leaves
out set_mailbox_irq.  nbl_disp_refresh_ctrl_ops() also sets that op only
at the NBL_DISP_CTRL_LVL_MGT/NET levels, and both
nbl_dev_enable_mailbox_irq() and nbl_dev_disable_mailbox_irq() call it.

Could these two comments be corrected?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218010807.4605-1-illusion.wang%40nebula-matrix.com
