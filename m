Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054111;
	b=qo7cBWfcHPGmaUR6T1M0R7Y/QIjQT1jQyD3qsOUJ/oPaETnctiSYgtIMTpGWDIQnhIkw
	 2SBCUAENO5l3/LJd1mXGcZUosxhhpjs2Yjxo/Mpvc71lS7skxh8xZ15Q14FkxQghFVewc
	 GWL84Gh2vhwhy5RqMBN3I1H4hM6WvWcVOWM/ViSAsaDq4VmmquZ8Asnp8rKhsZnJ85N1T
	 vJTl+HqeDVcHDIq2BzueiYd79/8t9X0/5lrgR7+pHeBZs1+jNRQcSnXlIRL6rjGYVVupu
	 3yOFCT0D7tDYRL4t8PGeVREJ3Dm8Tk8fDIjTGDIGvgfuLY0FcxsHwDOpu/2GpB3SCeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054111;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=a9uKI485KDvGY+noptE3CLRCJPd5RmXVFdf/v5gkzq8=;
	b=zN6SV3/FDXE44qTUKHOZbkOoZtol5sATGJyqIcdXrNTttmrjwWJmx5zYBJhoC0G/PDmV
	 osIIOHVWCDJnO4z0L7erwvYfIm5fWaZ0du5HC/MUHLFa0mkTY3bjP3vFjf9gLMZlevcTb
	 4xKg3BbrxT2DcO0fscO4TfR5cajEekXVLhjmVpgUfqDBl1vCKGBPIVgOZpL9YAS5AmyV9
	 TW6Z5Qxa7G4E2RvBqOEjVs+SyPiLNpeJQxRk8SWn0tzJFbNqeHCE1EQR3A2zWs3gv2zoM
	 Go+0i29W9J3RlXXYkI1TTLIm2L2RvxJBDSQXCU9/hIdVyOq9eNHvdJdJKZ82xNgJb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=dGO8yvC2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=w87QzxvB;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E3D606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E3D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=dGO8yvC2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=w87QzxvB
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 2102C140093A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:55:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 30 Nov 2026 10:55:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796054109;
	 x=1796140509; bh=a9uKI485KDvGY+noptE3CLRCJPd5RmXVFdf/v5gkzq8=; b=
	dGO8yvC2+LQ0ZPOAd4/XySVhUtFUZn7Y67AbxIy6KXmchbjHcXWX84rgNmVjPaaZ
	ZPHLnSXymFk2jEC1RHfw9HDjJGLIpoQYXAhXvmKVws1eqd8R9tVX6lvDK1Vg14k9
	HWZFIzW9tq7prqQ28DOPCWb8dW1kiSdp6d7n4WRCFFMazoYrzFosQ04pbsv21xDs
	/CFkxkILiGtj9PQCpwPusQQpEANA/oYP6+HwoxrDtTxAMqaNugYuYVH0qViQ5/Yt
	/ov7AOpYf31NN7eczOPnPewVxSN++84hvofo5To6h8jqZDIxSWbY20LwyxoMQTb+
	scsBLn355CX6lzQvflztGg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796054109; x=
	1796140509; bh=a9uKI485KDvGY+noptE3CLRCJPd5RmXVFdf/v5gkzq8=; b=w
	87QzxvBsHNVIZ0ERWbdWqlSBH/fSLNsTvvM84JpKYi86mhoLusfEjATgfWIA2lvI
	88sPI0OAaII0Tbwghq/CW0tSx7nUMrlbUGAFEFqmc+b62qDcFODk2/zgpg/FiyFd
	Fr08G0NwpERp9ZPAQD21bLznrM61hISJSF4qgHq7AqJwx4V7RyVVfINzJXwQwo82
	E1p0aVinv0oEP9/4gR2BFlTfO6DygoqcLWxQGa4Hro/c/5zBOP0dHLawI82OieZM
	/HqXRY8M2mmerNHAWi3uH+Yf8IzrYAAGHe7JQrvXhoUKpP7t8KgTjMefvKyuyMvU
	Aw+QJ3NvDRvj+1tAQ++eg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796054109; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:Vh8J+/ICwIXG8Lm+m8rWb/+hTVtlz/LDVoDVYF9SDab/t3J
	Q2w3MxpoE8S8Qp12etTqFzKibXQgSkIBy3QNs3YBcAS4bUE6+TVLVCjicxWqFcvD
	lxcCOkN5NDsMTcIiQMoMV8bVVrY67Ph3XBtMUzJE7C3Yo4Xo/pSjYBtvBw+xrP2o
	KDJGp+JA6Tkdqjo9pKNAZeoXT7vcpJRYjbB+uVAGl0UmxPqOOEzl0g80CsZsN6Rt
	asz27JN+XvPwNPNCNBxaio0wjOas3pBQDTIQo9CJ8ZfE1sxmIJX1raf30S72mYbO
	40pE6nI6BhC6LvTxDn8qtEkmBQvIBuqGYrfJS2g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Pa4VMr+1qXDU6aA/M2dxKEiyAB9lTPqx6kFl52p1WiQ=:U1xNMIAB2UY0LbHwtl0Mx87x0mI81upA5fuop/OiSro=;
