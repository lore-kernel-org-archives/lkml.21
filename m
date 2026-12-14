Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243692;
	b=3+xt+3INElu2MTGe0Qv2hG4QSQyLNO15lpEPYra07tmgfxMsETiIFvhWSXd4OHgkD/wd
	 IKXj8+VC2ASeXl+/74mtbtS8o9mzKL9DNr0xuaClyT0GVTq3E/WeKqNH2bAbEiWGZBdsi
	 BZ4sjRn7BKelgtKjaeI/j9zydISEfXHx/P+1ZWNJKJAxrryurzAfs9HXivg/sHxB6aiEj
	 5mxSVEXxn2rvX5WizuItBexXI7x+AjxQ7qu/zeEIzH4oiKB96F/fpzqCSz2dIKBd5a67Q
	 JIBa+na+/BBBsC5k4ytEI9U1GZJ3azi6mT6eaK+VT2FjA3wv8M96bM78V9hC4Ndgu/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243692;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=YsRqrPukuCGGtjBOx/idvx9Dylt7HsSd6hRxf5lvLiY=;
	b=HBRoQT15n88MVDDsosziJpSBkc8Ho3NzbANlXp4fEJY5W7n+0OKJ4ykBNUSwh0pN6yTj
	 DZk9GAp5v0HVlYEAtd/ZfVUovS+hPYxrOlJTrfa5mJvIqsi470s61nHZZjHL1YKLibZ0X
	 qL6ubk730bFVoysN4+pCAs7/wV+FGVAkI56e0hEJREbAR+VBBajOjKFJyx9GABz+J3VY7
	 AxAUAoryi3cR7H99hTLYMN+ZgjyniGemybXDJn4XIE9VO/jiKgYauQ5sVPXJ/a9ObQDpc
	 DJxdS3TO63fk5ANMPQX0xs5muLCeuYfaDmpe/eJiYOBxm4Gs3vE6lhs/K1DEOlZiktw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=X842GUKC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l8IRaNGP;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640C3606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=X842GUKC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l8IRaNGP
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 9E7781D000E6
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:21:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 05:21:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797243687;
	 x=1797330087; bh=YsRqrPukuCGGtjBOx/idvx9Dylt7HsSd6hRxf5lvLiY=; b=
	X842GUKCYbT5ClvP5B9whTcqmeQ17yZ0QSFJDy4uHO+pQd/qnnWqBqXmSFyBdZk6
	h180Bbmz4DOgoiF09yGv2YNF2OHPTWiq2kAhEDTz+mgvEhcdCbD8qfRCNqtxc/Dx
	LPcuyOiIPjQp5qR/1ayB4vQj9de4HuT0xAv5w3hHygnW33n+Obc5I1AjXm/7SgvN
	JOdbC7SKrNxScyoaOfVygwx/zG3i7zafbchiW823AJWZCuviJs2GA0uu/D+aC+Ph
	EcbeVOvvv+GG8WaVNGrXlFNX3ayOEw1vfy3q7aRIJNLTuRTROCSyFsrJjgUo+vcg
	PHzIpf0OznUMgUMFvh6/fg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797243687; x=
	1797330087; bh=YsRqrPukuCGGtjBOx/idvx9Dylt7HsSd6hRxf5lvLiY=; b=l
	8IRaNGPoanvAe87s0rYXQseebSS+5gj7b+2KVa5iEXQ05d+hxHBQVf9p5w62ZEKX
	60uQn441yT3xJnUFRTn1cLLNHuTLPOekdp2EyBe118hpZkj/l2xmFqjweoJJW5sN
	GQT9MAXPDDk6ERl7mtcIkAJI1XVfUC3PPuHjEXh0J9FwSkA7py+/B37I4tyaB018
	J0O8tNs0enVew/Fhe38BGxy06QQn4GrIGep87SG0DnpbsQOuvxQD4MUUCg27vQwP
	OU5nYvr4sk20/RE00VC4sP1QAMFtLef2tBQTilS8u2NIW8sYT99jPFAUTBudot4B
	gsE/q1kw8vuQISeep4CiQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797243687; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:WRObBUPCGJxxTC1xUmfkPfTXZXTxTpO5NupzDiAeKjmnSJl
	x1l7LWgLT6X66UgRxLvQJTzLBVkVdYpHCJkJNlECpFosKXkdM+z2YAAV8061JWt/
	yUh7uDp5cU5rCh7RBFz4eIBQL6ctK6390R6srJr0PGKdnExUN5rl5tN2zVrZu4J2
	PplhAT8/JJr+xIF1jfs9OGsBb+AOHtU+6Xt6jMHidp3GxsaKcvd/Eb59s9qyqx/s
	gd/R03rGVXu2yNqJNFUizV+a0l7XVkuDFleNqyTPaIhNhCZ2KGmFA62uxT08Sa+b
	ygunLUWV/lgTe/v+jS8emuVndwQquMrbeor3abw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:V8X+dXR61O3MVMokrWme0DEnm05gmhL7woUXtNuJkEc=:o7HLJLLu/ousST66vdJicaj7eSkL9WwUSGDB9IZ+ty8=;
