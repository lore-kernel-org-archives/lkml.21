Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727730;
	b=GInu/Co9REjHL9shliossh31uiaDWLXzgr/dVosDh05DsDfWrIkDrDTcWhTaO60KgaGs
	 HQNpPvOpl/ISMzsAjHDdQCrjR18tQ3f0uPeH3wBspTdf+9gkv4tocYYKXCQu+swzMo+7P
	 uCoilMA1UWubOJYie2AeZHuSLPvubnT+t5TMKZNkIiqegZN3EYK1qFcTtNWRHF9s+Lydv
	 54ZPDGCDOfysrgFXtRTH6dyDTNZaKX2ukgd+L8EkfBG9gX5B8oYRTaQ3XPFhPE18wxQsm
	 mNmI//PSL1C/cjggaK5ozeKZCURDz3y39cShAKEiXiFKYbMx3lppxF7TAkRL2Tc+vXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727730;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=w0LJnCywxLBGFP7l0FSvh+MxZfCVY1tJDkTcyyuI1sQ=;
	b=uWjP9d2AwmDK8N3nOq/m9OljXb9omqjfCDyxYnvnug3Y8BUAMhRO1E8lPbrkxD4NON4m
	 +UAQWFFvARUeRcfuXdsnzrgV0pCA/8d2+rHPOve3G1DyIV4WUtu1ev5oZQpbHxiD1fjfA
	 XGuBKbcwBWKpUX50/AqpuIdnwbI4jhY2xpTYwpsAY23KYTOWP/AITFcdHd7BVBsY/0PLg
	 zOmggO91w6xyVGp0dAodukWbM5mWh1yPpADsNc8bscsp8+4wM4umNB4W6lljuGY2/W2iH
	 bC3N5hq+Wd32trJJXLuiFjHItGihzvRPe0zLB9qS5Tz5hyrAuk3nQP/xn59SmzqA7VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9CUjB7r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987B1606A6BB;
	Sun, 20 Dec 2026 00:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9CUjB7r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1C11F000E4;
	Sun, 20 Dec 2026 00:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727730;
	bh=w0LJnCywxLBGFP7l0FSvh+MxZfCVY1tJDkTcyyuI1sQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B9CUjB7rYlFWc0rjys3VX2GHHat/mJsYgqkDla1z/v/FvAAO2oD/2wjxSRNBtwnBt
	 hNIyMg7DRjZ739H2Oz3p0uxsvEWM5i8SIlM4j6DyAMP1y72q25UvahVBS1xOsjZdqs
	 3TqJomyxJ8QDia0uvz6WjkAc07vGPkuM+lP4BeO9cjzwjlGoPMtmC8ccdaT3JM7vOv
	 5khn/Q/bdADgOLt9LGLYh1qcHnF3HedzX0a780gEjNpifevH4w0/BEJd14b6fmd5HZ
	 /AlFc5R4A3GDGAZHZ/W/QYaS9LZRDU8hi5usNvHsPMudyzRLfRL3C66xm93rJq9mTt
	 N7ApIqRDeUGQA==
Subject: Re: [PATCH v36 net-next 6/8] net/nebula-matrix: dispatch: add mailbox
 RPCs for msix map, mailbox irq and vsi/eth id
From: netdev-bot+sashiko@kernel.org
To: illusion.wang@nebula-matrix.com
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 corbet@lwn.net, kuba@kernel.org, horms@kernel.org, linux-doc@vger.kernel.org,
 pabeni@redhat.com, vadim.fedorenko@linux.dev, lukas.bulwahn@redhat.com,
 edumazet@google.com, enelsonmoore@gmail.com, skhan@linuxfoundation.org,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:48:49 +0000
Message-ID: <179772772903.3147.13497508300508446064@kernel.org>
In-Reply-To: <20261218010807.4605-7-illusion.wang@nebula-matrix.com>
References: <20261218010807.4605-7-illusion.wang@nebula-matrix.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new NBL_CHAN_MSG_CONFIGURE_MSIX_MAP responder,
  nbl_disp_chan_cfg_msix_map_resp(), checks only that src_id maps to a…
