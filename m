Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455515;
	b=HdGq1V0Nmhby5Zwti3cz+BQ7h48QcOlQLC9wKY9t9/DCHxKhmf918dufhVktUk/bre8Z
	 qqH9+7lsJ6qw78EoMsgx+wMueijJTmz7VwHQt1eBqT5E+eav66O5xz7rewwi8x89HcXLK
	 D2G9/GsdxoOaS/8Oie7Auajyr1SnoGRu+VE8OOcOOrqwd//Zrpo0hm+kjMNcwScqktsdH
	 YFS5tpxewuS76Np3qRiP90GohEB1OPSLAJD2dujmIDJJ5KQqQ0q5j46Li0hZJvZDR4qtp
	 znpBJF7wotmWpiyHiBI2tML6suzE9BST6zyqL8vEgR9Mzbe5rR1Y8o3RyvgdjNyc9dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455515;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pLIatqN/nM7vGOaJcvBs1dUyMNFXPU66hPJ0WTvCO7E=;
	b=OX9oL5DF3V1CH+TFPMFNfKZ8C4jDpoTZzBkZJS227qC4bDCRzPQXYMkWFPHnsugxwOrO
	 TYgsIw+k/pLdkBaUB2h4n06vCsVC4tXd2PSJJm7pJ16/1kuod29u5Vkhq+9uQzjNPYeGj
	 sTeqn1WMkZoKSs8IvP5ts6UgJNY4Bk6mltr+1A0D6izTTxpn18YKkNopJsdcb+v6rnSze
	 mYeBRuQLOU8u2c15gUGZOb+eXAC/9cciGamskGRXU6gLQ3R0+mUEBaBGu1teFt9bAFDvG
	 Fun/0ceIznoMj4IBTg76fLNqYITVtQOlEqCY6tAA2ZUWJMCXAQpux0FOzTzZPTgV1KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHsINl9R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13142606A31F;
	Mon, 28 Dec 2026 10:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHsINl9R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE9C1F000DA;
	Mon, 28 Dec 2026 10:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455514;
	bh=pLIatqN/nM7vGOaJcvBs1dUyMNFXPU66hPJ0WTvCO7E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kHsINl9Rcn0vumCBfFdHCPmRkW18ZiPCRa16gItgvFzm646pSWS7lUfTDmP5uwTJg
	 Rrdu526EJamKLXQoU4n9xIk9CYp6kGK+GGajfgFTIleeSSkynejoKXYP5jLFeKiwJb
	 Nx2bjO2CwnoAM7+LkjIZDlr/X15AX1sslF2yDALTyw16lRQYW6jpmDMm5/Bev1DdHI
	 lg2Wl6Il92R0LneLq9y7hNIOb8lwK/t/B0+wc0dy5LZXhXZZrGWlFyaLeQCXeInuWM
	 uyvWF6sCjwXCM6Jeb5nZ+vMoh92xOZWk0WBUsrXdV17zq07pSBlNfPZ6PMUI2zXM8F
	 0uP6aR89APyTA==
Subject: Re: [PATCH] net: vrf: make the IPv4 header writable before rewriting
 the source
From: netdev-bot+sashiko@kernel.org
To: malhyuk97@gmail.com
Cc: dsahern@kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 10:58:33 +0000
Message-ID: <179845551374.179043.2831105090277153098@kernel.org>
In-Reply-To: <20261224104514.868586-1-malhyuk97@gmail.com>
References: <20261224104514.868586-1-malhyuk97@gmail.com>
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

Critical: 0 · High: 1 (3) · Medium: 0 (2) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: the skb head is unshared only in
  vrf_process_v4_outbound().
- [Low] The changelog blames only the 4-byte ip4h->saddr write and says
  "I only observed a crash".
- [Low] net: vrf: unnecessary skb_cow_head() on route-error and local-
  xmit paths

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  vrf_process_v4_outbound() checks for ETH_HLEN + sizeof(struct iphdr)…
- [High] This problem wasn't introduced by this patch, but vrf_setup()
  inherits IFF_TX_SKB_SHARING from ether_setup() and never clears it.