X-ME-Sender: <xms:XJwNa3mlSnzxbiwP9A9w9Xak2yMutE7M41MjLapbz-0uSKa6nRgW2A>
    <xme:XJwNa2v942x037aW0YhoVIw0_6xAbxVKuOqB8lrGrugLzZtNdpwIbjOtvk2pNYoKm
    d5V0c1_VGDjKFZL5tGD_L9z-MqzDFqhxmuSGpwAvTStpnEa6s9zgftY>
X-ME-Received: <xmr:XJwNa6ojMGv1CHY3A_D_TKKwxDiKq4wmSGa1neNSkcPAmq1j_sYRR5u4cx8xD5vg0ucvNDBWy8AU-VVx5BripZyy6R_tmBM>
X-ME-Proxy-Cause: dmFkZTGEOqfJhgWrh3tzu8TlYotNP1MC3Vs7zJlfxcE78d0NcrG+D+Zhcka27eFTYZc/xO
    lhuu26hNMk1qcHOjrhZEYc2nilsim7rQpQTPo7OqsIA06lrWQdbpPqrkBExYM3pkKzSEoI
    BrrdHFPlFWglelxiuNhSgWwHxTcqhOp5oZDjRmvAuuiGAh0/DXDPKuQQPh0S77tj6oz3j2
    tzbmDG/SgEn7zrZ0G8lVPDak1fHz43R/aaDOVbkvual0gbNDXhl3EQt0fMPy8B9NsXaInB
    pSGfHWg3sGE5bX+mvoDDOQo9hUYrxOhg/3Rg+WprAPuMIrT+xQ0Gae0lm1Pvy4ov0ujGMC
    8D/KStBhC5ITczvwQaYj+yt0s0tXkykq9zOqNjCzeuXAeGujBniBWRw+uArzszhtZk/iGZ
    FXWZI9Ch5dnUXRtoWAFEjac0+zsocSa7kcyNwiHIZ35UBXQUFcfWthofSxSvcWwQm1s5q0
    ETF0AG1Ox/KfZ9rbJlicCJK8rnzqcsC/UYxjZJpnJcs7Bw6qlzFO65AqSACfOZ05ghYprx
    9JS7xzJXoRrOGuzj5m2CylKTXFvQJOp4U/GyZovtH4kqkcXKjsfCC5bTPmkX+DKWu1tgtn
    jXc7vTxKyKC/L3sYB7HSwAW9wGOWbeZ5GW7wFokTs2XudbF+Hc6gNyu+iUmg
