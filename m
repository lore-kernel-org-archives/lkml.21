Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513900;
	b=xlzRF9tt5kNEQU86WdylqBEf5s/Bq/xGoXlnSaYJ3vPZQXdDBVQaxrSWuk1qP54cyl3L
	 VbwGGywHoEibE0mo2cTa3e6uNUfoH3y4f6VGWOPfAik5s/kRv8ULYBshVcLob338zPX5w
	 fZ/++LeWyYnlAwhjAGb/yHeBnO5kNtPPxakbDHPRDdxLHYkLSkAdHDUnV9N8bo2d8WyUt
	 2sPctN2Y0tgh62SDJj9pL02uKJSu/YtGDuodB/mlG6Q/ocB1/fYz7dEAac39VP2Yv69aa
	 zh94kIE9paQFbmRx94EaKX+IGJdCG+NMbrpSZ56fntVulx0BknElaZOmYePZiXl6kOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513900;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mMjjUnKQI0ps23C/9t1lGOhRHt9em8YS0sq0UfpgyCA=;
	b=OdR5VPNjv9+BL8GI21/XX4JVqSUfwXqkwKyqkPQs6k31A/W2bi/5sNNYea63sj7Z4Jir
	 Sm9jI0sT6pSVsmmYBRHw0up4oA7MaaJjhjRzQ9rjarGEyIQ5awckwv7KYyHx1NgiNWusC
	 w0GRn+YOzc6Dv78LOO7NGSgHD0pGn616MSIm9dWADAWKG7zSK+KI4avzFlV7nV1R2WkzZ
	 7hmQCsIM1THEzFkMG9wrEYVZfwqg5QvV4LVMHFJCRS7kvfF5bK/2z26K3RI5KuIsO034N
	 UsGdXChflyQk2TVvDOSSYEEDbgtITP0O0JSTwQ9je6MpLszyUHrmsTyxBiy6bUzWc/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqZ2qOXX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1CE606A31F;
	Tue, 29 Dec 2026 03:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqZ2qOXX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37C5B1F000D9;
	Tue, 29 Dec 2026 03:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798513899;
	bh=mMjjUnKQI0ps23C/9t1lGOhRHt9em8YS0sq0UfpgyCA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VqZ2qOXXU0u5HOSjbK6wiD6LKfRsobIZQqCkN5ncrYjdrBNh9SiSlhsOBBBpooLTL
	 kbBYIGO7xur7HwwaJGOD0yGmEFBdrK015JBPU2KQnZHIeRhuhdf5ipD/vXEMI4VpVd
	 afpnpzeZGziQlpl1Adu3rKHGHct/F5B2iKHb65MDeq0JOjYUTsavXdWSzFjvvct5A0
	 VxauBF7umsXIyEwGdMHVAFOfykfbesj5mSsMNjILqnsPxNavd3WB/EwLt13XEYTv51
	 Z+qLSwAS0JFXeILe2jQv4zQqEmed1dVkfabEvhCmGDpQe2et4IZzeZsbhIvClm32xN
	 BUILuOzMCbCpQ==
Subject: Re: [PATCH net] net: airoha: ppe: track PPE flow slot ownership
From: netdev-bot+sashiko@kernel.org
To: yyh94306@gmail.com
Cc: lorenzo@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 03:11:38 +0000
Message-ID: <179851389875.2435140.12674135006298494347@kernel.org>
In-Reply-To: <20261225025725.103374-1-yyh94306@gmail.com>
References: <20261225025725.103374-1-yyh94306@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 5 (1) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The stale-subflow retirement that this patch extends in
  airoha_ppe_foe_insert_entry() is dead code.
- [Medium] Unreported L4 counter deltas are discarded on every path that
  rebinds, moves or displaces an entry.
- [Medium] airoha_ppe_foe_remove_flow() still discards the return value
  of airoha_ppe_foe_commit_entry() when it writes INVALID, although the…
- [Medium] airoha_ppe_foe_insert_entry() can select an L4 target of a
  different packet type, and the new migration path then invalidates…
