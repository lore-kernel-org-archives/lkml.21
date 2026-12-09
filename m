Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842489;
	b=EicXeOHks3SENP0W/DV9M0MJOAlubKHjkqJ/Gk00YKKesaB8TlG++fIUOZH9wrEmWcHo
	 itV7qmsBp3fsAyfuMZrCxlhlOYfDlXZ7xJvE5kTaUC201yiG6sdYjROx25fUq/A8gWtaZ
	 Y7cKfoVQQUApTESqRj7/V5tRtK9tCmf/HEohyt825eAe2976msY9rc6ZBNCmcbdzdERQ/
	 QF1gU7BxLgCH+ufPGdhfL3HV2f51XtYTLdVw5ztTBUHqUM5ZMnNQusiRUFYG0UHUhtDM5
	 QCtC9dqSzYBF3E+B0vIhs5mgJuNsUxjNMYykoAZ7NDUpzJIAqZTsYyD+XGZb2e0zVBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842489;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0c5fkOLSdHYI/2Bi1Uuu3UVEGel0163oJFCLY9yGQ1I=;
	b=HAO5hxbWAkUzwiwoPBkkhNPKZ2OpSLOkgvTP7IOA8RCeRaRlpF4n5JG3AjMNmGN7a60C
	 ClJI0CY1ACaZEd5cyZDQ7HWe8PfMAU+17E8DpELc5Epc595cT00twSVMcEai7nMZvRxf7
	 vZy1F0u/tgtzS5CzMii37v5ZcJzWkHaxwIykp8zCV6W5Qt+v/DjwZRVo6m/Nhze5mLqoK
	 aTtmTjpnwbanCURHZ/BZt4Am1BGOtwNi2yMvkqhxpSXjfwSVHWVlTj0AR6ROBOzh06nAz
	 jH4jTv6/YfbaK/MpqyUtwgfGZbpRa2QJ3E3BfMeliK54I0DRHQR8GSg2+N0iR285pkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mct2BBbq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9A0606A687;
	Wed,  9 Dec 2026 18:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mct2BBbq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480231F00A13;
	Wed,  9 Dec 2026 18:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842489;
	bh=0c5fkOLSdHYI/2Bi1Uuu3UVEGel0163oJFCLY9yGQ1I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Mct2BBbqbREU+n55KFn/DuliAro2Aewj0yfwFYxptjlSwrXubblmlhfGEwCOwNXR3
	 HhVNp8GkGFABUPXEzqABBa7Xmu/XwALoNJX6kj9PFjTrf7fSmTVvC4rJGFoVvv1YJD
	 jhin9aaYsTjVv95bjbRJ8EdRya7OuDUbI3DbRbA5YYTfR/y/l+Zh583/nasotIUpfj
	 eFayeQLc1cx7bO61yimYf0K+1ZHG3U4MUguJ5qeQ5oXSPYXg0zOk5HyIT/0aiTcy0S
	 WHkXC/zaaM3uk8z8VTtAiLAk2CKi56V1NkDwc+4wXJ5xVGzaoN7WRWsKTuGFMlLnbV
	 z1jGSjfHJMFYA==
Subject: Re: [PATCH net v5] octeontx2-af: Fix BPID leaks in NIX backpressure
 enable/disable
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 rkudurumalla@marvell.com, sgoutham@marvell.com, rkannoth@marvell.com,
 gakula@marvell.com, sbhatta@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org
Date: Wed, 09 Dec 2026 18:54:47 +0000
Message-ID: <179684248784.3148.9738214999043774611@kernel.org>
In-Reply-To: <20261207035221.1170815-1-nshettyj@marvell.com>
References: <20261207035221.1170815-1-nshettyj@marvell.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] An LBK VF can still leak LBK BPIDs by sending repeated
  NIX_BP_ENABLE / NIX_CPT_BP_ENABLE requests on a channel that is…
