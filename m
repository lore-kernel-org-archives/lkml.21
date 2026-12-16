Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402486;
	b=qR2e39V9vj7dyEzaL/ijBpkOLNtsjJ6zBu5rolL+pYr5pWF/aPTsW/MVohLvfRYCq+p5
	 BVEulhhcoJ1IO6kUCeXRs32mIJQycZ3ZjSFbKipnYHcfhFgm9ilUECXIZKt0Ra/uWfu4F
	 fPcmcKQKRENwKiG5DgkZ72ccKRjOZ3RaWDonynpeOY1TlWIFnVuIzRj5GDWNraA98mMoI
	 r3lUF8vChdNu+gregSPa+23aCQjFrAASZUKIiOFWcMzAqmuGC8uE5N7OT6ePyDm1waxzy
	 ovr2rIBWkAaGS+2hN+PfvLN+/vpKWIvLG6SjHcfsQIeL0gt2BVrBfjdzPLV1ho4dlng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402486;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4HifAVmn7XwmDBHef0H4dgN3GkAcY+oklh+OLSXYbgo=;
	b=L8TzAsHe2nO3A58j0jkHT2lFi9TAkG07FfAYVoD8tnxJ6uDbUPvsjOVvDoPm7IDd/01I
	 8m0u5zHa0GaseGqc2z7KlnhOWkVFlkvhJxFwuK1xipAePctCK+aW+cgnxTYIAwBpXSRv/
	 VtY1PnnOEjOx7Y77ekbJtePpz8XBMVoMJOiwIRU/apgp50I2B93uhustPLHdvo4Q61Wby
	 /FecWG794R/ryb4eZegJdCwNBP6WaY2+nCixFOIMQMHStHqE7Uvj6K+tpnAVE6CkHqkCd
	 BUfWGycxLkHdE+erz/mjQcrJiUIEX4RTq9N7K0p7aZgp7kdKgQpIaXVGnAXxlLSy3PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5aeqINm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9A2606A696;
	Wed, 16 Dec 2026 06:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5aeqINm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9251F00936;
	Wed, 16 Dec 2026 06:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402485;
	bh=4HifAVmn7XwmDBHef0H4dgN3GkAcY+oklh+OLSXYbgo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i5aeqINmQ9Vl0qFOaQ8KntiRJy9Jq/M6wVo4EwyLfthGIAXQeG7omN1TyzIghKBMj
	 iJKl3AXs0n3eXOGKzHxzXPwApTIN5s16Y2XY772W1okVNLtWMxqUp9zUoHf4hx5voP
	 lcGM6av+kgCq51ym8fpf3XCAga6+RBg17M9elrZbOTspG5Km45YZWsmdr0FMbtBjjF
	 qUX2KoWimnRv4tScF57dHJ2w6sk9VPz0KNefumnMq6JQ17dYm+OhrbIy7HcGjnimS4
	 n34jRMW5G5TNniaCkmr5FPV6bR98AjupRGenHc2HL7EE3Jk8Ne7/ylKE+eM0PLsldR
	 QWljcRCMXfSnQ==
Subject: Re: [PATCH net-next 2/2] net: ethernet: mtk_eth_soc: set MIB counting
 before a PPE entry binds
From: netdev-bot+sashiko@kernel.org
To: coderbri@gmail.com
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Wed, 16 Dec 2026 06:28:04 +0000
Message-ID: <179740248428.3136.3156921193530140172@kernel.org>
In-Reply-To: <20261211-mtk-ppe-mib-counting-v1-2-ed2b00f6ffc3@gmail.com>
References: <20261211-mtk-ppe-mib-counting-v1-2-ed2b00f6ffc3@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In __mtk_foe_entry_commit()
  (drivers/net/ethernet/mediatek/mtk_ppe.c), the patch moves…

--

net: ethernet: mtk_eth_soc: set MIB counting before a PPE entry binds

This patch moves the MIB counting bit update in __mtk_foe_entry_commit()
ahead of the wmb() and the ib1 store. The goal is that a PPE entry is
counted from the moment it binds, and is never visible bound but uncounted.

> diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
> index 962d8ab2b216c..e803896f36d87 100644
> --- a/drivers/net/ethernet/mediatek/mtk_ppe.c
> +++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
> @@ -634,8 +634,6 @@ __mtk_foe_entry_commit(struct mtk_ppe *ppe, struct mtk_foe_entry *entry,
>  
>  	hwe = mtk_foe_get_entry(ppe, hash);
>  	memcpy(&hwe->data, &entry->data, eth->soc->foe_entry_size - sizeof(hwe->ib1));
> -	wmb();
> -	hwe->ib1 = entry->ib1;
>  
>  	if (ppe->accounting) {
>  		if (mtk_is_netsys_v2_or_greater(eth))
> @@ -645,6 +643,8 @@ __mtk_foe_entry_commit(struct mtk_ppe *ppe, struct mtk_foe_entry *entry,
>  		*mtk_foe_entry_ib2(eth, hwe) |= val;
>  	}
>  
> +	wmb();
> +	hwe->ib1 = entry->ib1;

[Severity: High]
With this reordering, which ib1 does mtk_foe_entry_ib2() look at when it
picks the ib2 word?

mtk_foe_entry_ib2() takes the ib2 offset from the packet type in the ib1 of
the pointer it is given:

mtk_foe_entry_ib2() {
	int type = mtk_get_ib1_pkt_type(eth, entry->ib1);

	if (type == MTK_PPE_PKT_TYPE_BRIDGE)
		return &entry->bridge.ib2;

	if (type >= MTK_PPE_PKT_TYPE_IPV4_DSLITE)
		return &entry->ipv6.ib2;

	return &entry->ipv4.ib2;
}

The memcpy() only covers hwe->data. So when *mtk_foe_entry_ib2(eth, hwe) |= val
now runs, hwe->ib1 still holds whatever the PPE or the previous owner wrote
into the slot. It does not hold entry->ib1 yet. Before this patch ib1 was
written first, so the offset always came from the new entry.

On the __mtk_ppe_check_skb() path the two types are not guaranteed to
match. mtk_flow_entry_match() only compares the UDP bit and the leading
tuple bytes, and never the PACKET_TYPE field:

mtk_flow_entry_match() {
	if ((data->ib1 ^ entry->data.ib1) & MTK_FOE_IB1_UDP)
		return false;
	...
	return !memcmp(&entry->data.data, &data->data, len - 4);
}

mtk_ppe_start() also turns on hardware learning of DSLITE, 6RD and IPv6
3T/5T flows. A DSLITE entry begins with an IPv4 tuple laid out the same way
as ipv4.orig.

If the old hwe->ib1 type falls into a different ib2-offset class than
entry->ib1, can MIB_CNT end up ORed into the wrong word of the new entry?

  - An IPv4 HNAPT entry over a DSLITE/IPv6/6RD-typed slot would set the bit
    in ipv4.l2.src_mac_hi, which corrupts the forwarded source MAC.

  - An IPv6 5T entry over an IPv4-typed slot would set it in
    ipv6.src_ip[3], which is a match-key word.

  - A BRIDGE-typed old ib1 would put it at data offset 16, which for IPv4 is
    ipv4.new.src_ip, the NAT source IP.

In each of these cases the real ib2 never gets MIB_CNT. The newly bound
flow would then go uncounted for as long as it stays bound. That looks like
the condition the commit message says it removes: "so an entry is counted
from the moment it binds".

The trigger path would be an RX packet with HIT_UNBIND_RATE_REACHED:

mtk_ppe_check_skb()
  __mtk_ppe_check_skb()
    mtk_flow_entry_match()      <- matches on tuple bytes only
    __mtk_foe_entry_commit()
      mtk_foe_entry_ib2(eth, hwe) <- uses the stale hwe->ib1 type

mtk_foe_entry_commit_subflow() does not seem to be affected. Its foe.ib1
copies the packet-type bits from hwe, so the types agree there.

Would it work to set MIB_CNT in entry's ib2 before the memcpy()? Another
option is to apply the offset of mtk_foe_entry_ib2(eth, entry) within entry
to hwe, so the offset always comes from the entry being committed.

>  	dma_wmb();
>  
>  	mtk_ppe_cache_clear(ppe);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-mtk-ppe-mib-counting-v1-0-ed2b00f6ffc3%40gmail.com
