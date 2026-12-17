Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539113;
	b=MNUHEMmphXbdk4MkwUd3Up/EUPbhbWzpFef9ks9anxhPuLIIl/DKXPBHttz/p19euB/q
	 UVvS7FbaONrZ8Xw3EMdi3M07QsVMmZ6FUgYbrlRUFq5L98iEDNEzjG31wImLrwxf6m+GV
	 wzNVJufTsUKtBfyLssZC90GH6h5QL9DPJdJYrjDKGHabKiQFAOOZFloxUQzgt/r2fI2xx
	 rCZ4DdHc6sNrzC6P750bDWwO5Xi+kfFgr4CSLLcej2EEVDbDMuxUHqZe+BKbzhSld6W/T
	 ctA5gNhzLXzaL6XDGVJpLXlKvwl22Mfc4PHRPvCqQOD0cYM4EBIrt8OLZYvV+ZdkaHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539113;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=e8z08nGYqYpli4QYZpt1dQPNiq681OcGHRbrku1v+Kw=;
	b=F6xUwofJ5j3kuW9u1u1dFPDAidOYGuDogSZFAtnGlUv2PNjJf89O9GNiraeozYfjFEOb
	 1c5yD0nQD8czS7uErP9ZVzRKzbrTP+5bX+R3xiy/hz8pS+kLNQ7oFwu6RfXV81e35nTPT
	 ApR0rC027sqwzeFuP2aGOEraC9RyTSkqeVxkDWCOnbVM2lMpTK2vuLkzoHuVoORDJGUyT
	 sYLavhoaxo2EUAB7TQujCai41/F76KKR7wHF3pODcBKBVjuzZXI2WZLvM1apANfUgkhdc
	 +YYM2GFWmozsi2SzZbhDtmPrAxlFqsJ/Uhr0AJx3k+ln1FaQVQ6JQFYPGMeIdqYPRhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOjqjV3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16CC606A323;
	Thu, 17 Dec 2026 20:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOjqjV3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362491F000D9;
	Thu, 17 Dec 2026 20:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539112;
	bh=e8z08nGYqYpli4QYZpt1dQPNiq681OcGHRbrku1v+Kw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KOjqjV3zKdz3iSbJHc8o5yNvG3mAsgb5ASZLGqZMDvKWg3mHES88hrqCxIFo00eJA
	 uDyG9SOk6GQAItRGyGH/h8t2lwavmTY2Ojzifu+h7EJTZeEW8YnC5h3oHFhOzUK15W
	 1nkaeVbgNCfLezXFBhVtBooysBx3KGnpF/v0GQGiQbtd8hEUk6uM6HnY83V1JW/2T4
	 zsiso5h4lLOd7GYGhZhk4GI/zssmlWQE7WZjLjN04DfjzhuzxXV6jWTRDEHAeuUfuN
	 Y9zrnxi3VH4uztez4TD0KU3kX6u8TyNPLuFjnszGZXGupdgnWcsXKJ/U3+FJQNdDUz
	 ysYI8wE3gDZnw==
Subject:
 Re: [PATCH net v2] r8169: use new Tx descriptor format for TSO on RTL8127A
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 20:25:11 +0000
Message-ID: <179753911172.3147.9705193820685547193@kernel.org>
In-Reply-To: <20261214082344.1762-1-javen_xu@realsil.com.cn>
References: <20261214082344.1762-1-javen_xu@realsil.com.cn>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] r8169: unbounded gso_size overflows opts[1] flags in
  rtl8169_tso_csum_v3()
- [Medium] The patch and the existing code describe MAC OCP register
  0xeb58 in conflicting ways, and the commit message does not match the…
- [Low] The comment added by this patch, "/* Hardware treats TD2_GTSENV4
  == 0 as IPv6 */", is in the wrong function.
- [Low] r8169: missing return false on unknown gso_type in
  rtl8169_tso_csum_v3()

--

r8169: use new Tx descriptor format for TSO on RTL8127A

This patch adds a new TSO descriptor encoding for RTL8127A
(RTL_GIGA_MAC_VER_80) that puts the GiantSend flags in opts2. It also
writes MAC OCP register 0xeb58 in rtl_hw_start_8127a() to enable the new
layout. The new encoding is used from rtl8169_start_xmit() through a new
rtl8169_tso_csum_v3() helper.

> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index 1da64c6e39e26..105287384f9c0 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c

[ ... ]

> @@ -4365,6 +4373,9 @@ static void rtl_hw_start_8127a(struct rtl8169_private *tp)
>  {
>  	rtl_set_def_aspm_entry_latency(tp);
>  	rtl_hw_start_8125_common(tp);
> +
> +	/* enable new TSO descriptor layout */
> +	r8168_mac_ocp_modify(tp, 0xeb58, 0x0003, 0x0002);
>  }

[Severity: Medium]
Which bit of 0xeb58 selects the layout that rtl8169_tso_csum_v3() relies
on?

rtl_hw_start_8125_common() also runs for RTL_GIGA_MAC_VER_80, and it
already describes bit 0 of the same register as the new Tx descriptor
format and clears it:

rtl_hw_start_8125_common() {
    ...
	/* disable new tx descriptor format */
	r8168_mac_ocp_modify(tp, 0xeb58, 0x0001, 0x0000);
    ...
}

This new write then clears bit 0 again and sets bit 1. After this patch,
the bit the driver calls the "new tx descriptor format" stays disabled on
RTL8127A.

The commit message says:

    RTL8127A should be used with the new Tx descriptor format, where the
    GiantSend (TSO) flags live in opts2.

