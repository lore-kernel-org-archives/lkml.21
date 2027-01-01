Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798767505;
	b=TRN8WymHaqCalwlr60QO5/qOtRujQ/xwECd5aRb8D1HETvSD0cDxChxFk0a8TqSVe8nt
	 DR+upcZ5EaHFeQqlQY2AhWbVhQmDOu3KI4DiLjlZxH3eelDhNqvImD/MzBu5JytXEg6Ue
	 iwaqo81TDNy5D/EjjfISMlCyUiLLi4rPZw9TZ0D7GMQqYX0W8by/0ipwW4O01hwvLOxvg
	 IzNSC9b99fo7xcEGdpTQEM2uvCQE5TL/Eaya4RPrTMOLh5jqFF4f388ydyhI0mPmIIThS
	 dFrKJgISDUNOMgKfUv0WC2hI+Ah16DewYsCcU1qM6nevba6jNptIvtVNxzfD/dyO+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798767505;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zAFoyBE3sB790VXco3Ksk4GJ66T4UzbvrQW/2TUNXws=;
	b=3kU35WRCVGVgU6cCURXiBHOcFr9i8NmUE7AdK/zpG52svMso9cq54S1hp66GVb7q7jrA
	 LVs0F+Yg1u1dJ+csoyy3Xfmnm5WQbC/zYNmPPg90Fb2sSelACufaLMx+F/4mSNiJ61cWP
	 ijBLALD4zE2+LArw5D/3tPWb5wXQuaow/B6zCARETzEWj9JWuycmMXu6K4MxCxi9ZZT6l
	 hOAgf9yPrvgckMAhMqhANlStUmqx3pqe6Ezfp51KsDSWdKlWbqYGpw6O7qP+PGO8cfmo0
	 jxe6eSvNpPpR4u7le7rUgQ+E0DZwdeJWCTdHNGn9fvaBgPHrt2L8miJZ/HvmSap/AsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+Gyae3K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFCD606A31F;
	Fri,  1 Jan 2027 01:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+Gyae3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433871F000C4;
	Fri,  1 Jan 2027 01:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798767505;
	bh=zAFoyBE3sB790VXco3Ksk4GJ66T4UzbvrQW/2TUNXws=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h+Gyae3KnO6GLDn43OhIA5ZR6cJxIfvGthhNAi9otTFcxNltHRSWX4M0gz2eY6j8u
	 vEaeplJ9Z8oSY+nF+qwj93r5s2AZUPlxLxto7ovYVX9Kvn6jXj6dzcp+ORWIRm3okc
	 G2UbVGfSi7K7E2ZTggH/SqvFRDXzT3g0yqT4NsCF0zTXrTX3aZPuFR2XAOBdnmTFNO
	 NY8foY3krU8ALite9X1vSYVWKu8MwLQC6FBPsoKjA35NU7XqOZIZYc5vUYe/hK1yME
	 X9tz/wD2XMaDcliwZwbGHu/PcHNwB/7NsiUQ4pYAe2oRjyO7YwL22ILPrSo3i5bz0O
	 bWhR2elni5aIw==
Subject: Re: [PATCH net] octeontx2-af: Fix NPC MCAM resource double-free and
 reinit rollback
From: netdev-bot+sashiko@kernel.org
To: junlin_0118@163.com
Cc: sgoutham@marvell.com, rkannoth@marvell.com, gakula@marvell.com,
 sbhatta@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, sumang@marvell.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 01 Jan 2027 01:38:23 +0000
Message-ID: <179876750376.2435140.14737138344706340533@kernel.org>
In-Reply-To: <20261230133601.2637549-1-junlin_0118@163.com>
References: <20261230133601.2637549-1-junlin_0118@163.com>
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

Critical: 0 · High: 2 (2) · Medium: 1 (5) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch adds a new rsrc_lock -> mcam->lock nesting in
  rvu_af_dl_nix_maxlf_set() -> npc_mcam_rsrcs_init(), and the commit…
