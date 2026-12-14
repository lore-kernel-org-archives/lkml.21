Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266813;
	b=kOFtWTS4rGEOa1TOyAroALQUNAAIXIOZ5TXpmmJhl5YLrYX2dXRa8+uUKoQrekiaS8MC
	 7sVjQmp7oKn1iOfN/YhREDHEiwQ5xw5IcIsy4O34+0S9MDAyv8Y2C/hAC69/I9TnOzpF5
	 9qR+urSTGDftppV0NhhCpvUSfH8V/YfqQc5AFTcEsr4ugsruRaSYaoAHdjrqv82dysY1c
	 W+VrpOlOf3lGMGfUc/SEsuZ50s01iHkHoWKbxBrV4t43+kUG+9CJKjoxqCNSIZqShKtiI
	 KD5bwHbDXxIeZP4Jqm63YbQQIYBngqRUvMjq8Z0ri/z53FW91adZOLdeL1KusrM3K/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266813;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wCiwfGNd+jUEAfJE3AEQRAT/o3Ox81maDtju7R8ODrE=;
	b=uYhPTSVFoX9IQUtNIZptOZtScNvCbGF3Tdm9aKgRKYtO924POd0qYflo3pwalwKph+kd
	 G6uIydm+O7qpciFNVOmdy/0H8fKAoRHiG+4s4B2FSkP9otF3H/IvSXQUtkyMLXWIXcS1w
	 pbHMXb3JR6IFKUoPWGQVrNRwRUJmyTluAffZO7U2Brcz+gVWFvqy46Rf0zMelXVUFNrkB
	 KfG49LFv9uPJiassauhhXNbYY1etXzhlkH7bDTOGwK55tVcAsIhnUOG5fYFGrhJRVyjs/
	 blOKhhl4nvE5SHrmUHqeOfeiaZX/idCQvb71ba29/7nDUorJfBwU6IZhHwcXfW1m3rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvJl+u4p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D16A606A336;
	Mon, 14 Dec 2026 16:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvJl+u4p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C60651F00936;
	Mon, 14 Dec 2026 16:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266813;
	bh=wCiwfGNd+jUEAfJE3AEQRAT/o3Ox81maDtju7R8ODrE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AvJl+u4p2UY6db72aOFN/TBvXb6Ha3Wx8jWI6fxM1fFaaNk7x/9bjaVDLfb8+JXyv
	 CrNTZX0sIszW+ki/xACfFiLvt17nmWxavdu0oKNHFrQ+bUq/h6fIREsLet7INAJt1q
	 noXnz0rqASj/D0Tdwz8snlUATZCmTIoRYbvSA8jVQrBf+yOztGVcuDrKkRuMwcHdtH
	 xE6sKEpEaNdoSRhzOXUBy7c0VSMkhQpHTNsV+cZ/T0Wq+TGp5H56mcKpN+g658d/1o
	 XAIrax03zDA+oemwtiaZo3NhiwC2Cm/TAkiPnGit7To/CNlRSUsxvg9J13TTzPq0Lg
	 q/llnpIGFff4Q==
Subject: Re: [PATCH net v6 3/4] octeontx2-af: Validate channel range in NIX
 backpressure requests
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 rkudurumalla@marvell.com, sgoutham@marvell.com, rkannoth@marvell.com,
 gakula@marvell.com, sbhatta@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org
Date: Mon, 14 Dec 2026 16:46:52 +0000
Message-ID: <179726681237.3136.16530440761231549792@kernel.org>
In-Reply-To: <20261210160712.2112829-4-nshettyj@marvell.com>
References: <20261210160712.2112829-4-nshettyj@marvell.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 2 (2) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new range check in nix_bp_enable() and nix_bp_disable() does
  not stop a CGX function from touching channels it does not own.
- [Medium] For CGX functions, the new ownership bound in nix_bp_enable()
  and nix_bp_disable() is the software BPID-reservation constant…
- [Medium] nix_bp_enable() and nix_bp_disable() read req->chan_base and
  req->chan_cnt from the mailbox request several times: in the new range…

Pre-existing issues:
- [High] In nix_bp_disable(), the LBK branch frees a BPID taken from
  NIX_AF_RX_CHANX_CFG with no BIT(16), range or ownership check: bpid =…
- [Medium] nix_bp_enable() allocates one more LBK BPID than it programs.
- [Medium] SDP functions can enable backpressure but cannot disable it.
- [Low] The comment in rvu_nix_get_bpid() describes 16 channels/BPIDs per
  LMAC: 'cgx(0)_lmac(0)_chan(0 - 15) = bpid(0 - 15)',…

--

octeontx2-af: Validate channel range in NIX backpressure requests

