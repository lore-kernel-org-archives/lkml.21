Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459157;
	b=P5QdTPcDza+3aEfbHvmIi3bDEXnMOKywzz99EM5vDZa+WksLSVn6dAT4OHihJ/eUukDW
	 qOwjUv2sU+I4lUl357L+f6qy6PHXm4/nLOgwDak9nLKQAzB0kEY9Q0Y8FbEnO23j3urXb
	 ZdjEEBZCFH9Aczq+0wkGJH8LOEznygYh4WhW8AP94ExLTK9NXISCRidsV+1smfLksN5c9
	 DWlJlpdzF3fhsNEJoemCnYlxVno0vlPm0CJp5uZp78pcjncqbWnu6y4LZh6r/ooKpSGW3
	 cJAZGlwuFQ5Ew1V6AAhvGeZqHJmQ6O2bGZx4ZeVGgcFo+Qmf1kBkMrMlQRwjoo1LGqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459157;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+cdkgO7srGyPJpqOHPo+nuOBEkMaxf2kh6FjZeUfB1A=;
	b=CyiYr6F4ZmTQoqy9aiH4jHj7ugbquGOSISTbH4GoC4xzM7xXgu+BR5O7OL3IN3Os9J13
	 LJXWQX2WDG2wbAUhvA3AngmHYdOXR3kN94FOK4P1dvKajzSIYr1ntapyde39BgKUSfJ41
	 1BimDw+r3oibOgl+0d5Q29KKyu+WbYBhKzIUGE9OENmoHzNx8CdsKU+Z0Y33K30ESWtSQ
	 lY/S9q0eJSRbsPUNxMWz7BKXDqZEJK3bcDToZEQSnKr/NHKe3YY7OcgamekB85YsCqIE6
	 TIHWy65pj0IusOuwtEvCpvuKRRWZwlUXjiT8R/uQHI5YxJyXQpNzqO0Mi11FKjTOe/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCtcWjhR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B7A606A322;
	Wed, 16 Dec 2026 22:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCtcWjhR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7BD01F01562;
	Wed, 16 Dec 2026 22:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459157;
	bh=+cdkgO7srGyPJpqOHPo+nuOBEkMaxf2kh6FjZeUfB1A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TCtcWjhR2UQhwmzbxz1mru3qADUGEpbsRckKBIOFf12HsX9diRoCaXiZTJ6fcKNeJ
	 nXuktAYFHVmPJGqeQOuzuMwwwWujzflAlHg6AiR31MlQYVtm+ud/Y8e5GPVbodP59A
	 qfHiuBeuaOrkH11YUPdL9dayIofP71DaLikr2Zf/6eTPAg34rwesV3HmQjGawQyDMJ
	 W+2qrbHapWUWCIYh4VIR+my2GCOqWMuOAJWGCoaBXIVR9QgWaaNz5vCzuAV9qcdiAU
	 vdyKhsi5bksn5VVWxufc/Qh4uY2IxqkZiuL/2v2pUx8xSkMUF2+3WQ78sAq1nG5nAk
	 C0OhLdgf4bJvQ==
Subject: Re: [PATCH net-next v4] ip_tunnel: handle a tunnel MTU below
 IPV6_MIN_MTU like sit
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, willemb@google.com
Date: Wed, 16 Dec 2026 22:12:36 +0000
Message-ID: <179745915629.3136.11038766464975953021@kernel.org>
In-Reply-To: <20261214-ip-tunnel-ipv6-min-mtu-df-v4-1-14f3ebe7c45d@jamessawyer.co.uk>
References: <20261214-ip-tunnel-ipv6-min-mtu-df-v4-1-14f3ebe7c45d@jamessawyer.co.uk>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says that raising the tunnel MTU to
  IPV6_MIN_MTU makes "the existing paths behave as in sit".

--

ip_tunnel: handle a tunnel MTU below IPV6_MIN_MTU like sit

This patch changes tnl_update_pmtu() for IPv6 payloads on tunnels that
are not collect-md. When the underlay route MTU is not locked and leaves
less than IPV6_MIN_MTU, the computed MTU is raised to 1280 and the outer
DF is cleared, as sit does in ipip6_tunnel_xmit(). To allow this,
tnl_update_pmtu() now takes df by reference.