- [Medium] net: airoha: order-7 devm_kcalloc() for foe_owner in
  airoha_ppe_init()
- [Low] The patch changes user-visible L2 flow accounting without stating
  it.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  airoha_ppe_foe_entry_get_stats() builds each 64-bit counter from a…
- [Low] This problem wasn't introduced by this patch, but
  airoha_ppe_entry_idle_time() reads e->data.ib1 after…
- [Low] This problem wasn't introduced by this patch, but
  airoha_ppe_foe_get_entry() returns a pointer into the shared PPE table…

--

net: airoha: ppe: track PPE flow slot ownership

This commit adds a ppe->foe_owner[] array that records which software flow
entry owns each hardware PPE slot, and checks it under ppe_lock before
invalidating, updating or reading a slot. It also moves L4 counter collection
under ppe_lock, invalidates the old slot when an L4 entry moves to a new hash,
and checks eth->npu before modifying the hardware entry.

> diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
> index e1f7a90ec5607..ee1550a2342e8 100644
> --- a/drivers/net/ethernet/airoha/airoha_ppe.c
> +++ b/drivers/net/ethernet/airoha/airoha_ppe.c

[ ... ]

> @@ -804,6 +813,61 @@ static int airoha_ppe_foe_commit_entry(struct airoha_ppe *ppe,
>  	return err;
>  }
>  
> +static int airoha_ppe_foe_invalidate_old_slot(struct airoha_ppe *ppe,
> +					      struct airoha_flow_table_entry *e,
> +					      u32 new_hash)
> +{

[ ... ]

> +	ppe->foe_owner[e->hash] = NULL;
> +	e->hash = 0xffff;
> +
> +	return 0;
> +}
> +
> +static void airoha_ppe_foe_set_owner(struct airoha_ppe *ppe,
> +				     struct airoha_flow_table_entry *e,
> +				     u32 hash, bool stats_reset)
> +{
> +	struct airoha_flow_table_entry *prev;
> +
> +	lockdep_assert_held(&ppe_lock);
> +
> +	prev = ppe->foe_owner[hash];
> +	if (prev && prev != e)
> +		prev->hash = 0xffff;
> +
> +	ppe->foe_owner[hash] = e;
> +	e->hash = hash;
> +	memset(&e->stats, 0, sizeof(e->stats));
> +	if (e->type == FLOW_TYPE_L4 && !stats_reset)
> +		airoha_ppe_foe_entry_get_stats(ppe, hash, &e->stats);
> +}

[Severity: Medium]
Can this lose L4 counter deltas that have not been reported yet?

In airoha_ppe.c, only airoha_ppe_foe_flow_entry_update() collects the
difference between the current counters and e->stats. If an L4 flow ages out
of BIND before the next FLOW_CLS_STATS and the same tuple is then bound again
in the same slot, the sequence looks like this:

airoha_ppe_foe_insert_entry()
  airoha_ppe_foe_invalidate_old_slot()
    returns 0 early, e->hash == new_hash
  airoha_ppe_foe_commit_entry()
    airoha_ppe_foe_flow_stats_update()
      resets npu->stats[index] and ppe->foe_stats[index]
  airoha_ppe_foe_set_owner()
    clears e->stats

The packets and bytes counted since the last poll appear to be dropped here.

The other rebind paths look similar:

- When the entry moves to a new hash, airoha_ppe_foe_invalidate_old_slot()
  releases a slot that may still be in BIND and counting, without reading its
  counters.

- A displaced L4 prev gets hash = 0xffff, so airoha_ppe_foe_flow_entry_update()
  later takes the early exit and never reports the remainder.

- In airoha_ppe_foe_flow_entry_update(), the exits for an SRAM read timeout
  (hwe_p is NULL) and for a tuple mismatch skip collection too. The previous
  code still read the counters after an SRAM read timeout.

Could the outstanding delta be saved in the software entry before the slot is
reset or released?