- [Low] The commit message says: "If the resource op is not installed the
  responder answers -EOPNOTSUPP." No such code exists.
- [Low] The comment in nbl_disp_chan_cfg_msix_map_resp() says peer vector
  counts are trusted because "hardware and firmware forbid PF…
- [Low] The kernel-doc for @cfg_msix_map in struct nbl_dispatch_ops
  (nbl_def_dispatch.h) says the operation "rewrites this function's…

--

net/nebula-matrix: dispatch: add mailbox RPCs for msix map, mailbox irq and vsi/eth id

This patch adds dispatch ops and mailbox request/response handlers for
cfg_msix_map, destroy_msix_map, set_mailbox_irq, get_vsi_id and
get_eth_id. A control PF calls the resource layer directly, and a has_net
PF forwards the request to the management PF over the channel. The five
responders are registered with the channel layer from nbl_disp_init().

> A responder rejects
> VFs and out-of-range source PF ids with -EPERM, checks the payload length
> before parsing, and forwards the resource layer's errno verbatim so the
> requester can tell a protocol error from a failed operation.  If the
> resource op is not installed the responder answers -EOPNOTSUPP.

[Severity: Low]
Is the last sentence accurate? None of the five responders look up an op
pointer. nbl_disp_chan_cfg_msix_map_resp() and the other four call
nbl_res_intr_cfg_msix_map(), nbl_res_intr_destroy_msix_map(),
nbl_res_intr_set_mailbox_irq(), nbl_res_func_id_to_vsi_id() and
nbl_res_get_eth_id() directly. There is also no -EOPNOTSUPP anywhere in
nbl_dispatch.c.

nbl_disp_init() calls nbl_disp_setup_msg() unconditionally, before the
ctrl bits are set, so the responders are registered on non-control PFs
too. If one of these messages reached a non-control PF, the requester
would get -EINVAL from the !intr_mgt or !common->has_ctrl checks in the
resource layer, not -EOPNOTSUPP.

When a message type has no handler at all, nbl_chan_recv_msg() drops it
without sending an ACK:

	msg_handler = xa_load(&chan_mgt->handler_xa, msg_type);
	if (!msg_handler || !msg_handler->func) {
		dev_err_ratelimited(dev,
				    "No handler for msg_type: %u (srcid=%u, msgid=%u)\n",
				    msg_type, srcid, msgid);
		return;
	}

In that case the requester times out instead.

Every in-tree requester sends to common->mgt_pf, so runtime behaviour
today is unaffected. Could the commit message describe what the responders
actually return, and mention that they are registered on every PF?

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c
> index bb51b33d623ce..410f249275ed8 100644
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c

[ ... ]

> @@ -17,6 +170,319 @@ static int nbl_disp_init_module(struct nbl_dispatch_mgt *disp_mgt)

[ ... ]