- [High] The patch swaps and frees the MCAM tables under mcam->lock, but
  rvu_mbox_handler_npc_delete_flow() writes…
- [Medium] The patch puts the block->lf.max writes in
  rvu_af_dl_nix_maxlf_set() under rvu->rsrc_lock, but rvu_probe() still…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  rvu_af_dl_nix_maxlf_set() still treats "no NIX LFs assigned" as proof…
- [High] This problem wasn't introduced by this patch, but
  rvu_mbox_handler_npc_mcam_alloc_entry() clamps req->ref_entry against…
- [Medium] This problem wasn't introduced by this patch, but the
  nix_maxlf get and set callbacks use different units.
- [Medium] This problem wasn't introduced by this patch, but on non-cn20k
  silicon a successful nix_maxlf change silently resets a previously…
- [Medium] This problem wasn't introduced by this patch, but
  rvu_npc_freemem() and npc_mcam_rsrcs_deinit() free the MCAM bitmaps…
- [Medium] This problem wasn't introduced by this patch, but when
  npc_mcam_rsrcs_init() fails during probe, the npc_err unwind in…
- [Medium] This problem wasn't introduced by this patch, but the
  npc_mcam_high_zone_percent devlink callbacks read and write the MCAM…

--

octeontx2-af: Fix NPC MCAM resource double-free and reinit rollback