> diff --git a/net/ipv4/ip_tunnel.c b/net/ipv4/ip_tunnel.c
> index c73a53df07dce..4f0aafac6a802 100644
> --- a/net/ipv4/ip_tunnel.c
> +++ b/net/ipv4/ip_tunnel.c

[ ... ]

> @@ -537,9 +537,14 @@ static int tnl_update_pmtu(struct net_device *dev, struct sk_buff *skb,
>  	pkt_size = skb->len - tunnel_hlen;
>  	pkt_size -= dev->type == ARPHRD_ETHER ? dev->hard_header_len : 0;
>  
> -	if (df) {
> +	if (*df) {
>  		mtu = dst_mtu(&rt->dst) - (sizeof(struct iphdr) + tunnel_hlen);
>  		mtu -= dev->type == ARPHRD_ETHER ? dev->hard_header_len : 0;
> +		if (!md && skb->protocol == htons(ETH_P_IPV6) &&
> +		    mtu < IPV6_MIN_MTU && !ip_mtu_locked(&rt->dst)) {
> +			mtu = IPV6_MIN_MTU;
> +			*df = 0;
> +		}

[Severity: Medium]
The commit message says raising the MTU here makes "the existing paths
behave as in sit". Does that hold for the rt6 metric update further down
in tnl_update_pmtu()?

Before this patch, an underlay PMTU of 552 to 1303 (plain GRE) left mtu
below IPV6_MIN_MTU, so this branch never ran:

net/ipv4/ip_tunnel.c:tnl_update_pmtu() {
    ...
	if (rt6 && mtu < dst_mtu(skb_dst(skb)) &&
		   mtu >= IPV6_MIN_MTU) {
		if ((daddr && !ipv4_is_multicast(daddr)) ||
		    rt6->rt6i_dst.plen == 128) {
			rt6->rt6i_flags |= RTF_MODIFIED;
			dst_metric_set(skb_dst(skb), RTAX_MTU, mtu);
		}
	}
    ...
}

Now mtu is set to 1280. skb_dst_update_pmtu_no_confirm() creates an
RTF_CACHE exception that expires, but skb_dst(skb) does not change. So
dst_mtu(skb_dst(skb)) is still the tunnel device MTU, for example 1476.

On a point-to-point tunnel, or for a /128 route, will this now write
RTAX_MTU=1280 onto the per-cpu copy of the fib6 route?

That write never calls rt6_update_expires(). The clamp would therefore
outlive the IPv4 PMTU exception, and "ip -6 route flush cache" would not
remove it.

When the underlay PMTU recovers, mtu goes back above the stored 1280.
The mtu < dst_mtu(...) test is then false, so nothing raises the metric
again. Without the patch, traffic in this range returned to the full MTU
once the IPv4 exception expired.

sit stores only the expiring exception:

net/ipv6/sit.c:ipip6_tunnel_xmit() {
    ...
		if (mtu < IPV6_MIN_MTU) {
			mtu = IPV6_MIN_MTU;
			df = 0;
		}

		if (parms->iph.daddr)
			skb_dst_update_pmtu_no_confirm(skb, mtu);
    ...
}

The notes below the --- line mention this metric write and a planned
follow-up to remove it. Those notes will not end up in git history,
though.

The new code also differs from sit in a second way. sit applies the
clamp without checking for a lock. Here, routes where
ip_mtu_locked(&rt->dst) is true are skipped. That looks reasonable,
because iptunnel_xmit() already clears DF for locked routes:

net/ipv4/ip_tunnel_core.c:iptunnel_xmit() {
    ...
	iph->frag_off	=	ip_mtu_locked(&rt->dst) ? 0 : df;
    ...
}

However, the commit body only hints at this ("values below 552 are
stored locked").

Could the commit message describe both differences from sit? Or could
the metric write be handled in this patch, so the 1280 clamp on the
inner route does not persist?

>  	} else {
>  		mtu = skb_valid_dst(skb) ? dst_mtu(skb_dst(skb)) : dev->mtu;
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-ip-tunnel-ipv6-min-mtu-df-v4-1-14f3ebe7c45d%40jamessawyer.co.uk
