Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688907;
	b=TGOBPTa+E5wrMoDw0zDSCkuVv25p60jIDC6MofI3b6EG/1QK8fXw34NK58dX/lOpNXYM
	 VF7DoKcpt/Xt3zXb5vVnMPBhrlLC60y8mNpma7yz5EoIAFf/9kmQ6UhJrN2hq1EHZK5u4
	 lHBwRJD7fXZXDutwTUInOp38T2OM/IBLxUlSQFNGl65AsyElsbrltCB5oJ79Ly0BhU1SC
	 G1MxJ6VF+28b85Oap98TH/OjiqtT+RzQRqplDwWIAZgoYrEWWXDZjxapXAS/abx14aypY
	 j6mo6Q0Hzy4aIf2U1YJnipx0v7i/vVUmghTHgLfliEhU0b53epbabS8Kc/qtjuq8zYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=uMTAEKaGuJ0EC9eaLa69ygmZy26pmPa4aLTaS3Pc7H4=;
	b=ET28p36LDBai2OIb5U/0rd6RDrOa3slvXVMUgn9+EqpbsDAJNrVnGl6DrvbwrstBjBuW
	 NkjLfE7MJ1aYI0eDaj2Qf5W3EVTLsi0QUpJVTI3StbSgcmq63mPUPMjyTUN5jG4WnwcJj
	 CNygqg+WbgFj0jrc/m+iE5F9bdgv/7E54Au/+VUhQWHs5dqF7JHC59938Y61hMMlG8fgA
	 h9t/cGuIjtk8nsqbFcGnF59afC1AIwIeIGomR/7m+ChLzP67i0FhWc+EnCni6/2IsPgHp
	 ynVg/ECr0sOBB31NdYhVkEdjtAKfaXUGKk0nnCjTDmyswQBfBY9Tc5F96571uVtQo/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoOUn+ps;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A48B606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A48B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoOUn+ps
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d7544d113so78136761cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796688906; x=1797293706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uMTAEKaGuJ0EC9eaLa69ygmZy26pmPa4aLTaS3Pc7H4=;
        b=NoOUn+psBUZRvfwqU1ISSKK2KLM9N3Qmr7QKxHmRXTflaw6rC0hG+tUDxfD+LCeYvB
         LAytWlq2J9KGZCzZxFNs5w6aEe/PuP95Ug/ZTXKXcJtpQO5Yq8WPbp+vYEhxS6poKYii
         wHXdc58Bxx/sb0aXTeQ0PUHmTf0dfIXjZ5OIsReCh6nEHAWmSOfI3qBqSsMfcBkAfkEx
         gnPZsY0gCU7tqjBkWQ2wCwvL/JY99jfc5Q6XaHig/fQQSn4qfjMbXcsEf3GPLXGzi8Mu
         0Xjg+UcZY5fEVLFDLi1ip46an2BYIL9CSovqIx5u3btNwQH750k1jm6xPhfARHN29nIg
         6kJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688906; x=1797293706;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uMTAEKaGuJ0EC9eaLa69ygmZy26pmPa4aLTaS3Pc7H4=;
        b=zB6VqdMhw4aALCHAmFl0Yxq09s1bak0iLtK4N/uxIXpjsV3Zf2Ne6CJ/CltwC087c9
         jGoagazQhahFCrZlQ6HtPXpNhdEl1ZILzhGKm85yBUJeHjYxpJNDLKL8NUWSvgFJG25v
         b6nd/eiioOPGG67EubAXbmvE8dbRA7RVe+KhGfgTwrY+uwpO7LOEly+wmGk3uqaMnGA2
         gfPOcPtIzJ8n8TOClVBu7cD4YhYifiIiTeLiPbtZsobJso35ocxPkYYat91a9s4CGtKz
         4Dfgs9n2EZypbwYpe6rKLSJsiOgDAH3sW7ZoyVHW+itvlHFdHzYh4td5e8mJgtYSoVJA
         1SBw==
X-Forwarded-Encrypted: i=1; AL+hErFhMkOGnKBuI9kTYnkkx+zX9Qqq7k+DOyR94Z0tkjpyk28k5QOmp/vGl8j9YGn6yT1XU9/qhBVnjENlHaA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lh+D9u0k+THcJs/bhxbkOiptwTQDxsGJJ6zzJRMbNcUmHja9T
	NJ9FqYGOxkt1b/uxhC5fUSKuSs7VNFDMNFKoQ0rIvTRsGKqYJssEGl+/t6PJYNsLcaBg9Bc9Nqp
	7FQLO4gJ9kw==