- [Medium] nix_bp_chan_disable() decides which LBK BPID to release by
  reading NIX_AF_RX_CHANX_CFG[8:0] without checking whether BP_ENA (bit…
- [Medium] FLR reclaim is the fallback this patch relies on for LBK
  BPIDs.
- [Low] The subject 'octeontx2-af: Fix BPID leaks in NIX backpressure
  enable/disable' undersells what the patch does, and the patch combines…

--

octeontx2-af: Fix BPID leaks in NIX backpressure enable/disable

This patch reworks nix_bp_enable() and nix_bp_disable() so that LBK
BPIDs are allocated once per programmed channel, allocated up front with
rollback on failure, and released on disable only when owned by the
requesting pcifunc. It also adds channel range validation, snapshots the
mailbox request fields with READ_ONCE(), and replaces the u16 channel
loop that could wrap.

> octeontx2-af: Fix BPID leaks in NIX backpressure enable/disable

[Severity: Low]
This isn't a bug, but the subject only talks about BPID leaks. Besides
the leak, the patch also:

  - fixes an out-of-bounds __clear_bit() in nix_bp_disable() for a
    register BPID below free_pool_base, such as the reset value 0
  - fixes a mailbox handler infinite loop when the u16 chan wrapped
    past 0xFFFF
  - adds channel range validation that rejects requests which used to
    succeed
  - adds error checking for the NIX block lookup in nix_bp_enable()

Could these be split into separate patches, each with its own subject
and Fixes tag, so they can be reviewed and backported independently?

> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> index 199723d5ec947..0b5f4c1d03155 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c

[ ... ]

> @@ -599,18 +600,61 @@ static u16 nix_get_channel(u16 chan, bool cpt_link)
>  	return cpt_link ? chan | BIT(11) : chan;
>  }
>  
> +static void nix_bp_free_lbk_bpid(struct rvu *rvu, struct nix_bp *bp,
> +				 u16 bpid, u16 pcifunc)
> +{
> +	int idx;
> +
> +	/* Skip channels never enabled (reset value 0) or not using an LBK bpid */
> +	if (bpid < bp->free_pool_base ||
> +	    bpid >= bp->free_pool_base + bp->bpids.max)
> +		return;
> +
> +	idx = bpid - bp->free_pool_base;
> +
> +	/* Only release the bpid if it is owned by this function. */
> +	mutex_lock(&rvu->rsrc_lock);
> +	if (bp->fn_map[idx] == pcifunc) {
> +		rvu_free_rsrc(&bp->bpids, idx);
> +		bp->fn_map[idx] = 0;
> +		bp->ref_cnt[idx] = 0;
> +	}
> +	mutex_unlock(&rvu->rsrc_lock);
> +}
> +
> +static void nix_bp_chan_disable(struct rvu *rvu, struct nix_bp *bp,
> +				int blkaddr, u16 chan, bool cpt_link,
> +				int type, u16 pcifunc)
> +{
> +	u16 chan_v = nix_get_channel(chan, cpt_link);
> +	u64 cfg;
> +
> +	cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
> +	rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
> +		    cfg & ~BIT_ULL(16));
> +
> +	if (type != NIX_INTF_TYPE_LBK)
> +		return;
> +
> +	nix_bp_free_lbk_bpid(rvu, bp, cfg & GENMASK_ULL(8, 0), pcifunc);

[Severity: Medium]
Can this free a BPID that the channel no longer holds? The write above
clears only BIT(16) and leaves the old BPID in cfg[8:0]. The release
here then runs without checking whether BIT(16) was set in cfg.

nix_bp_free_lbk_bpid() checks only the pool range and fn_map[idx] ==
pcifunc. It has no way to tell whether this channel still owns the
BPID.

Take an LBK VF A that has a link channel and a CPT channel
(chan | BIT(11)):

  NIX_BP_ENABLE        link reg = P | ENA, pool index 0 allocated
  NIX_BP_DISABLE       link reg = P (ENA clear), P freed
  NIX_CPT_BP_ENABLE    rvu_alloc_rsrc() returns index 0 again,
                       CPT reg = P | ENA, fn_map[0] = A
  NIX_BP_DISABLE       link reg still reads P, ownership check
                       passes, P is freed
  LBK VF B enables BP  B is given P

After this sequence, A's CPT channel and B's channel are both armed with
P. The allocator records P as held only by B.

Redundant disables happen in normal use: otx2_init_hw_resources() calls
otx2_nix_cpt_config_bp(pf, false) unconditionally.

Would it make sense to release the BPID only when cfg & BIT_ULL(16) is
set, or to clear cfg[8:0] on disable, or both?

> +}
> +
>  static int nix_bp_disable(struct rvu *rvu,
>  			  struct nix_bp_cfg_req *req,
>  			  struct msg_rsp *rsp, bool cpt_link)

[ ... ]

