Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266815;
	b=30QZ05YORO9oQPxON+GBB9dkXlMUD1nGi7ISiplaayo6Ks4bsg7nj6tG9Vw9dbIFjYwp
	 6pLhdTpdN9CKxeVEgdRNxJpH91jTD/gTBa31H23ps2H6RmoBA5FMVCW0HKso+SqlorZg+
	 Y+pFuAcefaCT6nIMvtWwPiw44G9T5zhVRrROO88ypCOSExbmxiEB57oke2UI+ge58VCiF
	 5/lx0OFKnc90YAn4HDAKUvZhFP8rhTbmYaF+sLPPAu6/x1oSCZPDNkUQJFeNFDJd/hwI9
	 6ujXTx96X4MmjPJJCpXNaux0DqDlBC0TvVXYTZL/8HbwatJHdN8zmgZ6XUSh+bAxWTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266815;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EUgC/iS760bFtZi50V/YkeJ45R4GRGfsaMQFrnstda8=;
	b=mTF4t6eOFTri/q/jAqfOH7f4Fq3UFP0p9M5yTPylPDOBEgUVZ4oszK6WziNT+Umn3ifS
	 A7PPr9pWkwr6EQBv4ftTSQ3M7FD1/IpOXjgS/fKSGUnlFVo5KWYqPZaSAaHARTUa0TLKB
	 3D00+PfxPZp5DRpP4EGHumkTSyU5DFT9hv6bbCoWXdBN/+OtctwT5LZbbwLQrRggnXHkQ
	 REqWuPCbfMR0xNPZpsDVMB/Xz8cJifHtpVrpYMDQne7Wgwc4EupWUBDDNTkgS6b6VXdQc
	 QomnQBdTPKPa0A9cuwEIKnMmZjkjancnlkjJCL/AKG5fcaX6ruGM90Zz2dZbnz8Ax2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYZmSTtp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCEE606A6A9;
	Mon, 14 Dec 2026 16:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYZmSTtp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212A31F0156B;
	Mon, 14 Dec 2026 16:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266814;
	bh=EUgC/iS760bFtZi50V/YkeJ45R4GRGfsaMQFrnstda8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kYZmSTtpS+yW/5FLk1Nk4AjSbrdr98D594s2XOc12sH6GpFhjsK3+DcobL4q4oCaj
	 /d6zYFofZ1MrSY/4kPwQEkGSeFD5f7ATYAaw0ondxte3hFJU2j9hJHAEE7O+zzLcGd
	 TdwAJboDZnjmfZ3i7QezAt3RDLU1cqUnMobiP8AJSkp0oEIZHwezsH0PJ6B5RndO+I
	 /QZfAlXdgZL0a5qzFiZ6vEkkM/sq9GEiNNGXAMGKhYBS9XaEE5tP9m6trf/dHoy4Xz
	 szeh9O+XhMkDqF5RxK96t59DHfqyvAAOGwm5z6rg+W53DyrNWbr8XEnVc/J7IQemS/
	 cPD52ByQQ/ZHA==
Subject: Re: [PATCH net v6 4/4] octeontx2-af: Fix BPID allocation and release
 in NIX backpressure
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 rkudurumalla@marvell.com, sgoutham@marvell.com, rkannoth@marvell.com,
 gakula@marvell.com, sbhatta@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org
Date: Mon, 14 Dec 2026 16:46:53 +0000
Message-ID: <179726681366.3136.12755008164878815817@kernel.org>
In-Reply-To: <20261210160712.2112829-5-nshettyj@marvell.com>
References: <20261210160712.2112829-5-nshettyj@marvell.com>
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

Critical: 0 · High: 2 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] nix_bp_enable() still leaks LBK BPIDs when it gets a
  NIX_BP_ENABLE or NIX_CPT_BP_ENABLE for a channel that already has…
- [High] The rewritten nix_bp_chan_disable() treats BIT(16) of
  NIX_AF_RX_CHANX_CFG plus fn_map ownership as proof that the BPID in…
