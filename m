Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575749;
	b=y1ZsmUsVQi5/GHWFaxbB+M66lHbiku+nxkeaodDowD4+WyrVFa5nVmkD6qnD8qDS4O63
	 XloAmUnDKj7WzEUaENIK+DqdjJ136b3TFuBhimqSEdoA+3WUuCdFgYNZwccqsvcKRhAes
	 I7LojcTyzcPF/rRxdFm6ltcCAaqUC0lWzX1urQE4rDM4fYTe3h6oXNX/4TSqIVfgV/8w+
	 5+XVSF6Q/+Fk8pZk8jdNOug/OTCUAxL2xd0wyNKwmwGyZUZs6O86Cp8c1wVbSfDL29wjn
	 1hOZdHoh6lFEwRtm3PjX9CliDeONXIWxg3MwnazTKVyC9LGCZ+ug/ZvOoda4HO2pe1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575749;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0HFkwzlaeToHHqXm7XvAqtKSSwwqtekokW3hm/elQ5o=;
	b=It2vTUJ81XD5VqPxVLZaiAsbc3a7XYI+ex1u+QJAP2OVuL+2zGRSUarEzXx0164W2MqM
	 msa/J8WSJQdavb+9z6DF8VXRQ4+1lcKgqQui0MSAL10vJStjiY++W2+JN511bW7qe5hol
	 aprUh+Tj1wjWj6SAhLzMa5APhUnb2H3+Q2dCgaMJsZ1X84Lo5wjQxJh/vuMfFqOFWKQyG
	 87QVP0U1PQ7BmWAsJOy41t41Wurn/n09gijpg29UZMH2GQImHbGFafEtllNyR3nc8Uxd4
	 DUGsXKQ+aHKY8pUgHygYzmR6dt73Om6JsYCshN8NbWYGX5k/Z3RpVG6oGgd0uMuGZaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CFPxqExt;
	arc=none smtp.remote-ip=91.218.175.53