> @@ -629,26 +673,19 @@ static int nix_bp_disable(struct rvu *rvu,
>  		return err;
>  
>  	bp = &nix_hw->bp;
> -	chan_base = pfvf->rx_chan_base + req->chan_base;
> -	for (chan = chan_base; chan < (chan_base + req->chan_cnt); chan++) {
> -		chan_v = nix_get_channel(chan, cpt_link);
> -		cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
> -		rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
> -			    cfg & ~BIT_ULL(16));
>  
> -		if (type == NIX_INTF_TYPE_LBK) {
> -			bpid = cfg & GENMASK(8, 0);
> -			mutex_lock(&rvu->rsrc_lock);
> -			rvu_free_rsrc(&bp->bpids, bpid - bp->free_pool_base);
> -			for (bpid = 0; bpid < bp->bpids.max; bpid++) {
> -				if (bp->fn_map[bpid] == pcifunc) {
> -					bp->fn_map[bpid] = 0;
> -					bp->ref_cnt[bpid] = 0;
> -				}
> -			}
> -			mutex_unlock(&rvu->rsrc_lock);
> -		}

[Severity: Medium]
The commit message counts on FLR to reclaim any LBK BPIDs that are not
released here ("so FLR could no longer reclaim the rest"). Does that
reclaim still run if the VF detaches its NIX LF before the FLR?

rvu_nix_flr_free_bpids() returns early when nix_get_struct_ptrs()
fails:

rvu_nix.c:rvu_nix_flr_free_bpids() {
	...
	err = nix_get_struct_ptrs(rvu, pcifunc, &nix_hw, &blkaddr);
	if (err)
		return;
	...
}

nix_get_struct_ptrs() returns NIX_AF_ERR_AF_LF_INVALID when
!pfvf->nixlf. rvu_update_rsrc_map() clears that flag on detach:

	pfvf->nixlf = attach ? true : false;

nix_bp_disable() fails the same way once nixlf is false.

So if an LBK VF enables BP and then sends detach_resources before FLR,
its BPIDs stay allocated, with fn_map pointing at that VF, until the AF
driver is reloaded.

There is a second gap. Neither FLR nor NIX LF teardown clears BIT(16) in
NIX_AF_RX_CHANX_CFG. A BPID freed by rvu_nix_flr_free_bpids() can
therefore stay armed on the old channel and later be given to another
function. Is that intended?

> +	/* CGX may use up to NIX_BPIDS_PER_LMAC channels (PFC) */
> +	if (type == NIX_INTF_TYPE_CGX) {

[ ... ]

> @@ -771,37 +821,57 @@ static int nix_bp_enable(struct rvu *rvu,

[ ... ]

> +	chan_base = pfvf->rx_chan_base + req_base;
> +
> +	/* Get all bpids first so a failure leaves the channels untouched */
> +	for (i = 0; i < req_cnt; i++) {
> +		bpid = rvu_nix_get_bpid(rvu, pcifunc, type, req_base, req_cnt,
> +					bpid_per_chan, i);
>  		if (bpid < 0) {

[ ... ]

> +	for (i = 0; i < req_cnt; i++) {
> +		chan = chan_base + i;
> +		bpid = bpids[i];
>  		chan_v = nix_get_channel(chan, cpt_link);
>  
>  		cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
>  		cfg &= ~GENMASK_ULL(8, 0);
>  		rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
>  			    cfg | (bpid & GENMASK_ULL(8, 0)) | BIT_ULL(16));

[Severity: High]
Does this still leak an LBK BPID when NIX_BP_ENABLE or
NIX_CPT_BP_ENABLE is sent again for a channel that is already enabled?

For NIX_INTF_TYPE_LBK, rvu_nix_get_bpid() always takes a fresh bit from
the pool:

	bpid = rvu_alloc_rsrc(&bp->bpids);
	...
	bp->fn_map[bpid] = pcifunc;
	bp->ref_cnt[bpid]++;

The write here then masks off the BPID already programmed in cfg[8:0]
and never releases it.

nix_bp_chan_disable() now frees only the BPID it reads back from the
register. The overwritten BPID therefore stays allocated and owned by
the VF, and only rvu_nix_flr_free_bpids() can reclaim it.

A VF that keeps sending enable with chan_base = 0 and chan_cnt = 1 can
drain the LBK free pool (bpids.max = max_bpids - free_pool_base) until
rvu_alloc_rsrc() returns -ENOSPC. Every LBK function on the NIX block
shares that pool, so the other LBK VFs would then fail BP enable with
NIX_AF_ERR_INVALID_BPID.

Backpressure on the re-enabled channel also stops working. Auras and
CQs set up with the BPID from the earlier response still assert the old
BPID, but the channel now listens on the new one.

The commit message says "every NIX_BP_ENABLE request leaked one BPID".
Isn't the same leak still reachable through repeated enables?

Could nix_bp_enable() check BIT(16) and cfg[8:0] first? If they hold an
LBK pool BPID owned by pcifunc, it could reuse or release that BPID, or
reject the request.

>  	}
> -	rsp->chan_cnt = req->chan_cnt;
> +	rsp->chan_cnt = req_cnt;
>  
>  	return 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207035221.1170815-1-nshettyj%40marvell.com
