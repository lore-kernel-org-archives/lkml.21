Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041880;
	b=HXs6cUp4pUPuZpJmBO10L57a6fORS4TMwP5Jwui/iQKqkCB66XVBxzQq1IaStn4m4iPh
	 mKlL52U1ETwAu77hVRgJvWr38Tk4dCY3yzkpSYI8g8IrPY8pXf6XFDAiohVDPdfwnwAey
	 P04Jkhy9uA1M4SwDzOH9ts/idcpQc/0VFQVnppIa3TNkgpIYffbid/YduKakLtSdiZSH0
	 JSqsmm0sCemYNQWc7XtJM4AhBTWgoN9Ohumt9tG0qMuK7tVAFqhvjW47p89YxmNJSY1U7
	 Ohwo+mRQ7FzirCQMwI1QKN67DEqGJ29cqSQnfmoGrfQVBLXQiV57KH0QPmCxovGZGpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041880;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8EX1y9KfqcyWrfgmf6CVqBF5JdTXaUGw/UTGEMk5xZU=;
	b=AQTtE+t94ajE6qM8lGNyM9mk1p5D7b7VoH1YkFADNdeWpMwYcRYV2UimpqWGgn9WDjnC
	 4Eb9hThQkIkG72Zd/O1p1KDtHkGw9EmVDX8Iu+7zsMIcqGcm/NqPUvpqiLDxS9u5sDMRz
	 +f/Vw6UpsfkmgfaD2R88zRawfau2PYgs3ypvDNVArVYHHOkJq7nfIxelWCH2G7EaXp25C
	 NiW6WyWHBtRNx9G1/RvZMFONMo8tKq11foNtULHGgXy+tuOum8JXHjBy/tZ1XFaTxZb2g
	 R6tbmfSzlBQAOWqEK6bNrUPWl9mifLaV+PlEF4Mvwksc6Vl2Qubri2y8R7JCUYdPQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfgkjUu+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C16A606A33D;
	Wed, 23 Dec 2026 16:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfgkjUu+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E7911F000D9;
	Wed, 23 Dec 2026 16:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041880;
	bh=8EX1y9KfqcyWrfgmf6CVqBF5JdTXaUGw/UTGEMk5xZU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hfgkjUu+uZphv69x9VPN9lzRv4Ozi6m81LWzb+M+8fgalut3loCCMhMxV/A1QY41D
	 ancxTzrghs4zsATmaRSGvHdSOMzF3SnplCdnJFzdgxN7VehXfAHKu57P8IHGJGLj/s
	 fblxRyWLwmx6awTOpN4sdtU1GOY0L4CCuzUo6orYDU19WdU7IkxjPRN/kkJfPWfXcY
	 wlJRyDeY2YumG/Q8tRqDEO1JrKB7nyplClIgKAMc1xwTVp+KGEI7g3Dv6g4mv6yukl
	 v7VwLTj0vqCvzx0rjIDRRb9zaZstINKnMM36Xnf7uaEN5CqfJVXLhBZXjrBeWhM23q
	 aYdNi8XxZl9Ag==
Subject: Re: [PATCH net-next 2/2] net: ethernet: mtk_eth_soc: clear the PPE
 cache only while the PPE is idle
From: netdev-bot+sashiko@kernel.org
To: coderbri@gmail.com
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 pablo@netfilter.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Wed, 23 Dec 2026 16:04:38 +0000
Message-ID: <179804187898.179043.7676076727844618812@kernel.org>
In-Reply-To: <20261220-mtk-ppe-cache-flush-v1-2-a5451d7e5269@gmail.com>
References: <20261220-mtk-ppe-cache-flush-v1-2-a5451d7e5269@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 6 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mtk_ppe_cache_clear() now always calls
  mtk_ppe_cache_lock_reserved_line().
- [Medium] In mtk_ppe_cache_clear(), if mtk_ppe_cache_wait_idle() fails
  (CACHE_DBG bits 3:0 still busy after udelay(100) plus 10 retries), the…