- [Low] The commit message says the old out-of-bounds __clear_bit() in
  nix_bp_disable() is something 'an LBK VF could trigger', which…

--

octeontx2-af: Fix BPID allocation and release in NIX backpressure

This commit changes nix_bp_enable() to allocate one BPID per channel
before any channel register is written, and to report the BPID actually
programmed on each channel. nix_bp_disable() now frees only the BPID it
reads back from a channel, and only if backpressure is enabled there and
the caller owns that BPID. The commit also snapshots the request fields
with READ_ONCE() and treats chan_cnt == 0 as a no-op.

> - In nix_bp_disable(), release only the BPID read back from the
>   channel. Release it only if backpressure was enabled on the channel
>   (BIT(16) set in NIX_AF_RX_CHANX_CFG), the BPID lies in the LBK free
>   pool and it is owned by the requesting pcifunc. Previously a BPID
>   below free_pool_base (e.g. the reset value 0) caused an out-of-bounds
>   __clear_bit() that an LBK VF could trigger, a redundant disable could

[Severity: Low]

Does "that an LBK VF could trigger" understate how this was reached
before the patch? It reads as if a misbehaving VF were required. The
in-tree otx2 driver looks like it hits it during normal interface
bring-up.

otx2_open() -> otx2_init_hw_resources() always sends the CPT disable,
LBK VFs included:

drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c:otx2_init_hw_resources() {
	...
	/* Default disable backpressure on NIX-CPT */
	otx2_nix_cpt_config_bp(pf, false);

	/* Enable backpressure for CGX mapped PF/VFs */
	if (!is_otx2_lbkvf(pf->pdev))
		otx2_nix_config_bp(pf, true);
	...
}

If hw->cpt_links is non-zero, nix_bp_disable() does not return early.
The old code then called:

	rvu_free_rsrc(&bp->bpids, bpid - bp->free_pool_base);

for a CPT channel that was never enabled. Its BPID is the reset value,
so the index is negative.

The generic __clear_bit() turns that negative int into a huge unsigned
long bit number. The write would then most likely land at a wild address
and oops, rather than corrupt memory next to the bitmap.

Could the commit message name this trigger, so stable backporters can
judge urgency?

  otx2vf_open() -> otx2_open() -> otx2_init_hw_resources()
    -> otx2_nix_cpt_config_bp(pf, false)

This depends on cpt_links being non-zero on the affected silicon and on
the reset BPID being below free_pool_base. I have not confirmed either
of those.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> index 153a41ce791c0..0f74f114feb4f 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c

[ ... ]

> @@ -599,20 +600,61 @@ static u16 nix_get_channel(u16 chan, bool cpt_link)
>  	return cpt_link ? chan | BIT(11) : chan;
>  }
>  
> +static void nix_bp_free_lbk_bpid(struct rvu *rvu, struct nix_bp *bp,
> +				 u16 bpid, u16 pcifunc)
> +{

[ ... ]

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
> +	if (type != NIX_INTF_TYPE_LBK || !(cfg & BIT_ULL(16)))
> +		return;
> +
> +	nix_bp_free_lbk_bpid(rvu, bp, cfg & GENMASK_ULL(8, 0), pcifunc);
> +}

[Severity: High]

Can BIT(16) in NIX_AF_RX_CHANX_CFG be stale here after an FLR?

__rvu_flr_handler() calls rvu_nix_flr_free_bpids(). That returns every
LBK BPID the VF owns to the bitmap and clears fn_map, but leaves the
channel registers alone:

rvu_nix_flr_free_bpids() {
	...
	for (bpid = 0; bpid < bp->bpids.max; bpid++) {
		if (bp->fn_map[bpid] == pcifunc) {
			bp->ref_cnt[bpid]--;
			if (bp->ref_cnt[bpid])
				continue;
			rvu_free_rsrc(&bp->bpids, bpid);
			bp->fn_map[bpid] = 0;
		}
	}
	...
}

