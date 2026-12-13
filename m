Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134546;
	b=if2uSz5gaRqEu30l+DAcI74/AKr0ig2VN/Fx2uL09sFt7oWU0WnlKIXFYnpAccWH0y0d
	 RldJ2NTIruLGrARZicKJOuBKrfL9wm5o289chKmop1wA0rieq+QMfh5//cIos7wv8TJ2Q
	 nVfGHeOJ1/PIq/L3ZzxuvNm5ml8eD+nVMOcHDtf8ApIPDa8RvsS+W6NRh2yViWcYe4Q+W
	 Y1v/VCZkQDf4hVARmooL1urMdMrdVOIOwvaGZKuK7hseum4XSzgGzQnzIXDa9OGHgxq6I
	 zocc/xkfq4WYQ+ClzDrH0S8oBrYBiRec3rK337olruLdO2WJfgt8JifK4cNTKpqMfdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=31XJqonCRdi43/q0jb/UJf77k3YXbqD760Qs2BeZvm0=;
	b=jWVdPDIEOHfbYuf2UiMLDFH04BRN2xY+/29RLywZ2e/z/6mcXYSwmq7Ka9cWH1WoAvJx
	 kzpYnfaNuA6SmeRMZNjOCF09LVPMUUe3irB9+/jeUX5tFI4GBUMqbYQBN6QHDeygceZJj
	 kBcgURnTTIdYxjQ3KUiDAFPT1h+ZAjXwbVroYoeS+HEcRXq/68D1zSGZjSVvHVYKMpGRG
	 pdpsiJWPKcrYknvfgkU/PTy9x9BdzZJAKs1xfwDY0mV4x7/xQuG7MsVghvexhLRjpLYEI
	 DZUzmODrooBHZ8vE1KO3TaqiC6xDtmMV9FjC6WJPO6wxKFuyYPYoX3R7NfBkryZOTHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z1fKxGa8;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931CB606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 931CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z1fKxGa8
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd642509so59638346d6.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797134544; x=1797739344; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=31XJqonCRdi43/q0jb/UJf77k3YXbqD760Qs2BeZvm0=;
        b=Z1fKxGa8NO1XTVXNDM/vLlB4LwObeN2UWv8lSM3cv4NTnuFsJ8o3WYAleRjcXisjMq
         zLGnMskpdMbdcwNIO2JKpp4z2WSTR5PVAIFSngAvQkr82oP9tE0jiFm2mnnOsy+LatUl
         KQcCLVh9FiwD7TxOtZdan7bq9feQ1VQ48Q1lvQ+mbR8Pj3dOKDWUe2tEGi+6A7mOP6qt
         KaE33JRx0cI4CCTlQOv5GbYQcTwpcdY84H/Q1HlNe/UYKjdekDZsgI1r2z8ST9suV7mC
         XTUHOCoPCOtYqBRxMsKesNr/BQdcgOOjnHBSF7TMiNolmYX594SpNx8hn1lSqSCPZVke
         vp1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134544; x=1797739344;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31XJqonCRdi43/q0jb/UJf77k3YXbqD760Qs2BeZvm0=;
        b=Vfy3aPGI05FCsgmVVh4l22rY9vRi2FZohmo/0HUN3fd92rQaoI2Ue0NmtRsOXGQjzQ
         bolPvaG/JIfp1RwkTVKCich0fnOolpOkSRN/Ex5eOnbv6Ts9t62dlPfUVksGCML8neNV
         fi4wilhxWfEmzBucXbFErp/Qq8MA0fCS9GuOwnNJ1DCENsNkODMb5Vpxjj96Q9MQCH9n
         y0lOf0WLsTS2JT7jK7zCgJYPNrlXNajd8nKUputpvndy7kyttUFVnFkhB+bqJvGnIniA
         BAUQvB76YDcy36ayESKMJmIAo/TjrNAwfe1IZkidSzzwulOkP8cuDiYzSGZFuZr/G/BS
         nE3g==