The commit message doesn't say that a separate bit (bit 1) is what
actually changes. The two sites also use different names ("tx descriptor
format" and "TSO descriptor layout").

Suppose bit 0 is actually the selector the new opts2 TSO encoding needs.
The MAC would then stay in legacy mode while rtl8169_tso_csum_v3() sets
TD2_LSO, TD2_GTSTCP and TD2_GTSENV4 at opts2 bits 16, 30 and 29. Bits 29
and 30 are the legacy TD1_IPv4_CS and TD1_TCP_CS positions, and opts1
would have no legacy GTSENV bit. Could that bring back the TSO hang this
patch is meant to fix?

Could the 0xeb58 bits get named defines? It would also help if the commit
message said which bit selects the new TSO layout and how it relates to
the bit 0 cleared in rtl_hw_start_8125_common().

[ ... ]

> @@ -5001,6 +5012,7 @@ static bool rtl8169_tso_csum_v2(struct rtl8169_private *tp,
>  		if (shinfo->gso_type & SKB_GSO_TCPV4) {
>  			opts[0] |= TD1_GTSENV4;
>  		} else if (shinfo->gso_type & SKB_GSO_TCPV6) {
> +			/* Hardware treats TD2_GTSENV4 == 0 as IPv6 */
>  			if (skb_cow_head(skb, 0))
>  				return false;
>  

[Severity: Low]
Is this comment in the wrong function?

rtl8169_tso_csum_v2() is the legacy-layout path for every csum_v2 chip
except RTL_GIGA_MAC_VER_80. It never uses TD2_GTSENV4, and a few lines
below it selects IPv6 explicitly:

			tcp_v6_gso_csum_prep(skb);
			opts[0] |= TD1_GTSENV6;

The comment contradicts the code next to it.

The v2 changelog says "Document that TD2_GTSENV4 clear selects IPv6 in
rtl8169_tso_csum_v3()". However, the SKB_GSO_TCPV6 branch in
rtl8169_tso_csum_v3() below still has no comment:

> +	} else if (shinfo->gso_type & SKB_GSO_TCPV6) {
> +		if (skb_cow_head(skb, 0))
> +			return false;
> +
> +		tcp_v6_gso_csum_prep(skb);
> +	} else {

[Severity: Low]
What happens to an skb that has gso_size set but neither
SKB_GSO_TCPV4 nor SKB_GSO_TCPV6 in gso_type?

In rtl8169_tso_csum_v2() the else branch only warns. TD1_GTSENV4 and
TD1_GTSENV6 are set inside their own branches, so giant send stays
off for that skb. In rtl8169_tso_csum_v3() the else branch also only
warns, but the code after the if/else then sets TD2_LSO and TD2_GTSTCP
unconditionally, with TD2_GTSENV4 clear. The hardware reads that as an
IPv6 TCP TSO request, even though tcp_v6_gso_csum_prep() was never
called and the frame may not be TCPv6 at all.

This should be rare, but it does not look impossible. An skb with
gso_size set, gso_type 0 and CHECKSUM_PARTIAL gets through
gso_features_check(), because net_gso_ok() returns true for a zero
gso_type. Generic XDP redirect via generic_xdp_tx() also calls
netdev_start_xmit() without validate_xmit_skb(), so for example a small
SKB_GSO_UDP_L4 skb from a tun device could reach rtl8169_start_xmit().
Both need a misbehaving upper layer or a privileged setup, so this is
not a security issue, but programming a bogus IPv6 TSO descriptor seems
worse than dropping the packet.

Since rtl8169_start_xmit() already drops the skb at err_dma_0 when
rtl8169_tso_csum_v3() returns false, could the else branch return
false after the WARN_ON_ONCE()?

[Severity: High]
rtl8169_tso_csum_v3() shifts mss straight into opts[1] without
bounding it to TD_MSS_MAX. The MSS field is 11 bits wide at bits
18..28, so any gso_size above 0x7ff spills into bit 29 (TD2_GTSENV4),
bit 30 (TD2_GTSTCP) and bit 31, while the MSS that the chip actually
sees is truncated.

For example, an IPv6 TSO skb with gso_size 0x800 ends up with
TD2_GTSENV4 set and an MSS of 0. By that point tcp_v6_gso_csum_prep()
has already zeroed payload_len, so the chip gets an IPv4 giant send
request with MSS 0 for an IPv6 frame. With gso_size 0x2000, bit 31 is
set instead, again with MSS 0. The commit message already says that
TSO descriptors the chip does not expect can hang RTL8127A, so
couldn't this stall the TX queue?

Nothing on the way to rtl8169_start_xmit() seems to stop such an skb.
__virtio_net_hdr_to_skb() accepts any gso_size up to 0xfffe as long as
the payload is longer than it, which is reachable from a guest through
vhost-net or a bridged tap, and from an unprivileged user namespace
through AF_PACKET with PACKET_VNET_HDR. gso_features_check() only
looks at gso_segs and skb->len. rtl8169_fix_features() only compares
dev->mtu against TD_MSS_MAX, which says nothing about forwarded or
vnet_hdr skbs. rtl8169_features_check() only checks the transport
offset against GTTCPHO_MAX. For SKB_GSO_DODGY skbs, tcp_gso_segment()
then returns NULL segs because the device advertises TSO, so the skb
reaches the driver unchanged.

The same unbounded shift already exists in rtl8169_tso_csum_v1() and
rtl8169_tso_csum_v2(), but the new layout puts the TSO selector bits
right above the MSS field. Would it make sense to clear
NETIF_F_ALL_TSO in rtl8169_features_check() when
skb_shinfo(skb)->gso_size > TD_MSS_MAX, the way cp_features_check()
does in 8139cp.c? That would cover all three paths.

Should the comment move into this branch instead?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214082344.1762-1-javen_xu%40realsil.com.cn