> +static void nbl_disp_chan_cfg_msix_map_resp(void *priv, u16 src_id, u16 msg_id,
> +					    void *data, u32 data_len)
> +{

[ ... ]

> +	memcpy(&param, data, sizeof(param));
> +
> +	/*
> +	 * The vector counts come from the peer PF.  A peer is
> +	 * trusted: hardware and firmware forbid PF passthrough to
> +	 * guests (see nbl_get_func_param()), so every peer runs this
> +	 * same host driver, and the resource layer bounds each count
> +	 * and their sum by the per-function map table size.

[Severity: Low]
Does nbl_get_func_param() actually say this? At this commit it sets
has_net from driver_data and sets has_ctrl when PCI_FUNC(pdev->devfn) is
0. Its comment only says:

	 * Virtual functions are rejected in nbl_probe() before this runs, so
	 * devfn here always belongs to a physical PF and PCI_FUNC() names the
	 * physical function directly.

That is about this driver refusing to bind to VFs. It says nothing about
PF passthrough to guests, or about every mailbox peer running this host
driver.

nbl_res_ctrl_dev_pf_info_init() in nbl_resource_leonis.c has the same
citation ("the platform forbids passing any PF through to a VM (see
nbl_get_func_param())"). It is still there at the end of the series.

The no-quota decision below depends on this guarantee. Could the comment
point to the place where it is actually documented or enforced?

> +	 *
> +	 * No per-function quota is enforced: the mailbox is an
> +	 * internal interface between instances of this same driver,
> +	 * not a boundary against untrusted code.  The only outcome of
> +	 * an oversized request within those bounds is -EAGAIN for the
> +	 * functions that configure afterwards; it cannot corrupt
> +	 * state.  The request's slow path (an allocation plus a
> +	 * quiesce wait under intr_mgt->lock) is bounded per request
> +	 * and sits inside the same trust boundary.
> +	 */
> +	ret = nbl_res_intr_cfg_msix_map(disp_mgt->res_mgt, src_id,
> +					le16_to_cpu(param.num_net_msix),
> +					le16_to_cpu(param.num_others_msix),
> +					!!le16_to_cpu(param.msix_mask_en));

[Severity: Medium]
Can a single peer PF use up the shared vector pools here? The responder
only checks that src_id maps to a relative PF id below max_pf and that
the payload is long enough.

nbl_res_intr_cfg_msix_map() caps each count, and their sum, at
NBL_MSIX_MAP_TABLE_MAX_ENTRIES (1024). The global "other" pool is the
same size:

drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_resource.h:
#define NBL_MAX_OTHER_INTERRUPT			1024

A request with num_others_msix=1024 sets every bit in
intr_mgt->intr_other_bmap. After that, every other function fails in
this loop, including the control PF when it reconfigures itself:

nbl_res_intr_cfg_msix_map() {
    ...
		intr_index =
			find_first_zero_bit(intr_mgt->intr_other_bmap,
					    NBL_MAX_OTHER_INTERRUPT);
		if (intr_index == NBL_MAX_OTHER_INTERRUPT) {
			dev_err(dev, "No free control interrupt vectors left\n");
			ret = -EAGAIN;
			goto release_vecs_unlock;
		}
    ...
}

A peer could also send reconfigure requests in a loop. Each one takes
intr_mgt->lock, does a kcalloc() and runs nbl_intr_quiesce_wait() with
the lock held. That stalls interrupt configuration for the other
functions.

The in-tree driver never requests this many vectors. Triggering this
needs a peer PF driven by something other than this driver, for example
a PF bound to vfio-pci and assigned to a guest. src_id is stamped by
hardware, so such a peer cannot pose as another PF, but it could still
starve the pools for every PF on the board.

Would a per-function quota make sense here? The passthrough assumption
is not enforced anywhere in the code.

[ ... ]

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dispatch.h b/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dispatch.h
> index d24b8a1a8d60c..aa02d51e4dcda 100644
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dispatch.h
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dispatch.h

[ ... ]

> @@ -31,16 +32,56 @@ enum {

[ ... ]

> + * @cfg_msix_map: configure function msix mapping table.  Whether the call
> + *               runs locally on the control PF or as an RPC to it, the
> + *               caller must have cleared NBL_CHAN_IRQ_RDY and switched the
> + *               channel to its polling send path first: the operation
> + *               rewrites this function's mailbox MSI-X routing and leaves
> + *               it disarmed, so nothing it waits for can depend on that
> + *               interrupt.  set_mailbox_irq() re-arms the routing
> + *               afterwards.

[Severity: Low]
Is "leaves it disarmed" true for a first-time configuration? In
nbl_res_intr_cfg_msix_map(), mailbox routing is only touched in the
reconfiguration branch:

	if (had_config) {
		...
		ret = __nbl_res_intr_set_mailbox_irq(intr_mgt, res_mgt, func_id,
						     0, false);

If the function is not yet NBL_INTR_FUNC_CONFIGURED, the code writes the
map table, the per-vector INFO entries and FUNCTION_MSIX_MAP. It never
calls nbl_hw_set_mailbox_irq(). nbl_intr_setup_mgt() only scrubs
FUNCTION_MSIX_MAP, not the mailbox routing.

The comment above nbl_disp_chan_cfg_msix_map_req() makes the same claim
("The responder rewrites the requester's mailbox MSI-X routing during the
resource op"). Could both comments say that routing is only rewritten on
the reconfiguration path?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218010807.4605-1-illusion.wang%40nebula-matrix.com