This patch adds a range check to nix_bp_enable() and nix_bp_disable() for
the chan_base and chan_cnt values in the mailbox request. CGX requests are
bounded by NIX_BPIDS_PER_LMAC and LBK/SDP requests by pfvf->rx_chan_cnt.
Out-of-range requests are rejected with NIX_AF_ERR_INVALID_BPID_REQ before
any BPID is allocated or any register is written.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> index 7d5d090df80af..153a41ce791c0 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> @@ -630,6 +630,14 @@ static int nix_bp_disable(struct rvu *rvu,
>  		return err;
>  
>  	bp = &nix_hw->bp;
> +	/* CGX may use up to NIX_BPIDS_PER_LMAC channels (PFC) */
> +	if (type == NIX_INTF_TYPE_CGX) {
> +		if ((u32)req->chan_base + req->chan_cnt > NIX_BPIDS_PER_LMAC)
> +			return NIX_AF_ERR_INVALID_BPID_REQ;

[Severity: Medium]
Is NIX_BPIDS_PER_LMAC the right ownership bound for CGX channels? It is the
software BPID reservation per LMAC, not the hardware channel stride.

With programmable channels, rvu_nix_chan_cgx() lays out CGX channels using
the per-LMAC count read from NIX_AF_CONST[7:0]:

	return rvu->hw->cgx_chan_base +
		(cgxid * hw->lmac_per_cgx + lmacid) * cgx_chans + chan;

rvu_set_channels_base() packs the LMAC ranges back to back, and nothing
checks that cgx_chans >= NIX_BPIDS_PER_LMAC.

If a part reports fewer than 8 channels per LMAC, rx_chan_base +
req->chan_base + i would run into the next LMAC's channels, which belong to
another PF. This loop would then clear BP_ENA on those channels, and
nix_bp_enable() would program BP_ENA/BPID on them.

I couldn't tell whether any supported silicon reports fewer than 8. On CN9K,
with a fixed 16 channels per LMAC, this cannot happen. Should the bound also
take the hardware per-LMAC channel count into account?

> +	} else if ((u32)req->chan_base + req->chan_cnt > pfvf->rx_chan_cnt) {
> +		return NIX_AF_ERR_INVALID_BPID_REQ;
> +	}

[Severity: Medium]
This is a pre-existing issue, but can the SDP case of this else branch ever
run in nix_bp_disable()?

When the early return earlier in the function is evaluated, type is still
NIX_INTF_TYPE_CGX:

	type = is_lbk_vf(rvu, pcifunc) ? NIX_INTF_TYPE_LBK : NIX_INTF_TYPE_CGX;
	if (!is_pf_cgxmapped(rvu, pf) && type != NIX_INTF_TYPE_LBK)
		return 0;

	if (is_sdp_pfvf(rvu, pcifunc))
		type = NIX_INTF_TYPE_SDP;

is_pf_cgxmapped() explicitly excludes SDP PFs, so an SDP PF/VF gets 0 back
before any register is written.

nix_bp_enable() sets the SDP type before its version of this check, and it
does set BP_ENA/BPID on SDP channels. As a result, BP_ENA seems to stay set
on SDP RX channels after a NIX_BP_DISABLE that returns success.

> +
>  	chan_base = pfvf->rx_chan_base + req->chan_base;
>  	for (i = 0; i < req->chan_cnt; i++) {

[Severity: Medium]
Can req->chan_base and req->chan_cnt change between the new check and their
use here?

They are read from the mailbox request in the range check, again for
chan_base, and again for the loop bound on every iteration. In
nix_bp_enable() they are also read inside rvu_nix_get_bpid() and in the
response loop.

If the requester changes the mailbox memory while the AF is processing the
message, the values used to index NIX_AF_RX_CHANX_CFG may not be the ones
that were validated.

The later commit in this series, "octeontx2-af: Fix BPID allocation and
release in NIX backpressure", takes one READ_ONCE() snapshot of chan_base,
chan_cnt and bpid_per_chan and uses the local copies throughout. Could that
snapshot be done in this patch, so the new check works on its own?

>  		chan = chan_base + i;

[Severity: High]
This isn't a bug introduced by this patch, but the LBK branch later in this
loop frees a BPID read straight from the register:

		if (type == NIX_INTF_TYPE_LBK) {
			bpid = cfg & GENMASK(8, 0);
			mutex_lock(&rvu->rsrc_lock);
			rvu_free_rsrc(&bp->bpids, bpid - bp->free_pool_base);

It does not check BIT(16), the BPID range or ownership, and rvu_free_rsrc()
does an unchecked __clear_bit(id, rsrc->bmap).

An LBK VF sending chan_base=0, chan_cnt=1 passes the new check. If the BPID
field in NIX_AF_RX_CHANX_CFG is 0, or any value below free_pool_base, does
the negative index clear a bit outside the bpids bitmap? A repeated
NIX_BP_DISABLE would also free the same BPID twice.

The later commit "octeontx2-af: Fix BPID allocation and release in NIX
backpressure" replaces this code with nix_bp_chan_disable() and
nix_bp_free_lbk_bpid(). Those check BIT(16), the free-pool range and fn_map
ownership before freeing.

> @@ -781,6 +789,14 @@ static int nix_bp_enable(struct rvu *rvu,
>  	if (err)
>  		return err;
>  
> +	/* CGX may use up to NIX_BPIDS_PER_LMAC channels (PFC) */

[Severity: Low]
This isn't a bug introduced by this patch, but the comment in
rvu_nix_get_bpid() still describes 16 channels/BPIDs per LMAC:

	 * cgx(0)_lmac(0)_chan(0 - 15) = bpid(0 - 15)
	 * cgx(0)_lmac(1)_chan(0 - 15) = bpid(16 - 31) ....
	 * cgx(1)_lmac(0)_chan(0 - 15) = bpid(64 - 79) ....

The code there and the new check both use NIX_BPIDS_PER_LMAC, which is 8.

> +	if (type == NIX_INTF_TYPE_CGX) {
> +		if ((u32)req->chan_base + req->chan_cnt > NIX_BPIDS_PER_LMAC)
> +			return NIX_AF_ERR_INVALID_BPID_REQ;
> +	} else if ((u32)req->chan_base + req->chan_cnt > pfvf->rx_chan_cnt) {
> +		return NIX_AF_ERR_INVALID_BPID_REQ;
> +	}
> +
>  	bpid_base = rvu_nix_get_bpid(rvu, req, type, chan_id);

[Severity: Medium]
This is a pre-existing issue, but does nix_bp_enable() leak an LBK BPID on
every call?

bpid_base is allocated before the loop. rvu_nix_get_bpid() is then called
again at the end of every iteration, including the last one:

		chan_id++;
		bpid = rvu_nix_get_bpid(rvu, req, type, chan_id);

For LBK, each call does rvu_alloc_rsrc(&bp->bpids), so one more BPID is
allocated than is programmed. A BPID is also allocated when chan_cnt == 0.

nix_bp_disable() then clears fn_map/ref_cnt for every BPID the function owns
but frees only one bitmap bit. After that, rvu_nix_flr_free_bpids() can no
longer reclaim the extra ones, and repeated enable/disable cycles would
eventually exhaust the shared LBK BPID pool.

The later commit "octeontx2-af: Fix BPID allocation and release in NIX
backpressure" allocates exactly one BPID per programmed channel. It also
returns early for chan_cnt == 0, unwinds on failure and frees only the owned
BPID.

>  	chan_base = pfvf->rx_chan_base + req->chan_base;

[Severity: High]
Can a CGX function still reach channels it does not own through this path?

For CGX, the new check only bounds the offset (req->chan_base +
req->chan_cnt <= NIX_BPIDS_PER_LMAC). Nothing confirms that
pfvf->rx_chan_base has been set up for the caller.

nix_get_struct_ptrs() only requires pfvf->nixlf:

	if (!pfvf->nixlf || *blkaddr < 0)
		return NIX_AF_ERR_AF_LF_INVALID;

That flag is set at ATTACH_RESOURCES time in rvu_update_rsrc_map(). For CGX,
rx_chan_base, rx_chan_cnt and cgx_lmac are only written by
nix_interface_init(), which runs from NIX_LF_ALLOC:

	pfvf->rx_chan_base = rvu_nix_chan_cgx(rvu, cgx_id, lmac_id, 0);

rvu->pf and rvu->hwvf are allocated zeroed, so these fields stay 0 until
NIX_LF_ALLOC runs.

A CGX-mapped PF or VF could then do:

ATTACH_RESOURCES (pfvf->nixlf = true)
NIX_BP_ENABLE or NIX_BP_DISABLE with chan_base=0, chan_cnt<=8, no NIX_LF_ALLOC
  nix_get_struct_ptrs() succeeds
  CGX range check passes
  chan_base = 0 + req->chan_base
  read-modify-write of NIX_AF_RX_CHANX_CFG(0..7)

On both silicon variants channels 0..7 are LBK channels (NIX_CHAN_LBK_CHX(0,
0) is 0, and hw->lbk_chan_base is NIX_CHAN_LBK_CHX(0, 0) in
rvu_set_channels_base()). Enable would set BP_ENA and program CGX0/LMAC0's
BPID on them, because rvu_nix_get_bpid() uses the zeroed cgx_lmac. Disable
would clear BP_ENA on them.

This looks like the cross-function NIX_AF_RX_CHANX_CFG access the commit
message says is now rejected. The LBK/SDP branch is only safe here because
rx_chan_cnt == 0 rejects any non-zero count.

The later commit "octeontx2-af: Fix BPID allocation and release in NIX
backpressure" keeps the same constant-only CGX bound, so the problem seems
to remain at the end of the series. Should the CGX path also make sure the
caller's channels have been set up, for example by checking that
NIX_LF_ALLOC has run, before using rx_chan_base?

>  	bpid = bpid_base;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210160712.2112829-1-nshettyj%40marvell.com
