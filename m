Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797167287;
	b=lkYOlHvWEtb7Bxi+IiwKn/Q47npH++lMjb9AxhEP7yptm+JSWMhiqjogLDq4hvu+R7Y9
	 IWXzqxPTlRHkOZjbqM9rU4dogHmd91sqliJ1BbxElpM/XnXIWwlAKXafmEPTSk0F/lohU
	 kIvtFHNOkaRDdXKLi7n6lVvoOUtLG/Eun6+waLl64L24P1pJmX2ndyR6QiSQevHRWKhrn
	 HjBP8IfsGkq6fZqKk1kJ1W96cLiNC1w4x01Mjvb72/9ZdTTmhA4LcX1Z638j2LBRMztZD
	 /nHkSqq+6mRjAwfQ6mD9GHSNyNgi+Yww2bThbV0xZ8kdfeEtVI+a8Jb4h7wJ7dgNh2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167287;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=40l5qBq9NwG2Q1r9Krzja2o4m6J6XbbAK01uHtokyvE=;
	b=1NRgUY9+gxL0OeGgyZVuHJg2wanLO7oAFHl6amBH3QVpVl9wYHrVIQMgZiCcubTvnnvg
	 7tFkWFpoSTiIAEN37bPQMQUp4CMxf+vw4wJE/6McDkwzpQypl1wBVkG0ZcIQUnXmqE2ew
	 Dx0d5BCUe38WTUGzyGZTD7DADx55EPxQ3768glWa0wOPe/8IXirKl3VEvxd2umIXqy8P9
	 lUd51P+x4ItdD3LsTwmHQFrFX6MF6JgGnym+0tIPp2O78Rn255k0PRJAnnME8m59Xl3jZ
	 ckBhza4dYhNlWPuz42U1tIkeaW5FBxxepgaflwEgZzKdGCC4q2nb6ATWKS6WYxAK0VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqzN7JIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5080D606A31D;
	Sun, 13 Dec 2026 13:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqzN7JIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CCC11F00936;
	Sun, 13 Dec 2026 13:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797167286;
	bh=40l5qBq9NwG2Q1r9Krzja2o4m6J6XbbAK01uHtokyvE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CqzN7JIhLRSrRPwAzKl2n8gmxEmPGX/oYPdfxeltQn24w5Pn3+r6yLswlskaE6Wot
	 4TieTU4rEvMPMPAGxloll7mDb0K/gyuHWsfAxJJGLCnXAAx2DzC/DsSl2ujp0oNOBR
	 5kEcM5vS1SrZOFONip92rVjBTJchyrjLNRDNYYNOEfEL9jdv2TaHXrMLzu7yh5pQac
	 DSQS3apwhXpDIfTTofz59BkTwlclxjqqBW9ZHTVjVY4LF5w/aQ727rDNFpEabQV/YX
	 cAFqAftaXoe6hiWZfA/2tg9fwVeF52dKacwyT0uYFUaHCOqjdTdKppPldBQ/Be2dBr
	 GG5sGdiv1Bh8A==
Subject: Re: [PATCH net-next v2] ip_tunnel: handle a tunnel MTU below
 IPV6_MIN_MTU like sit
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, willemb@google.com
Date: Sun, 13 Dec 2026 13:08:05 +0000
Message-ID: <179716728584.3136.13817163182451028628@kernel.org>
In-Reply-To: <20261209-ip-tunnel-ipv6-min-mtu-df-v2-1-520d2322a487@jamessawyer.co.uk>
References: <20261209-ip-tunnel-ipv6-min-mtu-df-v2-1-520d2322a487@jamessawyer.co.uk>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message describes underlay PMTUs below 552 as
  already working ("values below 552 are stored locked and…
- [Low] The commit has no Signed-off-by tag.
- [Low] The patch title says it handles a small tunnel MTU "like sit",
  but it copies only part of sit's logic.

--

ip_tunnel: handle a tunnel MTU below IPV6_MIN_MTU like sit

For IPv6 payloads on tunnels that are not collect-md, this commit makes
tnl_update_pmtu() raise the computed MTU to IPV6_MIN_MTU and clear the
outer DF bit when the underlay path leaves less than 1280 bytes. This is
meant to match ipip6_tunnel_xmit(): inner packets larger than 1280 get a
Packet Too Big (1280), and packets of 1280 bytes or less are sent with the
outer packet fragmented.

> ip_tunnel: handle a tunnel MTU below IPV6_MIN_MTU like sit

[ ... ]

> This issue was found and the fix written with AI assistance.

[Severity: Low]
The commit message ends here and has no Signed-off-by tag.

Documentation/process/coding-assistants.rst says AI agents must not add
Signed-off-by. The human submitter has to add their own Signed-off-by to
certify the DCO.

Could the submitter add a Signed-off-by for the next version?

> diff --git a/net/ipv4/ip_tunnel.c b/net/ipv4/ip_tunnel.c
> index c73a53df07dce..e247bcd152543 100644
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
> +		    mtu < IPV6_MIN_MTU) {
> +			mtu = IPV6_MIN_MTU;
> +			*df = 0;
> +		}