This commit allocates new NPC MCAM tables into local variables, swaps them
in under mcam->lock, and clears freed pointers in npc_mcam_rsrcs_deinit() to
avoid double frees. The nix_maxlf devlink callbacks now hold rvu->rsrc_lock,
recheck that no NIX LFs are assigned, and restore block->lf.max when
npc_mcam_rsrcs_init() fails.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
> index c7c7230dc588a..f76ee090f0e8c 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
> @@ -1494,7 +1494,9 @@ static int rvu_af_dl_nix_maxlf_get(struct devlink *devlink, u32 id,
>  	struct rvu_devlink *rvu_dl = devlink_priv(devlink);
>  	struct rvu *rvu = rvu_dl->rvu;
>  
> +	mutex_lock(&rvu->rsrc_lock);
>  	ctx->val.vu16 = (u16)rvu_get_nixlf_count(rvu);
> +	mutex_unlock(&rvu->rsrc_lock);

[Severity: Medium]
This isn't a bug introduced by this patch, but do the nix_maxlf get and set
callbacks in rvu_devlink.c use different units?

rvu_af_dl_nix_maxlf_set() stores the value into each NIX block, and
rvu_af_dl_nix_maxlf_validate() checks it against each block's own limit:

	block->lf.max = ctx->val.vu16;

rvu_af_dl_nix_maxlf_get() returns the sum over all NIX blocks:

rvu_nix.c:rvu_get_nixlf_count() {
	...
	max += block->lf.max;
	...
}

On silicon with both NIX0 and NIX1, would setting N read back as 2*N?
Writing the default read-back value could also fail validation, because the
sum can exceed each per-block limit.

Documentation/networking/devlink/octeontx2.rst describes the parameter as
the maximum number of LFs in the NIX hardware block, which matches set but
not get.

>  
>  	return 0;
>  }
> @@ -1505,21 +1507,49 @@ static int rvu_af_dl_nix_maxlf_set(struct devlink *devlink, u32 id,
>  {
>  	struct rvu_devlink *rvu_dl = devlink_priv(devlink);
>  	struct rvu *rvu = rvu_dl->rvu;
> +	u16 old_max[MAX_NIX_BLKS];
>  	struct rvu_block *block;
>  	int blkaddr = 0;
> +	int err, i = 0;
>  
> -	npc_mcam_rsrcs_deinit(rvu);
> +	mutex_lock(&rvu->rsrc_lock);
>  	blkaddr = rvu_get_next_nix_blkaddr(rvu, blkaddr);
> -	while (blkaddr) {
> +	while (blkaddr && i < MAX_NIX_BLKS) {
> +		block = &rvu->hw->block[blkaddr];
> +		if (rvu_rsrc_free_count(&block->lf) != block->lf.max) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "NIX LFs already assigned, can't resize");
> +			err = -EPERM;
> +			goto unlock;
> +		}

[Severity: High]
This is a pre-existing issue, but is "no NIX LFs assigned" enough to show
that the MCAM tables are idle in rvu_af_dl_nix_maxlf_set()?

After this check, npc_mcam_rsrcs_init() in rvu_npc.c replaces the entry
bitmap, counter bitmap, ownership maps and refcounts with empty ones. It
does not carry over reservations or disable live hardware entries.

MCAM entries and counters can be live with no NIX LF attached:

- Exact-match drop rules installed at probe, before devlink is registered:

  rvu_npc_hash.c:rvu_npc_exact_init()
    rvu_npc_fs.c:npc_install_mcam_drop_rule()
      npc_mcam_rsrcs_reserve(rvu, blkaddr, mcam_idx);

- The AF-owned range cached by rvu_switch_enable() in rvu_switch.c:

	rswitch->start_entry = alloc_rsp.entry;

- Entries left by a PF/VF whose LF was detached without freeing them. This
  includes the window in rvu.c:__rvu_flr_handler() between
  rvu_detach_rsrcs() and rvu_npc_free_mcam_entries().

After a successful nix_maxlf change these are marked free, while the
hardware entries, mcam->mcam_rules, table->counter_idx[] and
rswitch->start_entry still refer to them.

Can they then be handed to another PF/VF? For the detached function case,
npc_mcam_free_all_entries() finds entries only through the map that was just
reset, so would those entries stay enabled in hardware?

	if (mcam->entry2pfvf_map[index] != pcifunc)
		continue;

rvu_af_dl_npc_mcam_high_zone_percent_validate() already refuses to resize
while entries are allocated:

	if (mcam->bmap_fcnt < mcam->bmap_entries) {

Could the nix_maxlf path make a similar check, covering counters as well?

> +		old_max[i++] = block->lf.max;
> +		blkaddr = rvu_get_next_nix_blkaddr(rvu, blkaddr);
> +	}
> +
> +	blkaddr = rvu_get_next_nix_blkaddr(rvu, 0);
> +	i = 0;
> +	while (blkaddr && i < MAX_NIX_BLKS) {
>  		block = &rvu->hw->block[blkaddr];
>  		block->lf.max = ctx->val.vu16;

[Severity: Medium]
Can rvu_probe() still read this lf.max value without rvu->rsrc_lock?

rvu_register_dl() calls devlink_register(), which makes nix_maxlf settable
before probe has finished. Later in probe, lf.max is read with no lock held:

rvu.c:rvu_probe() {
	...
	err = rvu_register_dl(rvu);
	...
	err = rvu_enable_sriov(rvu);
	...
	rvu_alloc_cint_qint_mem(rvu, &rvu->pf[RVU_AFPF], BLKADDR_NIX0,
				(rvu->hw->block[BLKADDR_NIX0].lf.max));
	...
}

If nix_maxlf is set in that window, the helper receives the changed value.
That may even be a provisional limit which the new rollback later reverts.

rvu_alloc_cint_qint_mem() in cn20k/mbox_init.c then uses it as the LF index
for the CINT and QINT context base registers:

	rvu_write64(rvu, blkaddr, NIX_AF_LFX_CINTS_BASE(nixlf),
		    (u64)pfvf->cq_ints_ctx->iova);

The helper returns early on OcteonTX2 and cn20k, and when the AF PF has no
NIX configuration, so this looks limited to other silicon such as CN10K. The
effect on the hardware could not be confirmed from the source.

Would it make sense to finish the LF-dependent setup before registering
devlink?

> +		i++;
>  		blkaddr = rvu_get_next_nix_blkaddr(rvu, blkaddr);
>  	}
>  
>  	blkaddr = rvu_get_blkaddr(rvu, BLKTYPE_NPC, 0);
> -	npc_mcam_rsrcs_init(rvu, blkaddr);
> +	err = npc_mcam_rsrcs_init(rvu, blkaddr);

[Severity: High]
Can this new nesting deadlock against paths that take the two locks in the
opposite order?

The commit message says the nix_maxlf callbacks hold rvu->rsrc_lock
"(keeping rsrc_lock -> mcam->lock order)". rvu_af_dl_nix_maxlf_set() now
holds rsrc_lock here while npc_mcam_rsrcs_init() takes mcam->lock.

Some mailbox handlers do the reverse:

rvu_npc.c:rvu_mbox_handler_npc_read_base_steer_rule() {
	...
	mutex_lock(&mcam->lock);
	...
	rc = nix_get_nixlf(rvu, pcifunc, &nixlf, NULL);
	...
}

nix_get_nixlf()
  rvu_get_lf()
    mutex_lock(&rvu->rsrc_lock);

The same order appears in cn20k/npc.c in
rvu_mbox_handler_npc_cn20k_read_base_steer_rule(), and in rvu_npc.c via:

rvu_mbox_handler_npc_mcam_write_entry()    <- takes mcam->lock
  npc_config_mcam_entry()
    npc_fixup_vf_rule()
      npc_get_default_entry_action()
        nix_get_nixlf()

These handlers already conflict with rvu_detach_rsrcs() ->
rvu_npc_clear_ucast_entry(), so the inversion is not entirely new, but this
adds another instance of it.

The window on the devlink path is narrow. The swap is reached only when no
NIX LF is assigned, and nix_get_nixlf() returns early if pfvf->nixlf is 0. A
hang needs the LF to be detached between that unlocked check and
rvu_get_lf() taking rsrc_lock. Lockdep can report the inversion without an
actual hang.

Could the reverse paths resolve the NIX LF before taking mcam->lock?

> +	if (err) {
> +		blkaddr = rvu_get_next_nix_blkaddr(rvu, 0);
> +		i = 0;
> +		while (blkaddr && i < MAX_NIX_BLKS) {
> +			block = &rvu->hw->block[blkaddr];
> +			block->lf.max = old_max[i++];
> +			blkaddr = rvu_get_next_nix_blkaddr(rvu, blkaddr);
> +		}
> +	}

[ ... ]

> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
> index 7fadd0e1329cb..f3b088d444fb6 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npc.c
> @@ -2358,19 +2358,37 @@ void npc_mcam_rsrcs_deinit(struct rvu *rvu)
>  	struct npc_mcam *mcam = &rvu->hw->mcam;
>  

[ ... ]

>  	kfree(mcam->entry2target_pffunc);
> +	mcam->entry2target_pffunc = NULL;

[Severity: High]
Can rvu_mbox_handler_npc_delete_flow() write to this array after it has been
freed, or through the NULL stored here?

The runtime swap in npc_mcam_rsrcs_init() relies on mcam->lock to exclude
users of the tables, but the delete handler writes to the array after
dropping that lock:

rvu_npc_fs.c:rvu_mbox_handler_npc_delete_flow() {
	...
	mutex_unlock(&mcam->lock);

	list_for_each_entry_safe(iter, tmp, &del_list, list) {
		u16 entry = iter->entry;

		/* clear the mcam entry target pcifunc */
		mcam->entry2target_pffunc[entry] = 0x0;
	...
}

The recheck for assigned NIX LFs does not seem to exclude this caller. The
handler has no is_nixlf_attached() check, and rvu_detach_block() removes only
the default unicast rule. A function that installs flows and then detaches
its resources without NIX_LF_FREE has no LF but still owns rules.

If that function sends NPC_DELETE_FLOW during a devlink nix_maxlf change,
the handler can load the old pointer before the kfree() and store after it,
or load NULL before the new pointer is published.

The unlocked store predates this patch, but would moving it into the
existing locked section be needed for the swap to be safe?

>  	kfree(mcam->counters.bmap);
> +	mcam->counters.bmap = NULL;
>  }

[Severity: Medium]
This is a pre-existing issue, but are the rvu_npc_mcam_rule objects still
linked on mcam->mcam_rules leaked at final teardown?

rvu_npc_freemem() calls npc_mcam_rsrcs_deinit() in rvu_npc.c, which frees
the bitmaps and maps, but neither function walks mcam->mcam_rules.

The AF-owned exact-match drop rules are allocated and linked on that list at
probe:

rvu_npc_hash.c:rvu_npc_exact_init()
  rvu_npc_fs.c:npc_install_mcam_drop_rule()
    rule = kzalloc_obj(*rule);
    ...
    rvu_mcam_add_rule()

On driver removal, rvu_remove() -> rvu_free_hw_resources() ->
rvu_npc_freemem() leaves them on the list, and rvu->hw, which holds the list
head, is then freed. The same applies to probe failures after
rvu_npc_exact_init() has installed any of these rules.

>  
>  int npc_mcam_rsrcs_init(struct rvu *rvu, int blkaddr)
>  {

[ ... ]

> @@ -2412,106 +2429,118 @@ int npc_mcam_rsrcs_init(struct rvu *rvu, int blkaddr)

[ ... ]

> -	mutex_init(&mcam->lock);
> +	mutex_lock(&mcam->lock);
> +	npc_mcam_rsrcs_deinit(rvu);
> +
> +	mcam->keysize = cfg;
> +	mcam->total_entries = total_entries;
> +	mcam->banks_per_entry = banks_per_entry;
> +	mcam->bmap_entries = bmap_entries;

[Severity: High]
This isn't a bug introduced by this patch, but can a runtime change of
mcam->bmap_entries make npc_mcam_alloc_entries() loop forever with
mcam->lock held?

rvu_mbox_handler_npc_mcam_alloc_entry() in rvu_npc.c clamps ref_entry and
checks for an attached NIX LF without holding mcam->lock:

	if (req->ref_entry > mcam->bmap_entries)
		req->ref_entry = mcam->bmap_entries;
	...
	if (!is_pffunc_af(pcifunc) && !is_nixlf_attached(rvu, pcifunc))
		return NPC_MCAM_ALLOC_DENIED;

	return npc_mcam_alloc_entries(mcam, pcifunc, req, rsp);

On non-cn20k silicon, raising nix_maxlf shrinks bmap_entries. If an FLR
detaches the requester's LF and the resize completes after these checks, the
stale ref_entry can exceed the new bmap_entries.

For a PF request with NPC_MCAM_HIGHER_PRIO, end is then ref_entry and this
u16 subtraction wraps:

rvu_npc.c:npc_mcam_alloc_entries() {
	...
	start = mcam->bmap_entries - start;
	end = mcam->bmap_entries - end;
	swap(start, end);
	...
}

The search starts past its end and finds nothing, and the retry condition
stays true on every pass:

	} else if ((req->ref_prio == NPC_MCAM_HIGHER_PRIO) &&
		   ((end - start) != req->ref_entry)) {
		start = 0;
		end = req->ref_entry;
		reverse = true;
		goto alloc;
	}

With NPC_MCAM_LOWER_PRIO the wrapped value becomes the search end, so can
the scan run past bmap_reverse when the request can't be satisfied inside
it?

The race needs an FLR and a devlink write in a short window. Could the clamp
and the attachment check be done after mcam->lock is taken?

> +	mcam->bmap_fcnt = bmap_entries;
> +
> +	/* Reserve 1/8th of MCAM entries at the bottom for low priority
> +	 * allocations and another 1/8th at the top for high priority
> +	 * allocations. cn20k does not need offsets to alloc mcam entries.
> +	 */
> +	if (!is_cn20k(rvu->pdev)) {
> +		mcam->nixlf_offset = bmap_entries;
> +		mcam->pf_offset = mcam->nixlf_offset + nixlf_count;
> +		mcam->lprio_count = bmap_entries / 8;
> +		if (mcam->lprio_count > BITS_PER_LONG)
> +			mcam->lprio_count = round_down(mcam->lprio_count,
> +						       BITS_PER_LONG);
> +		mcam->lprio_start = bmap_entries - mcam->lprio_count;
> +		mcam->hprio_count = mcam->lprio_count;
> +		mcam->hprio_end = mcam->hprio_count;
> +	}

[Severity: Medium]
This is a pre-existing issue, but does a successful nix_maxlf change
silently discard a previously configured npc_mcam_high_zone_percent?

On non-cn20k silicon, this block in npc_mcam_rsrcs_init() (rvu_npc.c) always
recomputes lprio_count, lprio_start, hprio_count and hprio_end from the
built-in split. Those fields are the only place the user's setting is kept:

rvu_devlink.c:rvu_af_dl_npc_mcam_high_zone_percent_set() {
	...
	mcam->hprio_count = (mcam->bmap_entries * percent) / 100;
	mcam->hprio_end = mcam->hprio_count;
	...
}

For example, setting npc_mcam_high_zone_percent to 50 and then setting
nix_maxlf before any LF is attached would put the zone back to the default.
The getter derives its value from hprio_count, so it would no longer report
50.

Neither octeontx2.rst nor an extack message mentions the reset. Should the
configured percentage be reapplied here, or the reset be documented?

[Severity: Medium]
This isn't a bug introduced by this patch, but should the
npc_mcam_high_zone_percent callbacks in rvu_devlink.c also take mcam->lock
when they access these zone fields?

rvu_af_dl_npc_mcam_high_zone_percent_set() updates four related fields one
after another with no lock:

	mcam->hprio_count = (mcam->bmap_entries * percent) / 100;
	mcam->hprio_end = mcam->hprio_count;
	mcam->lprio_count = (mcam->bmap_entries - mcam->hprio_count) / 2;
	mcam->lprio_start = mcam->bmap_entries - mcam->lprio_count;

npc_mcam_alloc_entries() in rvu_npc.c reads them under mcam->lock from
mailbox context. Can an allocation racing with the devlink write see a mix
of old and new values and search the wrong zone?

rvu_af_dl_npc_mcam_high_zone_percent_validate() also reads bmap_fcnt without
the lock, and the set callback does not recheck it. An allocation can land
between the two, so the zones may be resized while entries are in use.

> +
> +	mcam->bmap = bmap;
> +	mcam->bmap_reverse = bmap_reverse;

[ ... ]

>  free_bmap_reverse:
> -	bitmap_free(mcam->bmap_reverse);
> +	bitmap_free(bmap_reverse);
>  free_bmap:
> -	bitmap_free(mcam->bmap);
> +	bitmap_free(bmap);
>  
>  	return -ENOMEM;
>  }

[Severity: Medium]
This is a pre-existing issue, but when npc_mcam_rsrcs_init() returns this
error during probe, does rvu_setup_hw_resources() in rvu.c leak the block LF
bitmaps, the per-PF/VF MSI-X bitmaps and the MSI-X DMA mapping?

The unwind path does not release any of them:

rvu.c:rvu_setup_hw_resources() {
	...
npc_err:
	rvu_npc_freemem(rvu);
	rvu_fwdata_exit(rvu);
msix_err:
	rvu_reset_msix(rvu);
	return err;
}

rvu_reset_msix() only rewrites RVU_AF_MSIXTR_BASE. The bitmaps and the
mapping are released only by rvu_free_hw_resources(), and rvu_probe() skips
it for this failure:

	err = rvu_setup_hw_resources(rvu);
	if (err)
		goto err_put_ptp;

The err_put_ptp label is below err_hwsetup, which is where
rvu_free_hw_resources() is called.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230133601.2637549-1-junlin_0118%40163.com