X-ME-Proxy: <xmx:XJwNa0dWc-3fvdInMnDhQDJ9APOW0DclvSKNSLO5c0UOciYNNXc1cQ>
    <xmx:XJwNa6m_ZJ0HLtXV0zEpsRs5i0Z3pY4so42_6gNZae4iiDi9JeG_PQ>
    <xmx:XJwNazaukfiKsUhl3YFrT-DiKLuZfV5MlXXWeaJ4QN4afpMORcqNCQ>
    <xmx:XJwNa35H3mzAf4g5zJa9oEvRC0bI_hvkqOQwTrAL93oHFoCk7cQ9pA>
    <xmx:XZwNax5iocO2GpRg-V4FnJ_1urMiXT_qmWKYJlPceuRkpe9LY3ZFoPqz>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 10:55:07 -0500 (EST)
Date: Mon, 30 Nov 2026 16:55:06 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Cc: paul@pbarker.dev, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, upstream+netdev@sigma-star.at
Subject: Re: [PATCH] net: ravb: Honor the promsicuous mode state on device
 re-init
Message-ID: <20261130155506.GA3157946@ragnatech.se>
References: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at>

Hi David,

Thanks for your patch.

On 2026-11-30 08:28:55 +0100, David Oberhollenzer wrote:
> When the device is initialized via ravb_emac_init, called from
> the ndo_open implementation, the ECMR register is initialized
> with a configuration that has the promiscuous mode bit cleared.
> 
> While this may be desireable for the default case, this device
> (re-)initialization is also performed e.g. when changing the MTU
> on a running device. An interface that has been set into
> promiscuous mode (e.g because it has previously been attached to a
> bridge), now silently drops out of promiscuous mode, but with the
> IFF_PROMISC flag still set (leaving the bridge to no longer forward
> frames correctly).
> 
> Make sure we honor the state of the IFF_PROMISC flag from the netdev
> when initializing the ECMR.
> 
> Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
> ---
>  drivers/net/ethernet/renesas/ravb_main.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
> index 641ad4054df4..d57230492e04 100644
> --- a/drivers/net/ethernet/renesas/ravb_main.c
> +++ b/drivers/net/ethernet/renesas/ravb_main.c
> @@ -533,6 +533,7 @@ static void ravb_emac_init_gbeth(struct net_device *ndev)
>  
>  	/* EMAC Mode: PAUSE prohibition; Duplex; TX; RX; CRC Pass Through */
>  	ravb_write(ndev, ECMR_ZPF | ((priv->duplex > 0) ? ECMR_DM : 0) |
> +			 (ndev->flags & IFF_PROMISC ? ECMR_PRM : 0) |
>  			 ECMR_TE | ECMR_RE | ECMR_RCPT |
>  			 ECMR_TXF | ECMR_RXF, ECMR);
>  
> @@ -569,6 +570,7 @@ static void ravb_emac_init_rcar(struct net_device *ndev)
>  	/* EMAC Mode: PAUSE prohibition; Duplex; RX Checksum; TX; RX */
>  	ravb_write(ndev, ECMR_ZPF | ECMR_DM |
>  		   (ndev->features & NETIF_F_RXCSUM ? ECMR_RCSC : 0) |
> +		   (ndev->flags & IFF_PROMISC ? ECMR_PRM : 0) |
>  		   ECMR_TE | ECMR_RE, ECMR);

I wonder if it would make more sens to add a call to ravb_set_rx_mode() 
in ravb_emac_init()?

It would align with how the promiscuous mode is preserved when resuming 
from suspend. If it's added there the direct call to ravb_set_rx_mode() 
could even be dropped from ravb_resume() as it already calls ravb_open() 
which in turn call ravb_emac_init().

That way we have a single point for this and don't need to spread code 
in the gbeth and rcar codepaths, something I'm slowly working to join 
back into one.

>  
>  	ravb_set_rate_rcar(ndev);
> -- 
> 2.51.0
> 

-- 
Kind Regards,
Niklas Söderlund