- [Medium] Each mtk_ppe_cache_clear() call now busy-waits at least 100 us
  (udelay(100)), plus up to about 100 us in mtk_ppe_cache_wait_idle()…
- [Medium] MTK_PPE_FLOW_CFG_TYPES is commented as 'the enables of every
  flow type the PPE handles' and defined as GENMASK(15, 6) | GENMASK(24,…
- [Medium] mtk_ppe_cache_clear() now saves MTK_PPE_FLOW_CFG,
  MTK_PPE_TB_CFG and MTK_PPE_CACHE_CTL, writes reduced values, waits at…
- [Medium] The new idle-wait and line-lock handshake runs on every SoC
  with no netsys version gate; only the tag differs (0x3fff before v2).
- [Medium] net: mtk_eth_soc: reserved cache line tag 0x3fff collides with
  FOE entry on v1
- [Low] When the CACHE_CTL_REQ poll in mtk_ppe_cache_lock_reserved_line()
  times out, the function only logs and returns void.

--

net: ethernet: mtk_eth_soc: clear the PPE cache only while the PPE is idle

This commit changes mtk_ppe_cache_clear() to follow MediaTek's SDK
driver. It stops the PPE handling flows, waits for the cache to go idle,
disables the cache and the table scan, clears the cache, locks the
reserved cache line 0 again and then restores the saved state. It also
moves mtk_ppe_cache_enable() in mtk_ppe_start() so it runs after the PPE
is enabled.

> diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
> index 73dd42d47ebb7..e5bb918c84935 100644
> --- a/drivers/net/ethernet/mediatek/mtk_ppe.c
> +++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
> @@ -127,10 +127,84 @@ static int mtk_mib_entry_read(struct mtk_ppe *ppe, u16 index, u64 *bytes, u64 *p

[ ... ]

> +/* Line 0 of the cache is reserved and must not hold an entry: give it a tag
> + * no entry has, in the locked state. Clearing the cache releases it.
> + */
> +static void mtk_ppe_cache_lock_reserved_line(struct mtk_ppe *ppe)
> +{
> +	u32 tag = mtk_is_netsys_v2_or_greater(ppe->eth) ? 0x7fff : 0x3fff;

[Severity: Medium]
On netsys v1 (mt7621_data, mt7622_data and mt7623_data) this locks
line 0 with tag 0x3fff. Isn't 0x3fff a live FOE index on those SoCs?

MTK_PPE_ENTRIES is 1024 << MTK_PPE_ENTRIES_SHIFT, which is 16384.
mtk_ppe_start() programs MTK_PPE_TB_CFG_ENTRY_NUM with the same shift
on every SoC. Valid indices run from 0 to 0x3fff, and
MTK_PPE_HASH_MASK is 0x3fff.

mtk_ppe_init_foe_table() does not mark entry 0x3fff static. On MT7621
it only skips offsets 12, 25, 38, 51, 76, 89 and 102 of each
128-entry block, and 0x3fff is offset 127. On MT7622 and MT7623 it
skips nothing. A flow that hashes into the last bucket can be placed
in slot 0x3fff. mtk_ppe_check_skb() only rejects hashes above
MTK_PPE_HASH_MASK, so it accepts 0x3fff.

The comment above the function says line 0 gets "a tag no entry has".
If the cache tags lines by FOE index, would a lookup for slot 0x3fff
hit the locked line 0 instead of fetching the DRAM entry? This
function never writes line 0's data words. The PPE could then act on
whatever they hold, and the driver's view of that slot would no
longer match the hardware.

Only one slot out of 16384 is affected, and the commit message says
v1 is untested. Is 0x3fff really outside the v1 tag space? If the v1
tag field is only 14 bits wide, should mtk_ppe_init_foe_table()
reserve entry 0x3fff on v1 so that nothing is ever committed there?

[Severity: Medium]
The idle wait and the line lock handshake now run on every SoC. Only
the tag depends on the netsys version. They use CACHE_DBG (0x390),
CACHE_LINE_RW (0x328), CACHE_WDATA (0x32c) and CACHE_CTL_DATA_SEL. The
driver never touched any of these before this patch.

mt7621_data, mt7622_data and mt7623_data are netsys v1 with a non-zero
offload_version. The commit message says "Untested on SoCs before netsys
v2".

Suppose CACHE_DBG bits 3:0 read non-zero on v1. Would every teardown
then skip the cache clear and leave stale bound entries in the cache?

Suppose instead the LINE_RW/WDATA/REQ handshake works differently on v1.
Would every teardown then hit the one second atomic poll below while
holding ppe_lock?

Could this be gated on the netsys version until it has been verified on
v1 hardware?

> +	u32 val;
> +
> +	ppe_m32(ppe, MTK_PPE_CACHE_LINE_RW,
> +		MTK_PPE_CACHE_LINE_RW_LINE | MTK_PPE_CACHE_LINE_RW_OFFSET,
> +		FIELD_PREP(MTK_PPE_CACHE_LINE_RW_LINE, 0) |
> +		FIELD_PREP(MTK_PPE_CACHE_LINE_RW_OFFSET,
> +			   MTK_PPE_CACHE_LINE_OFFSET_TAG));
> +	ppe_clear(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_DATA_SEL);
> +	ppe_w32(ppe, MTK_PPE_CACHE_WDATA,
> +		FIELD_PREP(MTK_PPE_CACHE_WDATA_TAG, tag) |
> +		FIELD_PREP(MTK_PPE_CACHE_WDATA_STATE, MTK_PPE_CACHE_STATE_LOCK));
> +	ppe_m32(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_CMD,
> +		FIELD_PREP(MTK_PPE_CACHE_CTL_CMD, MTK_PPE_CACHE_CMD_WRITE));
> +	ppe_set(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_REQ);
> +
> +	if (readl_poll_timeout_atomic(ppe->base + MTK_PPE_CACHE_CTL, val,
> +				      !(val & MTK_PPE_CACHE_CTL_REQ),
> +				      10, MTK_PPE_WAIT_TIMEOUT_US))
> +		dev_err(ppe->dev, "PPE cache line write timed out");

[Severity: High]
Can this poll spin for a full second with BH disabled and ppe_lock held?

MTK_PPE_WAIT_TIMEOUT_US is 1000000. Until now it was only used with
sleeping polls (mtk_ppe_wait_busy() and mtk_ppe_mib_wait_busy()).

The commit message says this line write does not complete while the PPE
is disabled after mtk_ppe_stop(). mtk_ppe_stop() clears
MTK_PPE_GLO_CFG_EN and writes 0 to FLOW_CFG. It only invalidates the
hardware FOE entries, so the software mtk_flow_entry objects keep
entry->hash != 0xffff.

Consider a later teardown of such a flow, for example:

- a tc filter delete on a downed device
- nf_flowtable cleanup for an upper VLAN device whose NETDEV_DOWN comes
  after the real device's ndo_stop
- unregister

The call chain would be:

mtk_flow_offload_destroy()
  mtk_foe_entry_clear()
    spin_lock_bh(&ppe_lock)
    __mtk_foe_entry_clear()
      mtk_ppe_cache_clear()
        mtk_ppe_cache_lock_reserved_line()
          readl_poll_timeout_atomic(..., 10, MTK_PPE_WAIT_TIMEOUT_US)

mtk_eth_setup_tc_block_cb() only checks tc_can_offload(). It does not
check whether the device is running, so these destroys still go through.

For an L2 flow, __mtk_foe_entry_clear() recurses over every bound
subflow within the same lock hold:

	if (entry->type == MTK_FLOW_TYPE_L2) {
		...
		hlist_for_each_entry_safe(entry, tmp, head, l2_data.list)
			__mtk_foe_entry_clear(ppe, entry);
		return;
	}

With N subflows that becomes N seconds of atomic busy-wait, plus an
unratelimited dev_err() for each one. Could this trigger soft lockup and
RCU stall reports?

The comment this patch adds in mtk_ppe_start() states the same
precondition ("the cache may not complete the lock of its reserved line
until the PPE is enabled"). The teardown path does not check it. Before
this patch, mtk_ppe_cache_clear() was just two register writes.

> +}
> +
> +/* Drop every entry the PPE holds in its cache. The PPE must not be using the
> + * cache meanwhile: it stops handling flows, and the cache must go idle first.
> + */
>  static void mtk_ppe_cache_clear(struct mtk_ppe *ppe)
>  {
> +	u32 flow_cfg, tb_cfg, cache_ctl;
> +
> +	flow_cfg = ppe_r32(ppe, MTK_PPE_FLOW_CFG);
> +	ppe_w32(ppe, MTK_PPE_FLOW_CFG, flow_cfg & ~MTK_PPE_FLOW_CFG_TYPES);
> +	udelay(100);

[Severity: Medium]
Each call now busy-waits at least 100us here. It can wait up to about
another 100us in mtk_ppe_cache_wait_idle() and the line write poll. All
of that time every flow type is disabled in FLOW_CFG. On the teardown
path, every call holds the global ppe_lock taken with spin_lock_bh().

When an L2 flow is torn down, __mtk_foe_entry_clear() runs a full
quiesce and clear for each subflow that still has a valid hash, all
within one lock hold. Received traffic creates these subflows in
__mtk_ppe_check_skb():

	mtk_foe_entry_commit_subflow(ppe, entry, hash);

It creates one per unbound hash that matches the L2 flow, up to
MTK_PPE_ENTRIES (16384).

A sender on the bridged segment could vary its L3/L4 fields to create
many subflows. One L2 teardown might then hold ppe_lock with BH disabled
for about 1.6s. RX NAPI on other CPUs would spin on the same lock in
__mtk_ppe_check_skb() for that time.

__mtk_ppe_check_skb() and mtk_flow_entry_update_l2() set hash = 0xffff
before clearing, so only the teardown recursion multiplies the cost.

Would it be enough to invalidate all the subflows first and then clear
the cache once?

> +
> +	if (mtk_ppe_cache_wait_idle(ppe)) {
> +		dev_err_ratelimited(ppe->dev, "PPE cache busy, not cleared");
> +		goto out;
> +	}

[Severity: Medium]
If mtk_ppe_cache_wait_idle() fails, the CACHE_CTL_CLEAR pulse is skipped.
mtk_ppe_cache_clear() returns void, so the caller can't tell. By this
point __mtk_foe_entry_clear() has already invalidated the DRAM entry,
and it goes on to free the slot:

		hwe->ib1 |= FIELD_PREP(MTK_FOE_IB1_STATE, MTK_FOE_STATE_INVALID);
		dma_wmb();
		mtk_ppe_cache_clear(ppe);
		...
	entry->hash = 0xffff;

The cache may still hold the bound copy of this entry. Could the hardware
then keep forwarding the torn-down flow with stale rewrite and
destination info, while the driver treats the slot as free?

Nothing retries the clear. __mtk_foe_entry_commit() also does no cache
flush when it reuses an unbound slot. Before this patch the clear pulse
was unconditional.

The 9,600 teardown run in the commit message never hit this path, so
how often it happens is unclear.

> +
> +	tb_cfg = ppe_r32(ppe, MTK_PPE_TB_CFG);
> +	ppe_clear(ppe, MTK_PPE_TB_CFG, MTK_PPE_TB_CFG_SCAN_MODE);
> +	cache_ctl = ppe_r32(ppe, MTK_PPE_CACHE_CTL);
> +	ppe_clear(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_EN);
> +
>  	ppe_set(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_CLEAR);
>  	ppe_clear(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_CLEAR);
> +	mtk_ppe_cache_lock_reserved_line(ppe);
> +
> +	ppe_m32(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_EN,
> +		cache_ctl & MTK_PPE_CACHE_CTL_EN);
> +	ppe_m32(ppe, MTK_PPE_TB_CFG, MTK_PPE_TB_CFG_SCAN_MODE,
> +		tb_cfg & MTK_PPE_TB_CFG_SCAN_MODE);

[Severity: Low]
When the REQ poll in mtk_ppe_cache_lock_reserved_line() times out, this
code still restores CACHE_CTL_EN and TB_CFG SCAN_MODE. Line 0 is left
unlocked, because the clear pulse just above released it. Isn't that the
state the commit message says the PPE must not run in?

REQ is also left set with CMD=WRITE. Every later read-modify-write of
CACHE_CTL writes REQ=1 back: this EN restore, the next CLEAR pulse and
the EN write in mtk_ppe_cache_enable(). If REQ is write-1-to-start,
could that re-issue the stale line write?

Should mtk_ppe_cache_lock_reserved_line() return an error so the caller
can handle the timeout?

> +out:
> +	ppe_w32(ppe, MTK_PPE_FLOW_CFG, flow_cfg);
>  }

[Severity: Medium]
Can two callers run this save and restore of FLOW_CFG, TB_CFG and
CACHE_CTL at the same time?

The two callers are:

- __mtk_foe_entry_clear(), which holds ppe_lock. It is reached from
  mtk_flow_offload_cmd() under mtk_flow_offload_mutex but without RTNL,
  for example from the nf_flowtable offload work, including WED flows.
- mtk_ppe_start() and mtk_ppe_stop(), which call mtk_ppe_cache_enable()
  from mtk_open() and mtk_stop(). They hold RTNL but not ppe_lock.

No lock is held on both paths. One possible interleaving:

mtk_ppe_start()                     destroy path
  FLOW_CFG = X
                                    flow_cfg = X
                                    FLOW_CFG = X & ~TYPES
  mtk_ppe_cache_clear()
    flow_cfg = X & ~TYPES
                                    FLOW_CFG = X
    FLOW_CFG = X & ~TYPES

The PPE would then run with every flow type disabled until the next stop
and start.

A second interleaving: a destroy is inside
mtk_ppe_cache_lock_reserved_line() when mtk_ppe_stop() clears
GLO_CFG_EN. The poll then runs its full second, after which the destroy
restores CACHE_CTL_EN, TB_CFG SCAN_MODE and FLOW_CFG = X on top of the
stopped PPE.

Before this patch the overlap was two MMIO writes, and only to
CACHE_CTL.

[ ... ]

> diff --git a/drivers/net/ethernet/mediatek/mtk_ppe_regs.h b/drivers/net/ethernet/mediatek/mtk_ppe_regs.h
> index 3ce088eef0efd..8665d91d4d24e 100644
> --- a/drivers/net/ethernet/mediatek/mtk_ppe_regs.h
> +++ b/drivers/net/ethernet/mediatek/mtk_ppe_regs.h
> @@ -38,6 +38,9 @@
>  #define MTK_PPE_FLOW_CFG_IP4_HASH_FLOW_LABEL	BIT(18)
>  #define MTK_PPE_FLOW_CFG_IP4_HASH_GRE_KEY	BIT(19)
>  #define MTK_PPE_FLOW_CFG_IP6_HASH_GRE_KEY	BIT(20)
> +/* the enables of every flow type the PPE handles */
> +#define MTK_PPE_FLOW_CFG_TYPES			(GENMASK(15, 6) | \
> +						 GENMASK(24, 21) | BIT(31))

[Severity: Medium]
The comment says this mask covers every flow type enable. However,
MTK_PPE_FLOW_CFG_IP4_NAT_FRAG is BIT(17), which is outside the mask.

mtk_ppe_start() sets that bit in the same FLOW_CFG write as the other
flow types. The similar IP4_TCP_FRAG (bit 6) and IP4_UDP_FRAG (bit 7)
enables are inside the mask.

Does mtk_ppe_cache_clear() leave IPv4 NAT fragment handling enabled
while the cache is being cleared? Should BIT(17) be part of
MTK_PPE_FLOW_CFG_TYPES, or is the comment inaccurate?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220-mtk-ppe-cache-flush-v1-1-a5451d7e5269%40gmail.com