Received: from mta0.migadu.com (out-53.mta0.migadu.com [91.218.175.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A45606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A45606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CFPxqExt
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DfNuFm0Y9YtWeswGFZJh5Ipn2uD9B6u3KdhMWse9GDw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797575746; v=1; x=1798180546;
 b=CFPxqExtO7Z/udpQOdezuZCb4cB2AYetsSB8Ht1AYwvM2BL9BpGTCiu5aeLvv8h6X+ccJGF2
 FNFAKRxaO/h+KYcpNdY58jEH2Ke4ea/l2s7Q+Ti7e/KqGGeoUmL5o/VelFutLTcAHlHazjOOGw1
 ZqMYO/OE7mcxt8MDcGlgGyUI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 7315d39ac8b62c83;
	Fri, 18 Dec 2026 06:35:34 +0000
X-Mizu-Trace-ID: 7315d39ac8b62c83
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 14:35:22 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Qian Hu <qian.hu@mediatek.com>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, srv_heupstream@mediatek.com,
	chuanbing.xiang@mediatek.com
Subject: Re: [PATCH net v2] ipv4: protect skb->dev access in ip_mc_output()
Message-ID: <ayTUKrDjh1DE8kzY@fedora>
References: <179747892670.67561.5549392180937640002@mediatek.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179747892670.67561.5549392180937640002@mediatek.com>

On Thu, Dec 17, 2026 at 11:42:06AM +0800, Qian Hu wrote:
> In ip_mc_output(), skb->dev is assigned directly from rt->dst.dev without
> holding an RCU read lock. During concurrent device unregistration, the
> route's device pointer can be replaced with blackhole_netdev and its
> reference to the old net_device dropped while ip_mc_output() is still
> using skb->dev.
> 
> In the multicast and broadcast loopback paths, ip_mc_finish_output()
> replaces the cloned skb's dst with a loopback route while keeping the
> original skb->dev, and passes the skb to dev_loopback_xmit() -> netif_rx().
> With RPS enabled, get_rps_cpu() then accesses dev->_rx on the stale or
> freed net_device, leading to a kernel panic.
> 
> The following NULL pointer dereference at offset 0x48 was observed on a
> 6.1 kernel during concurrent UDP broadcast transmission and AP interface
> unregistration:
> 
>   Call trace:
>    get_rps_cpu+0x48/0x244
>    netif_rx_internal+0x13c/0x174
>    netif_rx+0x4c/0x14c
>    dev_loopback_xmit+0x110/0x128
>    ip_mc_finish_output+0x80/0x138
>    ip_mc_output+0x170/0x308
>    ip_send_skb+0x68/0x100
>    udp_send_skb+0x1c4/0x384
>    udp_sendmsg+0x7c0/0x8a8
>    udpv6_sendmsg+0x1e8/0xb74
>    inet6_sendmsg+0x5c/0x7c
>    __sys_sendto+0x178/0x1e8
>    __arm64_sys_sendto+0x28/0x3c
> 
> Use skb_dst_dev_rcu() under an RCU read lock covering the synchronous
> loopback and output paths (including the ttl == 0 early return), matching
> the read-side protection added to ip_output() in commit 1dbf1d590d10
> ("net: Add locking to protect skb->dev access in ip_output"), and already
> present for IPv6 multicast loopback via ip6_output().
> 
> Fixes: 4a6ce2b6f2ec ("net: introduce a new function dst_dev_put()")
> Signed-off-by: Qian Hu <qian.hu@mediatek.com>
> ---
> v2:
>  - Add Fixes: tag (Willem de Bruijn).
> 
> v1: https://lore.kernel.org/r/179739371847.2042252.6746823699297904987@mediatek.com
> 
>  net/ipv4/ip_output.c | 19 ++++++++++++-------
>  1 file changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
> index 94a40e7ed..5c60c1b49 100644
> --- a/net/ipv4/ip_output.c
> +++ b/net/ipv4/ip_output.c
> @@ -367,12 +367,13 @@ static int ip_mc_finish_output(struct net *net, struct sock *sk,
>  int ip_mc_output(struct net *net, struct sock *sk, struct sk_buff *skb)
>  {
>  	struct rtable *rt = skb_rtable(skb);
> -	struct net_device *dev = rt->dst.dev;
> +	int ret;
>  
>  	/*
>  	 *	If the indicated interface is up and running, send the packet.
>  	 */
> -	skb->dev = dev;
> +	rcu_read_lock();
> +	skb->dev = skb_dst_dev_rcu(skb);
>  	skb->protocol = htons(ETH_P_IP);
>  
>  	/*
> @@ -406,7 +407,8 @@ int ip_mc_output(struct net *net, struct sock *sk, struct sk_buff *skb)
>  
>  		if (ip_hdr(skb)->ttl == 0) {
>  			kfree_skb(skb);
> -			return 0;
> +			ret = 0;
> +			goto out_unlock;
>  		}
>  	}
>  
> @@ -418,10 +420,13 @@ int ip_mc_output(struct net *net, struct sock *sk, struct sk_buff *skb)
>  				ip_mc_finish_output);
>  	}
>  
> -	return NF_HOOK_COND(NFPROTO_IPV4, NF_INET_POST_ROUTING,
> -			    net, sk, skb, NULL, skb->dev,
> -			    ip_finish_output,
> -			    !(IPCB(skb)->flags & IPSKB_REROUTED));
> +	ret = NF_HOOK_COND(NFPROTO_IPV4, NF_INET_POST_ROUTING,
> +			   net, sk, skb, NULL, skb->dev,
> +			   ip_finish_output,
> +			   !(IPCB(skb)->flags & IPSKB_REROUTED));
> +out_unlock:
> +	rcu_read_unlock();
> +	return ret;
>  }
>  
>  int ip_output(struct net *net, struct sock *sk, struct sk_buff *skb)
> 
> base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
