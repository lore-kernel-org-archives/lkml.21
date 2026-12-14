Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236571;
	b=cUZN2A3kyDYBO1W56UYBA8NOd7/C7ELqdknaDcTsL6h6fPNV/0E7fznBWQq1RlhAW9wy
	 +RNAf5iQIWIFWI+ZihYaYm2KTFp7ncCMd/BQLz9VP9N9pt0mp5Ml1Tw46wucdiVeN50JQ
	 qGBV8Gz4xtMnmlSLEeAi8SNr0S818w1O3Ves8nRjz8gXva7C1tLw9tpcgSO6TZA5Z8WaB
	 LeT+AqY5RsiI91hFMqFdsgB8tMKEbt2JSIuoEbVz6BdTONPQ/5lnxsmPiZUMCgiijmHww
	 NPc225p2agHBzg9fi1KdUqKpeBW3xrX83j1hA38Gk42ogyXOn2JdU4ZBGXjB/yCngNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236571;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PIZDdu4SE8QxllSE+d4UJi/Pawze9gShhveevCGkOHM=;
	b=uCycC74skao9bHkSmgVCDsKzt8HGprG2PYBjK/V08QqBkvhjwuqb+/NF5ehlA2kBQvE+
	 jAB0sNvmYNxO/kN66Gb0bhLMpo0btUodroXbhkK539nxOb6WUpPah8LppvCyDeo5pQu/Y
	 aiOkDmrszvaB+ettqumIrhzW73Xk/OLjL9ks7oEfQ1LH9QUNTfdKlTO5nwkb1Edw2aWa5
	 TL2GtqutwfAjqq2UQvcEustMAOHlZgcLTkkECWlEQhFu0+4GyolHnU55ahUXf+VkS9gAw
	 y2Vebjg+xiEVaPbSQXLKjyCkPDNgrrzLzemT1BmS4KvBoMqxl+ylTPcf9M7ZrT5pfKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9+pRMgz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2851660A2612;
	Mon, 14 Dec 2026 08:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9+pRMgz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B59B1F01571;
	Mon, 14 Dec 2026 08:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236571;
	bh=PIZDdu4SE8QxllSE+d4UJi/Pawze9gShhveevCGkOHM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i9+pRMgzU5MuChuTafMP7xoFWuADiFlRopIOCZP5nn4D6toIX282VuxFWAabJtIa5
	 uSTft24xRRyiCWOvIkuGnWhEnABydXLZod3KBbv38ywcAXodSwKnMJ1mkniFE3rhqO
	 wsn/lT/Kv7GDPXRXlWlf1cdD45W/m483MxNBu+t2AuU2FJB56p1jxeId1TcIar3Fk8
	 Hxn554a+fNojyLjKV3WCpEB0gNWmx6qoyOsg1UVR4uZmDkshoFzWAGsiVLsz2kGAbc
	 LRSPqUbpT0TECcetx7pzZqdSMgAAUKJ+BNnjbddrMXBWC/kbPPhr4EJzpzy1sygk7B
	 ciI3xpcQ+tYHg==
Subject: Re: [PATCH ipsec] xfrm: iptfs: fix KASAN slab-out-of-bounds write of
 the mac header
From: netdev-bot+sashiko@kernel.org
To: piyus@iiitd.ac.in
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, netdev@vger.kernel.org, ipsec@lists.linux.dev,
 horms@kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai,
 chopps@labn.net
Date: Mon, 14 Dec 2026 08:22:49 +0000
Message-ID: <179723656975.3136.12052041456083879025@kernel.org>
In-Reply-To: <20261210075114.2258219-1-piyus@iiitd.ac.in>
References: <20261210075114.2258219-1-piyus@iiitd.ac.in>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message describes a bug that the target tree has
  already fixed, and the code it adds can never run.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it sits on the
  exact lines the patch changes.

--

xfrm: iptfs: fix KASAN slab-out-of-bounds write of the mac header

This patch adds a skb_cow_head() call in __input_process_payload() before
the outer mac header is copied in front of a newly allocated inner skb.
If skb_cow_head() fails, the inner packet is dropped and
LINUX_MIB_XFRMINBUFFERERROR is incremented. The goal is to stop the
mac_header offset from wrapping when mac_len exceeds the skb headroom.

> diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
> index 9c24849787396..b8cd47cefed2b 100644
> --- a/net/xfrm/xfrm_iptfs.c
> +++ b/net/xfrm/xfrm_iptfs.c
> @@ -1162,6 +1162,13 @@ static bool __input_process_payload(struct xfrm_state *x, u32 data,
>  			skb->protocol = protocol;
>  			if (old_mac) {
>  				/* rebuild the mac header */
> +				if (skb_cow_head(skb, first_skb->mac_len)) {
> +					XFRM_INC_STATS(net,
> +						       LINUX_MIB_XFRMINBUFFERERROR);
> +					kfree_skb(skb);
> +					data += capturelen;
> +					continue;
> +				}

[Severity: Medium]
Can this skb_cow_head() call ever fail here? The commit message says:

  The new skb comes from iptfs_alloc_skb() with only
  XFRM_IPTFS_MIN_L2HEADROOM bytes of headroom, 80 on x86-64.  Nothing
  checks that the mac header fits, and it can be longer.

The tree this applies to already has commit 818dce1fc13f ("xfrm: iptfs:
reserve room for the outer MAC header in new inner skbs"). That commit has
the same Fixes: tag and Cc: stable. It makes iptfs_alloc_skb() reserve
room for the template's mac_len:

net/xfrm/xfrm_iptfs.c:iptfs_alloc_skb() {
    ...
	if (!l3resv) {
		resv = XFRM_IPTFS_MIN_L2HEADROOM;
		...
		if (unlikely(tpl->mac_len > resv))
			resv += ALIGN(tpl->mac_len - resv, L1_CACHE_BYTES);
    ...
	skb_reserve(skb, resv);
}

Both allocators that reach this block use first_skb as the template:

  iptfs_pskb_add_frags(first_skb, ...)
    iptfs_alloc_skb(tpl, copy_len, false)

  iptfs_pskb_extract_seq(...)
    iptfs_alloc_skb(st->root_skb, skblen, false)

Here st->root_skb is first_skb. The new skb is freshly allocated and not
cloned, so skb_headroom(skb) >= first_skb->mac_len and __skb_cow() should
return 0. If so, the XFRMINBUFFERERROR / kfree_skb() / continue branch
can never run.

The test base named below the cut line, d70570cf8003, does not appear to
contain 818dce1fc13f. That would explain why KASAN reproduced there.

Should this patch be dropped as superseded, or reworded as hardening on
top of 818dce1fc13f? As written, the commit message describes an
out-of-bounds write that a user in a user namespace can trigger. Together
with the Cc: stable tag, it suggests the current tree is still affected.

>  				skb_set_mac_header(skb, -first_skb->mac_len);
>  				memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
>  				eth_hdr(skb)->h_proto = skb->protocol;

[Severity: High]
This isn't a bug introduced by this patch, but it is on the lines being
changed. Is this h_proto store safe when first_skb->mac_len is smaller
than ETH_HLEN?

old_mac only records whether a mac header was set, not how long it is:

	old_mac = skb_mac_header_was_set(skb) ? skb_mac_header(skb) : NULL;

ESP can arrive on an L3 device with no link-layer header, such as tun in
IFF_TUN mode, PPP/PPPoE, ipip/sit/ip6tnl or non-NBMA ipgre. Then the mac
header is set but mac_len is 0. skb_set_mac_header(skb, 0) points at the
inner IP header that was just copied in, and the eth_hdr(skb)->h_proto
store overwrites bytes 12-13 of that header.

For IPv4 this overwrites the first two bytes of saddr. After
xfrm_input(skb, 0, 0, -2) re-injects the packet, the ip_fast_csum() check
in ip_rcv_core() fails and the packet is dropped.

For IPv6 it overwrites part of saddr. iptfs_complete_inner_skb() sets
ip_summed to CHECKSUM_NONE, so the transport checksum either drops the
packet or it is delivered with a corrupted source address. Any mac_len
from 1 to 13 gives the same overwrite.

The reuse path earlier in __input_process_payload() already guards the
same store:

	skb_mac_header_rebuild(skb);
	if (skb->mac_len)
		eth_hdr(skb)->h_proto = skb->protocol;

xfrm4_remove_tunnel_encap() and xfrm6_remove_tunnel_encap() in
net/xfrm/xfrm_input.c guard it the same way.

This affects every inner packet that takes the new-skb path. That
includes the second and later packets of each aggregated payload.

Should this block be gated on first_skb->mac_len? Ideally the h_proto
write would require mac_len >= ETH_HLEN.

>  			}
>  		}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210075114.2258219-1-piyus%40iiitd.ac.in