X-Received: from qvbda13.prod.google.com ([2002:a05:6214:8cd:b0:921:d44d:4ba5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:34c:b0:530:de54:ff67
 with SMTP id d75a77b69052e-55e38d63476mr160670831cf.50.1796688905723; Mon, 07
 Dec 2026 16:15:05 -0800 (PST)
Date: Mon, 07 Dec 2026 19:15:05 -0500
In-Reply-To: <20261130090742.154894-1-18983559317@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130090742.154894-1-18983559317@163.com>
Message-ID: <willemb.a9a9e944c352@google.com>
Subject: Re: [PATCH v1] net: qualcomm: rmnet: set ep->mux_id before relinking
 the endpoint
From: Willem de Bruijn <willemb@google.com>
To: Binbin Deng <18983559317@163.com>, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Binbin Deng <18983559317@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Binbin Deng wrote:
> rmnet_changelink() moves the logical endpoint to its new mux bucket
> with hlist_del_init_rcu() / hlist_add_head_rcu() and only afterwards
> stores ep->mux_id =3D mux_id.
>=20
> rmnet_get_endpoint() scans the target bucket with
> hlist_for_each_entry_rcu() and filters on ep->mux_id =3D=3D mux_id from t=
he
> receive path (rmnet_rx_handler -> __rmnet_map_ingress_handler) without
> rtnl. During the window it observes the endpoint in the new bucket with
> the stale id and returns NULL: frames for both the old and the new
> mux_id are dropped until the store completes, and the plain 1-byte
> store races the lockless load.
>=20
> BUG: KCSAN: data-race in rmnet_changelink / rmnet_get_endpoint
> read to 0xffff88810287c180 of 1 bytes by interrupt on cpu 0:
>  rmnet_get_endpoint+0x3e/0x80
>  __rmnet_map_ingress_handler+0x74/0x370
>  rmnet_rx_handler+0x159/0x200
>  __netif_receive_skb_core+0x2cc/0x1680
>  __netif_receive_skb+0x19/0xa0
> write to 0xffff88810287c180 of 1 bytes by task 81 on cpu 3:
>  rmnet_changelink+0x312/0x3e0
>  rtnl_newlink+0xe27/0x15c0
>  rtnetlink_rcv_msg+0x504/0x630 ...
>=20
> Trigger environment: x86_64 QEMU/KVM guest, -smp 4, kernel built with
> CONFIG_KCSAN=3Dy. rmnet0 over a veth uplink configured with mux_id 1, an
> AF_PACKET sender flooding raw MAP frames that alternate mux_id 1/2,
> and a second CPU flipping `ip link set rmnet0 type rmnet mux_id N`
> between 1 and 2 in a loop.
>=20
> Fix by assigning ep->mux_id before the RCU-visible relink, so the
> endpoint is only ever visible in the new bucket with the matching id.

This considers readers of the new bucket and overlooks readers of the old b=
ucket: moving the plain write before hlist_del_init_rcu() still mutates ep-=
>mux_id while ep is live in the old bucket, preserving both the KCSAN data =
race (now against rmnet_get_endpoint(port, old_mux_id)) and the window wher=
e both old and new mux_id frames drop, while leaving the invalid in-place R=
CU hlist_node re-insertion (hlist_del_init_rcu() + immediate hlist_add_head=
_rcu()) unfixed.

Not sure that there is a clean fix without waiting an RCU grace period.

pw-bot: cr

> Fixes: 23790ef12082 ("net: qualcomm: rmnet: Allow to configure flags for =
existing devices")
> Signed-off-by: Binbin Deng <18983559317@163.com>

Commit misses a target branch (net-next), which caused the usual
patchwork checks to be skipped.

> ---
>  drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers=
/net/ethernet/qualcomm/rmnet/rmnet_config.c
> index bed6f63facf2..0cecc2a80e8a 100644
> --- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
> +++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
> @@ -330,11 +330,11 @@ static int rmnet_changelink(struct net_device *dev,=
 struct nlattr *tb[],
>  				return -EINVAL;
>  			}
> =20
> +			ep->mux_id =3D mux_id;
>  			hlist_del_init_rcu(&ep->hlnode);
>  			hlist_add_head_rcu(&ep->hlnode,
>  					   &port->muxed_ep[mux_id]);
> =20
> -			ep->mux_id =3D mux_id;
>  			priv->mux_id =3D mux_id;
>  		}
>  	}
> --=20
> 2.43.0
>=20