- [High] This problem wasn't introduced by this patch, but
  vrf_process_v4_outbound() guarantees only 20 bytes of IPv4 header in…
- [Medium] This problem wasn't introduced by this patch, but
  vrf_process_v4_outbound() rewrites ip4h->saddr when it is zero and…
- [Medium] This problem wasn't introduced by this patch, but the new
  skb_cow_head() failure path in vrf_process_v4_outbound() goes to…

--

net: vrf: make the IPv4 header writable before rewriting the source

This patch adds skb_cow_head() to vrf_process_v4_outbound() so the skb head
is private before ip4h->saddr is filled in. The skb can be a clone, for
example from a tc mirred egress redirect into the vrf device, in which case
the write lands in data that another reference still uses.

> vrf_process_v4_outbound() sets ip4h->saddr when the packet has no source
> address. The skb here can be a clone (for example a tc mirred egress
> redirect into the vrf device), so its head is shared and writing
> ip4h->saddr corrupts the data another reference still points at. Cow the
> head first, as ipvlan did in commit a45dbf182137 ("ipvlan: make outbound
> skb headers writable").
>
> Reproduced on v6.12.123 (plain and KASAN) by redirecting a cloned frame
> into a vrf device behind a delaying qdisc. Reachable without privilege on
> kernels with unprivileged user namespaces, admin only otherwise. I only
> observed a crash.

[Severity: Low]
This isn't a bug in the code, but could the changelog explain how the
4-byte ip4h->saddr write in vrf_process_v4_outbound() (drivers/net/vrf.c)
leads to the crash, and include the trimmed oops or KASAN output?

The saddr write only happens when the source address is zero, while the
added skb_cow_head() is unconditional. It also covers later writes to the
shared head that the changelog doesn't mention:

vrf_ip_local_out()
  dst_output()
    neigh_hh_output()          copies the link-layer header into headroom
    xfrm4_transport_output()   memmove() of the IPv4 header

Could the reported crash come from one of those writes instead?

It may also be worth stating that the head must be private for the whole
IPv4 output path, so that the call isn't later moved inside the
if (!ip4h->saddr) block.

> diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
> index 79d433f49f803..dcad1b921dfaf 100644
> --- a/drivers/net/vrf.c
> +++ b/drivers/net/vrf.c
> @@ -499,6 +499,9 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk_buff *skb,
>  	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
>  		goto err;

[Severity: High]
This is a pre-existing issue, but can this pskb_may_pull() in
vrf_process_v4_outbound() (drivers/net/vrf.c) leave part of the IPv4 header
outside the linear area when the network offset is larger than ETH_HLEN?

The check assumes a 14-byte offset, while ip_hdr(skb) uses the real
skb->network_header.

>From reading the code (not reproduced), a GRE device with no remote and not
in collect_md mode has a hard_header_len of at least 24:

net/ipv4/ip_gre.c:ipgre_tunnel_init() {
    ...
	dev->hard_header_len = tunnel->hlen + sizeof(*iph);
    ...
}

If an AF_PACKET SOCK_RAW frame larger than a page is sent on that device,
only the first 24 bytes are linear. When a clsact egress mirred action
clones it to the vrf, tcf_mirred_to_dev() sees at_nh == expects_nh and
doesn't adjust the offset.

pskb_may_pull(skb, 34) then leaves only 10 bytes of the IPv4 header linear,
so saddr and daddr are read from uninitialized tailroom. They are used as
the route key and, if the packet is fragmented later, ip_frag_next() can
copy them onto the wire. The saddr rewrite also lands past the tail.

The new skb_cow_head() doesn't help here, since pskb_expand_head() copies
linear data only up to the tail.

vrf_process_v6_outbound() has the same mismatch with sizeof(struct
ipv6hdr). Would it make sense for both functions to use
pskb_network_may_pull() with their own header size, as ipvlan does?

drivers/net/ipvlan/ipvlan_core.c:ipvlan_process_v4_outbound() {
    ...
	if (!pskb_network_may_pull(skb, sizeof(struct iphdr)) ||
	    skb_cow_head(skb, 0))
    ...
}

[Severity: High]
This isn't a bug introduced by this patch, but should
vrf_process_v4_outbound() (drivers/net/vrf.c) also validate ip4h->ihl and
ip4h->version? Only the 20-byte base header is guaranteed to be linear
here.

>From reading the code (not reproduced), consider a crafted AF_PACKET
SOCK_RAW frame sent on the vrf device with ihl = 15, DF clear and a length
of more than a page that also exceeds the egress MTU.

packet_snd() keeps only the 14-byte Ethernet header linear and puts the
rest in page frags. The pskb_may_pull() above then moves the tail to the
end of the base header, and the packet later reaches ip_do_fragment():

net/ipv4/ip_output.c:ip_do_fragment() {
    ...
	hlen = iph->ihl * 4;
    ...
}

net/ipv4/ip_output.c:ip_frag_next() {
    ...
	skb_copy_from_linear_data(skb, skb_network_header(skb2), state->hlen);
    ...
}

Does this copy 60 bytes when only 20 are linear, putting up to 40 bytes of
uninitialized heap memory into each transmitted fragment?

For comparison, raw_send_hdrinc() in net/ipv4/raw.c rejects such headers:

	if (iphlen > length || iphlen < sizeof(*iph))
		goto error_free;

Could this function reject ihl < 5 or version != 4, pull
skb_network_offset(skb) + ihl * 4 bytes, and reload ip4h before using it?

>
> +	if (skb_cow_head(skb, 0))
> +		goto err;
> +

[Severity: Low]
This isn't a correctness problem, but does skb_cow_head() need to run
this early in vrf_process_v4_outbound() (drivers/net/vrf.c)?

For an skb with a cloned header, it does a GFP_ATOMIC
pskb_expand_head(), which allocates a new head and copies the linear
data. Two paths after this point never write to the packet header, so
the copy is wasted there:

	rt = ip_route_output_flow(net, &fl4, NULL);
	if (IS_ERR(rt))
		goto err;
    ...
	if (rt->dst.dev == vrf_dev)
		return vrf_local_xmit(skb, vrf_dev, &rt->dst);

Up to here ip4h is only read to fill in fl4. On a route lookup failure
the skb is freed right away by vrf_tx_error(). In the local case,
vrf_local_xmit() only changes skb metadata before handing the skb to
__netif_rx().

Cloned headers are common on this path, for example with tcpdump running
on the vrf device or with tc mirred redirecting into it. Locally
destined packets then pay for a copy they don't need, and can be dropped
if the atomic allocation fails.

Could the call move below the vrf_local_xmit() short circuit, for
example right after skb_dst_set(skb, &rt->dst)? That still unshares the
head before the ip4h->saddr write and vrf_ip_local_out(). ip4h would
have to be reloaded with ip_hdr(skb) afterwards, since
pskb_expand_head() can replace the head.

Or is the early placement intentional, to keep the pointer handling
simple?

[Severity: High]
Does vrf_process_v6_outbound() (drivers/net/vrf.c) need the same
skb_cow_head() call?

is_ip_tx_frame() sends ETH_P_IPV6 frames there, so it can receive the same
cloned skbs from tc mirred. It only makes the header linear, then strips
the Ethernet header and passes the skb on with the head still shared:

drivers/net/vrf.c:vrf_process_v6_outbound() {
    ...
	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct ipv6hdr)))
		goto err;

	iph = ipv6_hdr(skb);
    ...
	__skb_pull(skb, skb_network_offset(skb));

	memset(IP6CB(skb), 0, sizeof(*IP6CB(skb)));
	ret = vrf_ip6_local_out(net, skb->sk, skb);
    ...
}