[Severity: Medium]
The commit message says:

    values below 552 are stored locked and iptunnel_xmit() already clears
    DF then.

Doesn't this clamp still change behaviour in that locked range?

If an ICMP fragmentation-needed reports an MTU below ip_rt_min_pmtu,
__ip_rt_update_pmtu() stores a locked 552:

net/ipv4/route.c:__ip_rt_update_pmtu() {
    ...
	if (mtu < net->ipv4.ip_rt_min_pmtu) {
		lock = true;
		mtu = min(old_mtu, net->ipv4.ip_rt_min_pmtu);
	}
    ...
}

A GRE tunnel with default pmtudisc has df set. So tnl_update_pmtu()
computes mtu = 552 - 20 - 4 = 528, and the new block raises that to 1280.

Before this patch, 528 skipped both of the mtu >= IPV6_MIN_MTU blocks.
iptunnel_xmit() then cleared DF for the locked route:

net/ipv4/ip_tunnel_core.c:iptunnel_xmit() {
    ...
	iph->frag_off	=	ip_mtu_locked(&rt->dst) ? 0 : df;
    ...
}

As a result, inner IPv6 packets up to dev->mtu (for example 1476) were
delivered with the outer packet fragmented.

After this patch, non-GSO inner packets from 1281 bytes up to dev->mtu get
icmpv6_ndo_send(ICMPV6_PKT_TOOBIG, 1280) and are dropped with -E2BIG. If
the sender's PTB is filtered, those packets are lost completely.

Should the commit message describe this change for underlay values below
552?

The rt6 metric update further down in tnl_update_pmtu() is affected too:

		if (rt6 && mtu < dst_mtu(skb_dst(skb)) &&
			   mtu >= IPV6_MIN_MTU) {
			if ((daddr && !ipv4_is_multicast(daddr)) ||
			    rt6->rt6i_dst.plen == 128) {
				rt6->rt6i_flags |= RTF_MODIFIED;
				dst_metric_set(skb_dst(skb), RTAX_MTU, mtu);
			}
		}

Now that mtu is exactly 1280, this block runs for every underlay value
that leaves less than 1280. On plain GRE that covers both the locked range
and the 552 to 1303 range. It writes RTAX_MTU = 1280 on the per-cpu rt6
copy of the forwarding route, and that value does not expire.

After the IPv4 and IPv6 PMTU exceptions have both expired, ip6_mtu() on
that per-cpu route still returns 1280. Forwarded IPv6 packets larger than
1280 keep getting PTB(1280) until the fib6 entry changes.

This is only mentioned in the notes below the line ("With this patch a
value of 1280 can also be stored there"). Should the commit message
describe it, or should the patch avoid storing the pinned 1280?

[Severity: Low]
The subject says this handles a small tunnel MTU like sit. However,
ipip6_tunnel_xmit() first rejects an MTU below IPV4_MIN_MTU, and only then
raises it:

net/ipv6/sit.c:ipip6_tunnel_xmit() {
    ...
	if (df) {
		mtu = dst4_mtu(&rt->dst) - t_hlen;

		if (mtu < IPV4_MIN_MTU) {
			DEV_STATS_INC(dev, collisions);
			ip_rt_put(rt);
			goto tx_error;
		}

		if (mtu < IPV6_MIN_MTU) {
			mtu = IPV6_MIN_MTU;
			df = 0;
		}
    ...
}

In tnl_update_pmtu(), any mtu below 1280 becomes 1280 with DF cleared,
including values below 68 and negative values. That can happen with a
small dst_mtu(&rt->dst) combined with a large tunnel_hlen (GRE
key/csum/seq, FOU/GUE encap) or with gretap's hard_header_len.

In that case the tunnel advertises 1280 and sends PTB(1280). ip_fragment()
then splits each 1280-byte inner packet into many tiny outer fragments,
where sit would drop the packet and count a collision.

Should the IPV4_MIN_MTU check from sit be added here as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-ip-tunnel-ipv6-min-mtu-df-v2-1-520d2322a487%40jamessawyer.co.uk