X-Forwarded-Encrypted: i=1; AL+hErGK7Yy/TN0vUrSjkYBK2EjZhsyH77SppW8+Hy16wUWcQ8yQRExoO6GpVyEPEW1lKi/Ki4eqrpdNckC4hFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1zJFXkTDkvujP/4qauvprjKNGtqMqtVaeS8YjjQ112tKbMQmW
	9iG7nKqbVb5qhzLw1vAs8tZ8nvJ6Znesrk5tH4cSVycrWEKu/UAYTE6gY+omIcYs/P/sEhxRcDx
	m+hD+VM5S6Q==
X-Received: from qvbv9-n1.prod.google.com ([2002:a05:6214:85c9:10b0:921:9b00:e9d7])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4688:b0:923:cd59:665
 with SMTP id 6a1803df08f44-923fc1a5577mr45703526d6.50.1797134544286; Sat, 12
 Dec 2026 20:02:24 -0800 (PST)
Date: Sat, 12 Dec 2026 23:02:23 -0500
In-Reply-To: <20261210010619.2951903-1-namangulati@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210010619.2951903-1-namangulati@google.com>
Message-ID: <willemb.287ec29690adc@google.com>
Subject: Re: [PATCH net] veth: check NETIF_F_GRO in dev->features instead of wanted_features
From: Willem de Bruijn <willemb@google.com>
To: Naman Gulati <namangulati@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Naman Gulati <namangulati@google.com>, 
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
Content-Type: text/plain; charset="utf-8"