> +
>  static void airoha_ppe_foe_remove_flow(struct airoha_ppe *ppe,
>  				       struct airoha_flow_table_entry *e)
>  {
> @@ -811,10 +875,15 @@ static void airoha_ppe_foe_remove_flow(struct airoha_ppe *ppe,
>  
>  	hlist_del_init(&e->list);
>  	if (e->hash != 0xffff) {
> -		e->data.ib1 &= ~AIROHA_FOE_IB1_BIND_STATE;
> -		e->data.ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
> -					  AIROHA_FOE_STATE_INVALID);
> -		airoha_ppe_foe_commit_entry(ppe, &e->data, e->hash, false);
> +		if (ppe->foe_owner[e->hash] == e) {
> +			e->data.ib1 &= ~AIROHA_FOE_IB1_BIND_STATE;
> +			e->data.ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
> +						  AIROHA_FOE_STATE_INVALID);
> +			airoha_ppe_foe_commit_entry(ppe, &e->data, e->hash,
> +						    false, NULL);
> +			/* Always detach owner before the caller frees e. */
> +			ppe->foe_owner[e->hash] = NULL;
> +		}

[Severity: Medium]
What happens in airoha_ppe_foe_remove_flow() if the write of the INVALID state
times out?

The commit message lists "its callers ignore commit errors" as something being
addressed, but the return value is still discarded here. For SRAM slots,
airoha_ppe_foe_commit_sram_entry() returns -ETIMEDOUT when no ACK arrives:

airoha_ppe_flow_offload_destroy()
  airoha_ppe_foe_flow_remove_entry()
    airoha_ppe_foe_remove_flow()
      airoha_ppe_foe_commit_entry()
        airoha_ppe_foe_commit_sram_entry()

foe_owner[] is then cleared and the entry is freed. If the write did not take
effect, would the slot stay in BIND with no software owner, so that hardware
keeps forwarding the flow after teardown?

airoha_ppe_foe_insert_entry() skips slots in BIND, so the driver would not
reclaim it while traffic keeps it alive. airoha_ppe_foe_invalidate_old_slot()
keeps ownership on the same failure, so the two paths are inconsistent.

There also seems to be a related path after a BIND commit times out. If
airoha_ppe_foe_flow_entry_update() reads the slot before the write lands, it
sees a non-BIND state and drops ownership without writing INVALID:

	if (FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, hwe.ib1) !=
	    AIROHA_FOE_STATE_BIND) {
		ppe->foe_owner[e->hash] = NULL;
		e->hash = 0xffff;
		goto unlock;
	}

If the BIND write then completes late, as the commit message says it may, does
anything still invalidate that slot at teardown?

Whether hardware behaves this way after a missed ACK is not something the
source documents.