ip6_finish_output2() reallocates the head only when there is too little
headroom, and doesn't check for a clone. With a cached hardware header,
neigh_hh_output() then writes into the shared headroom, which holds the
other reference's Ethernet header:

include/net/neighbour.h:neigh_hh_output() {
    ...
	memcpy(skb->data - HH_DATA_MOD, hh->hh_data,
	       HH_DATA_MOD);
    ...
}

If a transport-mode xfrm policy applies, xfrm6_transport_output() can also
memmove() the IPv6 header inside the shared head.

Does this leave the shared-head corruption reachable by sending IPv6
instead of IPv4? The ipvlan commit cited in the changelog, a45dbf182137
("ipvlan: make outbound skb headers writable"), added skb_cow_head() to
both the v4 and v6 functions.

Could the same check be added after pskb_may_pull() and before
iph = ipv6_hdr(skb) in vrf_process_v6_outbound()?

[Severity: High]
This is a pre-existing issue, but should vrf_setup() (drivers/net/vrf.c)
clear IFF_TX_SKB_SHARING? It inherits the flag from ether_setup(), which
tells pktgen that the vrf transmit path accepts skbs with users > 1.

The new skb_cow_head() in vrf_process_v4_outbound() is a no-op for an skb
that is shared but not cloned. The function then changes the dst, pulls
skb->data, clears the control block and may queue the skb.