X-ME-Sender: <xms:JsMfa0YNcxf-BqldwVK1ga_6Mi5oAIVOYNqwEVfMPJiw1NbqogtULg>
    <xme:JsMfa27iaALD99dn6IP_ifiAuBa601ClZN5mkroDLyFAXDa7RUTr_G9uR0MWFNLen
    jc5aoJDFbMgL-MVM7m6Wkd8N-aBf7_3TBy3ON4_tu3PuCtwNqNz1mI6>
X-ME-Received: <xmr:JsMfa1BTI-0mKItPn853iRpOo-7vztKgK-eboD4XpOJvPYs5W_RyOHKpo7XppjmaCBS8pxecKlwXoX6anWkTfogG>
X-ME-Proxy-Cause: dmFkZTEG2RZ4h4E2aylOlxSC7X7Y/B6LBfGZKkp4IH1nuMaP67A/0dTEOGJE5nK0Zr2BoE
    DHs3oyMbqd5PCjRbQ+DCHORlrLkgONlt7wDT52OcIHlsX5dO9N13WYcrK6C0SkSMqvcPXn
    OBFuUo8DWw06EDsJkQCH8ywD+PY97g5zbiXJ9Vrpmvps6uvsIS72StnlccPUF9OKfxdxU/
    vNoZJZnZGdJwsJF6HPsrv6mMQOZIAUy4+yhOpewOoQK/E4Sx8ASYccM8oRRekMsgRYVRi2
    unSm/ndudOw4xr0QqnRf4ONq8kUsGFuIDeVFY/vMq8rc0/NF5zxs9780Lb3axRJHlIC6gJ
    +mp9iVxGKJyeFjucYIkE/M0C3wcS+JVCPpMJF/eTjchFLVatpV8cdREhrAo09bkLb+XKtJ
    rKdlh5J95a9UrrLR9cJA8DcmRGyZJ/ZHC9GBfTlo6TUEhE0dfqgmYs8aJgYhTbrhUM1/m+
    fgOmVUr7DC37okH4CxD7hf0LLu931j0+amE0KLjtcNkpakfuLt5hsjeu98Y1tOUEFRizRC
    nxZDa6zyeJ4lXu/OeER5yh0Dz3iguXXAMpBPS5Hw1cr5rBHHExclrv63gKrKy5YolUiHs3
    +8bSqf8StKMSp2Z09vKDk7/V61ugu2Oj1nPZ8o4OngTAZ+AKet6k+wzVf6oQ
X-ME-Proxy: <xmx:JsMfa8tiVTJqHm_tEpdvNQf4OeUCcnlqeDQkwEBTd-RMO5WNG-UfMQ>
    <xmx:JsMfa6tT7z_Z1KLFIN4u6LJLgvo-BcRF-JEBgPL1gb7UyR1c1T9TMw>
    <xmx:JsMfawqV2eYE7Mo25oiX7QRTN9Fa0l4IM0fJbQ6U_xjRbqYgMKOy4g>
    <xmx:JsMfa2NbfrzfqCwCghlpb_6bmSD5pFh1u2k1FgnV2qzJ2R6a7p9vvA>
    <xmx:J8Mfa8PLT4s0221xMvcZqi8OMXGbBNieNWxa3PpLF5Tnnd-pUCmfYYC3>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 05:21:20 -0500 (EST)
Date: Mon, 14 Dec 2026 19:21:17 +0900 (JST)
Message-Id: <20261214.192117.1730205677385230272.tomo@flapping.org>
To: netdev-bot+sashiko@kernel.org
Cc: engineer.jjhama@gmail.com, fujita.tomonori@gmail.com,
 tmgross@umich.edu, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, dakr@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6 1/2] rust: net: phy: make &mut Device mean
 exclusive access
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <179723377676.3136.5016019510360969982@kernel.org>
References: <20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
	<179723377676.3136.5016019510360969982@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 07:36:16 +0000
netdev-bot+sashiko@kernel.org wrote:

> [Severity: High]
> Does soft_reset_callback() still give out a &mut Device on paths that
> lack the exclusive access from_raw_mut() requires?
> 
> The SAFETY comment says the phy_mii_ioctl() path is outside the
> guarantee. Even so, from_raw_mut() is called unconditionally, and its
> precondition says "the caller must have the exclusive access that
> [Device] describes".

We agreed on v3 to treat the phy_mii_ioctl() path as an exception:
https://lore.kernel.org/r/bfd7a44f-2bba-4aee-9758-1dd88f94566f@lunn.ch

> The other part of the justification is that an unlocked phy_init_hw()
> call comes from "a MAC driver that then ensures exclusive access". Does
> that hold for in-tree callers? bcmgenet_irq_task() runs from a work item
> while the PHY state machine is active:
> 
> drivers/net/ethernet/broadcom/genet/bcmgenet.c:bcmgenet_irq_task() {
>     ...
> 	if (status & UMAC_IRQ_PHY_DET_R &&
> 	    priv->dev->phydev->autoneg != AUTONEG_ENABLE) {
> 		phy_init_hw(priv->dev->phydev);
> 		genphy_config_aneg(priv->dev->phydev);
> 	}
>     ...
> }
> 
> tc35815_restart() does the same from tc35815_restart_work.

This is an existing race, like the phy_mii_ioctl() path. I think it is
reasonable for this series to treat it as an exception too.