>  		e->hash = 0xffff;
>  	}
>  	if (e->type == FLOW_TYPE_L2_SUBFLOW) {

[ ... ]

> @@ -923,8 +998,21 @@ static void airoha_ppe_foe_insert_entry(struct airoha_ppe *ppe,
>  	index = airoha_ppe_foe_get_entry_hash(ppe, hwe);
>  	hlist_for_each_entry_safe(e, n, &ppe->foe_flow[index], list) {
>  		if (e->type == FLOW_TYPE_L2_SUBFLOW) {
> -			state = FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, hwe->ib1);
> +			struct airoha_foe_entry *sub_hwe;
> +
> +			if (e->hash == 0xffff ||
> +			    ppe->foe_owner[e->hash] != e) {
> +				airoha_ppe_foe_remove_flow(ppe, e);
> +				continue;
> +			}

[Severity: Medium]
Is this FLOW_TYPE_L2_SUBFLOW branch in airoha_ppe_foe_insert_entry() ever
reached?

The loop walks ppe->foe_flow[index], but the only insertion into foe_flow[] in
airoha_ppe.c is in airoha_ppe_foe_flow_commit_entry(), for L4 entries:

	e->type = FLOW_TYPE_L4;
	e->hash = 0xffff;

	spin_lock_bh(&ppe_lock);
	hlist_add_head(&e->list, &ppe->foe_flow[hash]);

Subflows are linked only on the parent list, in
airoha_ppe_foe_commit_subflow_entry():

	hlist_add_head(&f->l2_subflow_node, &e->l2_flows);

The commit message describes this retirement as functional:

"In airoha_ppe_foe_insert_entry(), check slot ownership and the subflow's own
hardware slot state before retiring a stale subflow"

When a subflow's slot ages out of BIND and is bound again,
airoha_ppe_foe_set_owner() only sets prev->hash = 0xffff on the displaced
subflow. It is neither unlinked from l2_flows nor freed.

Do these airoha_flow_table_entry objects then accumulate on the L2 parent, one
per age-out and rebind cycle, until the parent gets a FLOW_CLS_STATS request
or is destroyed? For tc flower, stats are fetched only on filter dumps, so
that can be a long time.

Could airoha_ppe_foe_set_owner() unlink and free a displaced subflow, since it
is known there under ppe_lock?

> +			sub_hwe = airoha_ppe_foe_get_entry_locked(ppe, e->hash);
> +			if (!sub_hwe)
> +				continue;

[ ... ]

> @@ -934,13 +1022,19 @@ static void airoha_ppe_foe_insert_entry(struct airoha_ppe *ppe,
>  		if (!airoha_ppe_foe_compare_entry(e, hwe))
>  			continue;
>  
> -		airoha_ppe_foe_commit_entry(ppe, &e->data, hash, rx_wlan);
> -		commit_done = true;
> -		e->hash = hash;
> +		target = e;

[Severity: Medium]
Can target end up being an entry of a different packet type than hwe?

airoha_ppe_foe_compare_entry() in airoha_ppe.c checks the UDP bit but not
AIROHA_FOE_IB1_BIND_PACKET_TYPE, and the compare length comes only from the
software entry. For an IPv4 entry it covers just the 12 bytes of orig_tuple,
which overlay src_ip[0..2] of an IPv6 hardware entry.

IPv4 and IPv6 rules also share the same foe_flow[] buckets, because
airoha_ppe_foe_get_entry_hash() does not mix in the packet type.

If an IPv6 packet has its first three source address words equal to the source,
destination and ports of an offloaded IPv4 flow, and it hashes to the same
bucket, the IPv4 entry would match. The new code then does:

airoha_ppe_foe_insert_entry()
  airoha_ppe_foe_invalidate_old_slot()
    writes INVALID to the active slot of the IPv4 flow
  airoha_ppe_foe_commit_entry()
    writes the IPv4 entry into the IPv6 slot

This needs a deliberately constructed address rather than a chance collision,
and it has not been confirmed end to end that hardware learns such an entry.

The missing type check is older than this patch, but previously a false match
left the original slot in BIND. Should airoha_ppe_foe_compare_entry() compare
the packet type as well, now that a match can invalidate a live binding?

>  	}
>  
> -	if (commit_done)
> +	if (target) {
> +		bool stats_reset;
> +
> +		if (!airoha_ppe_foe_invalidate_old_slot(ppe, target, hash) &&
> +		    airoha_ppe_foe_commit_entry(ppe, &target->data, hash,
> +						rx_wlan, &stats_reset) != -ENODEV)
> +			airoha_ppe_foe_set_owner(ppe, target, hash,
> +						 stats_reset);
>  		goto unlock;
> +	}

[Severity: Low]
This is a pre-existing issue, but can a rebind here race with a debugfs reader
and produce a mixed record?

airoha_ppe_foe_get_entry() in airoha_ppe.c returns a pointer into the shared
PPE table after dropping ppe_lock:

	spin_lock_bh(&ppe_lock);
	hwe = airoha_ppe_foe_get_entry_locked(ppe, hash);
	spin_unlock_bh(&ppe_lock);

	return hwe;

airoha_ppe_debugfs_foe_show() in airoha_ppe_debugfs.c then dereferences hwe
repeatedly without the lock, and samples the counters separately through
airoha_ppe_foe_entry_get_stats().

If the slot is rebound from RX softirq in between, one output line can combine
the tuple of one flow with the state or counters of another. The table is
device-managed memory, so this only affects the diagnostic output.

Would copying the entry and its counters under ppe_lock be an option?

>  
>  	airoha_ppe_foe_set_bridge_addrs(&br, eth_hdr(skb));
>  	e = rhashtable_lookup_fast(&ppe->l2_flows, &br,

[ ... ]

> @@ -1062,12 +1165,30 @@ static void airoha_ppe_foe_flow_entry_update(struct airoha_ppe *ppe,

[ ... ]

> +	airoha_ppe_foe_entry_get_stats(ppe, e->hash, &stats);
> +	f->stats.pkts += (stats.packets - e->stats.packets);
> +	f->stats.bytes += (stats.bytes - e->stats.bytes);
> +	e->stats = stats;

[Severity: Medium]
This isn't a bug introduced by this patch, but can the 64-bit values returned
by airoha_ppe_foe_entry_get_stats() be torn when the low word wraps?

That function in airoha_ppe.c takes the high word from DMA memory and the low
word from NPU MMIO, with no check that the high word stayed the same:

	u64 packets = ppe->foe_stats[index].packets;
	u64 bytes = ppe->foe_stats[index].bytes;
	...
	memcpy_fromio(&npu_stats, &npu->stats[index],
		      sizeof(*npu->stats));
	stats->packets = packets << 32 | npu_stats.packets;
	stats->bytes = bytes << 32 | npu_stats.bytes;

If the 32-bit low word rolls over between the two reads, the result is about
2^32 too small. The unsigned subtraction in airoha_ppe_foe_flow_entry_update()
would then underflow and report a very large delta for that poll, with the
following poll compensating.

The new baseline snapshot in airoha_ppe_foe_set_owner() uses the same read.

Could the high word be re-read after the low word, retrying if it changed?

> +
> +	if (FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, hwe.ib1) !=
> +	    AIROHA_FOE_STATE_BIND) {
> +		ppe->foe_owner[e->hash] = NULL;
>  		e->hash = 0xffff;
>  		goto unlock;
>  	}
> @@ -1078,9 +1199,10 @@ static void airoha_ppe_foe_flow_entry_update(struct airoha_ppe *ppe,
>  }
>  
>  static int airoha_ppe_entry_idle_time(struct airoha_ppe *ppe,
> -				      struct airoha_flow_table_entry *e)
> +				      struct airoha_flow_table_entry *e,
> +				      struct flow_cls_offload *f)
>  {
> -	airoha_ppe_foe_flow_entry_update(ppe, e);
> +	airoha_ppe_foe_flow_entry_update(ppe, e, f);
>  
>  	return airoha_ppe_get_entry_idle_time(ppe, e->data.ib1);

[Severity: Low]
This is a pre-existing issue, but should e->data.ib1 be read under ppe_lock in
airoha_ppe_entry_idle_time()?

airoha_ppe_foe_flow_entry_update() has already released the lock at this
point. RX softirq can concurrently rebind the same L4 entry through
airoha_ppe_foe_insert_entry()->airoha_ppe_foe_commit_entry() in airoha_ppe.c,
which updates the timestamp in two steps:

	e->ib1 &= ~AIROHA_FOE_IB1_BIND_TIMESTAMP;
	e->ib1 |= FIELD_PREP(AIROHA_FOE_IB1_BIND_TIMESTAMP, ts);

A reader that sees the cleared timestamp would compute a wrong idle time,
giving one wrong f->stats.lastused value until the next poll.

Could the idle time be computed inside the existing critical section?

>  }
> @@ -1289,17 +1411,9 @@ static void airoha_ppe_flow_update_stats(struct airoha_eth *eth,
>  					 struct flow_cls_offload *f,
>  					 struct airoha_flow_table_entry *e)
>  {
> -	u32 idle = airoha_ppe_entry_idle_time(eth->ppe, e);
> +	u32 idle = airoha_ppe_entry_idle_time(eth->ppe, e, f);
>  
>  	f->stats.lastused = jiffies - idle * HZ;
> -	if (e->hash != 0xffff) {
> -		struct airoha_foe_stats64 stats = {};
> -
> -		airoha_ppe_foe_entry_get_stats(eth->ppe, e->hash, &stats);
> -		f->stats.pkts += (stats.packets - e->stats.packets);
> -		f->stats.bytes += (stats.bytes - e->stats.bytes);
> -		e->stats = stats;
> -	}

[Severity: Low]
Could the commit message mention that this changes the counters reported for L2
flows?

Before this patch, airoha_ppe_flow_update_stats() in airoha_ppe.c reported the
counters of PPE slot 0 for every FLOW_TYPE_L2 parent.
airoha_ppe_foe_l2_flow_commit_entry() never sets e->hash to 0xffff, so it
stayed 0 from allocation and passed the check removed here.

With the collection moved into airoha_ppe_foe_flow_entry_update(), L2 flows
leave before reaching it:

	if (e->type == FLOW_TYPE_L2) {
		airoha_ppe_foe_flow_l2_entry_update(ppe, e);
		goto unlock;
	}

L2 rules therefore always report zero packets and bytes, and the subflow
counters are not aggregated into the parent.

Dropping the slot 0 values is an improvement, but the commit message describes
the problem only as a race:

"e->hash is read without ppe_lock and without verifying ownership (or
FLOW_TYPE_L4), so concurrent slot reassignment can attribute a replacement
flow's counters or read an invalidated sentinel."

The slot 0 case happens on any FLOW_CLS_STATS request for an L2 rule, with no
race needed. Is it intended that L2 flows have no hardware counters after this
change?

>  }

[ ... ]

> @@ -1625,6 +1739,11 @@ int airoha_ppe_init(struct airoha_eth *eth)
>  	if (!ppe->foe)
>  		return -ENOMEM;
>  
> +	ppe->foe_owner = devm_kcalloc(eth->dev, ppe_num_entries,
> +				      sizeof(*ppe->foe_owner), GFP_KERNEL);
> +	if (!ppe->foe_owner)
> +		return -ENOMEM;
> +
>  	ppe->foe_flow = devm_kzalloc(eth->dev,
>  				     ppe_num_entries * sizeof(*ppe->foe_flow),
>  				     GFP_KERNEL);

[Severity: Medium]
Does foe_owner need to be physically contiguous?

On EN7581, num_ppe is 2, so ppe_num_entries is 32768 and the array is
exactly 256 KiB with 8-byte pointers. devm_kcalloc() does not allocate
that size, though. check_dr_size() in drivers/base/devres.c first adds
the devres header and then rounds up:

	if (unlikely(check_add_overflow(sizeof(struct devres),
					size, tot_size)))
		return false;

	/* Actually allocate the full kmalloc bucket size. */
	*tot_size = kmalloc_size_roundup(*tot_size);

The header pushes the request just past a power of two, so with 4 KiB
pages kmalloc_size_roundup() turns it into 512 KiB, an order-7
allocation. Nearly half of that is never used, on every boot.

This is also well above PAGE_ALLOC_COSTLY_ORDER. At early boot it will
normally succeed, but on a deferred probe or a module reload with
fragmented memory it can stall in reclaim and compaction, or fail and
make airoha_ppe_init() return -ENOMEM.

foe_owner[] is only accessed by the CPU and is never handed to the
hardware, so it does not look like it needs contiguous pages. Would
kvcalloc() work here, with kvfree() called through
devm_add_action_or_reset() or from the existing teardown path?

The existing foe_flow allocation just below has the same size and the
same rounding, so this patch adds a second allocation of this kind.
Converting that one could be a separate cleanup.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225025725.103374-1-yyh94306%40gmail.com