>From reading the code (not reproduced), with pktgen running clone_skb > 0
on a vrf device and an unresolved next hop:

pktgen_xmit()
  vrf_xmit()
    vrf_process_v4_outbound()
      ip_finish_output2()
        __neigh_event_send()
          __skb_queue_tail(&neigh->arp_queue, skb);

vrf_xmit() reports success and pktgen submits the same sk_buff again while
it is still on arp_queue.

Can the second __skb_queue_tail() corrupt the list, so that the skb is
freed while still queued?

ipvlan clears the flag in its setup code:

	dev->priv_flags &= ~(IFF_XMIT_DST_RELEASE | IFF_TX_SKB_SHARING);

[Severity: Medium]
This isn't a bug introduced by this patch, but the new goto err in
vrf_process_v4_outbound() adds another path to the non-atomic counter
update in vrf_tx_error() (drivers/net/vrf.c):

static void vrf_tx_error(struct net_device *vrf_dev, struct sk_buff *skb)
{
	vrf_dev->stats.tx_errors++;
	kfree_skb(skb);
}

vrf_setup() sets dev->lltx = true and IFF_NO_QUEUE, so there is no transmit
lock or default qdisc to serialize this.

If two CPUs transmitting on the same vrf device hit an error path together,
can one of the tx_errors increments be lost?

The other tx_errors++ sites in vrf.c follow the same pattern. Would
DEV_STATS_INC(dev, tx_errors) work here, as used in ipvlan?

>  	ip4h = ip_hdr(skb);
>
>  	memset(&fl4, 0, sizeof(fl4));

[Severity: Medium]
This is a pre-existing issue, but does the saddr rewrite later in
vrf_process_v4_outbound() (drivers/net/vrf.c) leave ip4h->check stale?

	if (!ip4h->saddr) {
		ip4h->saddr = inet_select_addr(skb_dst(skb)->dev, 0,
					       RT_SCOPE_LINK);
	}

When a frame arrives with a zero source address and inet_select_addr()
returns a non-zero one, nothing in vrf.c updates the header checksum.

vrf_ip_local_out() only calls vrf_nf_reset_ct(), the LOCAL_OUT hook and
dst_output(). Unlike __ip_local_out() in net/ipv4/ip_output.c, it doesn't
call ip_send_check().

Unless the packet is fragmented or GSO-segmented later, will it be sent
with an invalid IPv4 header checksum? A TCP or UDP checksum already
computed over the zero source address would also become stale.

Would adding ip_send_check(ip4h) after the saddr update be the minimum
needed here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224104514.868586-1-malhyuk97%40gmail.com