I could not find anything on the FLR or NIX LF teardown path that clears
BIT(16) or the BPID field on the VF's link or CPT channels.

Consider this sequence for an LBK VF:

  before FLR: link channel holds BPID X (pool idx 0) with BIT(16) set,
              CPT channel holds BPID Y
  FLR:        rvu_nix_flr_free_bpids() frees X and Y, registers unchanged
  re-attach:  NIX_CPT_BP_ENABLE
                rvu_alloc_rsrc() returns idx 0 again, so X is now
                programmed on the CPT channel with fn_map[X] == pcifunc
  then:       NIX_BP_DISABLE for the link channel
                nix_bp_chan_disable() reads stale cfg: BIT(16) set, BPID X
                nix_bp_free_lbk_bpid() sees fn_map[X] == pcifunc, frees X

X is now back in the free pool while the CPT channel still has it
programmed with backpressure enabled. Another LBK VF can then be handed
X. That VF's auras and CQs would throttle this VF's CPT channel.

This looks like the case the commit message says is fixed ("a redundant
disable could free a BPID still in use by another channel"). Ownership is
checked per pcifunc, not per channel. That means a stale register value
looks the same as a BPID the function currently has programmed on a
different channel.

Should the FLR path also clear backpressure on the function's channels?
Or should BPID ownership be tracked per channel?

[ ... ]

> @@ -784,48 +820,56 @@ static int nix_bp_enable(struct rvu *rvu,

[ ... ]

> -	for (i = 0; i < req->chan_cnt; i++) {
> -		chan = chan_base + i;
> +	for (i = 0; i < req_cnt; i++) {
> +		bpid = rvu_nix_get_bpid(rvu, pcifunc, type, req_base, req_cnt,
> +					bpid_per_chan, i);
>  		if (bpid < 0) {
>  			dev_warn(rvu->dev, "Fail to enable backpressure\n");
> +			if (type == NIX_INTF_TYPE_LBK)
> +				while (i--)
> +					nix_bp_free_lbk_bpid(rvu, bp,
> +							     bpids[i], pcifunc);
>  			return -EINVAL;
>  		}
>  
> +		bpids[i] = bpid & 0x3FF;
> +		rsp->chan_bpid[i] = ((req_base + i) & 0x7F) << 10 |
> +				    bpids[i];
> +	}
> +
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

Does this still leak LBK BPIDs when NIX_BP_ENABLE or NIX_CPT_BP_ENABLE
arrives for a channel that already has backpressure enabled?

For NIX_INTF_TYPE_LBK, rvu_nix_get_bpid() always takes a new entry from
the free pool:

	case NIX_INTF_TYPE_LBK:
		/* Alloc bpid from the free pool */
		mutex_lock(&rvu->rsrc_lock);
		bpid = rvu_alloc_rsrc(&bp->bpids);
		...
		bp->fn_map[bpid] = pcifunc;
		bp->ref_cnt[bpid]++;

nix_bp_enable() never checks BIT(16) or the BPID already in
NIX_AF_RX_CHANX_CFG. The second loop clears cfg[8:0] and writes the new
BPID, so the old one is dropped without a call to
nix_bp_free_lbk_bpid().

nix_bp_chan_disable() only frees the BPID it reads back from the
register. The overwritten BPID therefore stays set in the bitmap, with
fn_map == pcifunc, until rvu_nix_flr_free_bpids() runs at FLR.

Each repeated enable from an LBK VF (for example a guest or a VFIO/DPDK
driver) would remove chan_cnt entries from the pool that all LBK VFs on
the NIX block share. Once the pool is empty, rvu_nix_get_bpid() returns
NIX_AF_ERR_INVALID_BPID to other LBK VFs and nix_bp_enable() returns
-EINVAL.

The in-tree otx2 LBK VF never sends an enable. Still, the commit message
says "Fix the leak by allocating one BPID per programmed channel", and
this path leaks.

Should the enable path reuse the BPID already programmed on the channel,
or release it first?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210160712.2112829-1-nshettyj%40marvell.com