Naman Gulati wrote:
> veth_gro_requested() checks dev->wanted_features & NETIF_F_GRO instead
> of dev->features & NETIF_F_GRO. It originally inspected wanted_features
> in commit d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> because attaching an XDP program used to force NETIF_F_GRO into
> dev->features. Commit d7db7775ea2e ("net: veth: do not manipulate GRO
> when using XDP") removed that manipulation, and per the documentation
> dev->wanted_features should never be referenced in drivers.
> 
> When userspace enables NETIF_F_GRO via ethtool on an IFF_UP veth device,
> ethtool sets NETIF_F_GRO in dev->wanted_features before calling
> __netdev_update_features() and leaves it set even if ndo_set_features
> fails and the napi was never enabled, yet still causing
> veth_gro_requested() to return true.

This part is correct: the user requested the feature, so it should stay
in wanted_features.

This driver has a weird history of (ab)using wanted_features to learn
whether the feature was set or arrived at with XDP.
 
> Subsequent paths that use veth_gro_requested() to infer whether GRO NAPI
> is active then operate on uninitialized or deleted NAPI state:

This is the issue, and indeed renaming to veth_gro_enabled() and testing
dev->features is correct.

> - veth_close() calls veth_napi_del() -> napi_disable(&rq->xdp_napi) on
>   a NAPI instance that was never enabled. On error rollback,
>   netif_napi_del() leaves NAPI_STATE_SCHED | NAPI_STATE_NPSVC set, so
>   napi_disable_locked() loops forever in usleep_range() while holding
>   rtnl_lock() and netdev_lock().
> 
> - veth_enable_xdp() sees napi_already_on == true, skips NAPI setup, and
>   publishes an uninitialized rq->napi pointer.
> 
> - veth_disable_xdp(), veth_enable_range_safe(),
>   veth_disable_range_safe(), and veth_set_xdp_features() similarly
>   become inconsistent with the active NAPI state.
> 
> Check dev->features & NETIF_F_GRO instead and rename
> veth_gro_requested() to veth_gro_enabled() for clarity.
> 
> To properly guard the code against future bugs, will attempt a broader
> follow-up cleanup on net-next in veth to not infer napi registration by
> NETIF_F_GRO alone.

How much broader a change is needed?

Can it just use

while running: rtnl_dereference(rq->napi)

to enable: priv->_xdp_prog || veth_gro_enabled(dev) 

(also, move such statements below the ---)

> Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GAE@google.com/
> Signed-off-by: Naman Gulati <namangulati@google.com>
> ---
>  drivers/net/veth.c | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index faa837acea7b7..5e6260e66fda6 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -1124,9 +1124,9 @@ static void veth_napi_del(struct net_device *dev)
>  	veth_napi_del_range(dev, 0, dev->real_num_rx_queues);
>  }
>  
> -static bool veth_gro_requested(const struct net_device *dev)
> +static bool veth_gro_enabled(const struct net_device *dev)
>  {
> -	return !!(dev->wanted_features & NETIF_F_GRO);
> +	return !!(dev->features & NETIF_F_GRO);

nit: the double negation is not needed

>  }
>  
>  static int veth_enable_xdp_range(struct net_device *dev, int start, int end,
> @@ -1190,7 +1190,7 @@ static void veth_disable_xdp_range(struct net_device *dev, int start, int end,
>  
>  static int veth_enable_xdp(struct net_device *dev)
>  {
> -	bool napi_already_on = veth_gro_requested(dev) && (dev->flags & IFF_UP);
> +	bool napi_already_on = veth_gro_enabled(dev) && (dev->flags & IFF_UP);
>  	struct veth_priv *priv = netdev_priv(dev);
>  	int err, i;
>  
> @@ -1224,7 +1224,7 @@ static void veth_disable_xdp(struct net_device *dev)
>  	for (i = 0; i < dev->real_num_rx_queues; i++)
>  		rcu_assign_pointer(priv->rq[i].xdp_prog, NULL);
>  
> -	if (!netif_running(dev) || !veth_gro_requested(dev))
> +	if (!netif_running(dev) || !veth_gro_enabled(dev))
>  		veth_napi_del(dev);
>  
>  	veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
> @@ -1268,7 +1268,7 @@ static void veth_disable_range_safe(struct net_device *dev, int start, int end)
>  	if (priv->_xdp_prog) {
>  		veth_napi_del_range(dev, start, end);
>  		veth_disable_xdp_range(dev, start, end, false);
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		veth_napi_del_range(dev, start, end);
>  	}
>  }
> @@ -1295,7 +1295,7 @@ static int veth_enable_range_safe(struct net_device *dev, int start, int end)
>  			veth_disable_xdp_range(dev, start, end, true);
>  			return err;
>  		}
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		return veth_napi_enable_range(dev, start, end);
>  	}
>  	return 0;
> @@ -1313,7 +1313,7 @@ static void veth_set_xdp_features(struct net_device *dev)
>  				     NETDEV_XDP_ACT_REDIRECT |
>  				     NETDEV_XDP_ACT_RX_SG;
>  
> -		if (priv_peer->_xdp_prog || veth_gro_requested(peer))
> +		if (priv_peer->_xdp_prog || veth_gro_enabled(peer))
>  			val |= NETDEV_XDP_ACT_NDO_XMIT |
>  			       NETDEV_XDP_ACT_NDO_XMIT_SG;
>  		xdp_set_features_flag(dev, val);
> @@ -1416,7 +1416,7 @@ static int veth_open(struct net_device *dev)
>  		err = veth_enable_xdp(dev);
>  		if (err)
>  			return err;
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		err = veth_napi_enable(dev);
>  		if (err)
>  			return err;
> @@ -1444,7 +1444,7 @@ static int veth_close(struct net_device *dev)
>  
>  	if (priv->_xdp_prog)
>  		veth_disable_xdp(dev);
> -	else if (veth_gro_requested(dev))
> +	else if (veth_gro_enabled(dev))
>  		veth_napi_del(dev);
>  
>  	return 0;
> @@ -1644,7 +1644,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>  
>  	if (old_prog) {
>  		if (!prog) {
> -			if (peer && !veth_gro_requested(dev))
> +			if (peer && !veth_gro_enabled(dev))
>  				xdp_features_clear_redirect_target(peer);
>  
>  			if (dev->flags & IFF_UP)
> 
> base-commit: 39938b43216c6b673630304413616042d6cced3f
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 


