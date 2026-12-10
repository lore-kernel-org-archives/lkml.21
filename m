Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900640;
	b=Km5FWdkgp0ub3iZQDGYfGOap+uF6myU2892fVvOm9LaKHZ1bMWkZjCrXlneHXrnriH7G
	 Fqr89Iq39KTpiB0oFrm6qE9gUXPKysYLoRddf6BYqDS12xMbFo1fV40/b/RZ58USDJFPU
	 RV+PLSNvv2SCGhE15KRb3/xxTMYE6QdO/HaDiNZMAJ/2kBwJ3dDLZG6QCeJe3f6t1+jJt
	 XGTbySb88FajcksRPchkwyWnFYFMy4XAf1GjiaahT+njyLhGQKcKhigcBdsVVJEhEGkjJ
	 CP17JosL+i7WS7CdpyIl29tKJESegIV0/MafjVjEZeby5D+pQF9L76Mkm0mEA7En1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900640;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=SkIHZKwGRVOBnv6YKj79H4Cme6LnCzJPyDwYa3bVy2c=;
	b=gyZg3/6h+4bkzj//JWq2zaIVlOAa+UFav7WYslPmll5OACt19A8hxG/WtFo9Nelj+xS4
	 CfoWVQYmw/pgYP8txkWx4TzJGFU1lZ/05xl4v4odi1mRyUaBPZ4lTRv6z14JNkF5irtFa
	 Kvv4bg1oorI9UAEkaUmpiYFuYG+BehdjYDAZL3kDxYP0pnrhQICs/RNozWC4bOPhhatO1
	 SaqCbWT6tgpg0AozhfXbAsPE8G5SwmmLo+ArM+ybP8920jKhmZa64umkofYxZysgNHMnu
	 EjMJY/DuOQ7ViWesH3uXenbwywErjn29HLnvbAZM6d22kom9gdcNIsapksP/jspjXpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=D9D1g8lR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D5j2djbK;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0242F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0242F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=D9D1g8lR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D5j2djbK
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 34F70140026A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:03:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Thu, 10 Dec 2026 06:03:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796900637;
	 x=1796987037; bh=SkIHZKwGRVOBnv6YKj79H4Cme6LnCzJPyDwYa3bVy2c=; b=
	D9D1g8lRsUvu+oa1WeMF1P7o1idKTYH6B1JYn7LvNJ5IKkzem8Xi9lS2vhqcM7Mm
	5m9q42vJhw3AIZk67ZiqvPf8YXOft9ix+lXQTOtQZdULG+apbeCP+NBnHgVoCpcs
	f3LKkxmD3Y3xXoK6ZvDR74xcLXy6UEfBUTVsYyAha0m7T8yVkbISaSPUhCQvExl3
	Yg+VR+Gb+ivVm4Z2W0fbU/c5gahXRHz4J6kSDBV2kw27qSGftjGbra4awph9x0Yl
	o0N3zb3GyEqQsMos7qUBrraTT9fH44vlLAR7szptQ2y935DNAtB38qsg3T4YfsTT
	wRCWwgEspanvAQFmVSrMHQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796900637; x=
	1796987037; bh=SkIHZKwGRVOBnv6YKj79H4Cme6LnCzJPyDwYa3bVy2c=; b=D
	5j2djbKq0llNA+T1yUXOrzdjLpxm3nbY6CWmVQPzDahUwgBhqKVgEfsgLCkEuDGm
	SAuattgBXxAUFQPcwe7WEqmFXMV6OmH+vk6hYbbSFqzYO8Hh28KblbDqH1GcgVZ+
	iWlqovFYBFyWmFxUmSBU8FZ/eE/M4JsBj+DmA6r1DRQ4a7JDG4ASqfQODhuq+L11
	3TP5CHfeAa2Z8pHmeGUODWDdkq5cgvzoC7/0XXUIfF8Kq8XNx93FZTGXrWqypfie
	U8DuMK+7J8mDWd1bYPPF/PtMntCJjSrH+TqZOxBeJOSckItEMbgC9M2tIr+J32Xc
	Gb8pZxyWRxcB8BtvJxZmQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796900637; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:PlW73D49Nn6WFHzA1N69uXnsqO9e0MJqYadigWPvy07DXkx
	VpSe+rTJM9sFwzN7v3OH3EyO1pS6pLjzT5TTWPI+ofLjbU+mnY9hLnGfoAiOE5LI
	VrxBmRn2Ks7jDoj0F/31pY9CEKxon1hOT5uNTcb+2YWqhWDS2Id8UvwXtnB6jnRF
	LOVBUmCAVBSIzxQCeBPKe4139j1KdCxzZ8VB4932ph32gTa/1+Y+qwAUFyOk8ZWV
	p1iM01Kfo8ZjhQdDp/48kpQaxAOgwXkQJvgCVcp+lDt/A2JjcXjkX854hHc+lgOT
	nWeQx3FY3IL2JKNAFQLYaJvCt2X2P//TUpTWqLQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:0ewhgWlsDT8h+jUasw8mHnXQHmQQRSOX4TFLaRfG94E=:SkIHZKwGRVOBnv6YKj79H4Cme6LnCzJPyDwYa3bVy2c=;
X-ME-Sender: <xms:G4caa8IgcSTGp7Cu7EC0C7fyts2gEj8t1B6GXEfdSzIOopSvoPSyhQ>
    <xme:G4caa0jXtQDDa3a_o4PnDlXfCCP5vvNqbpc2_Xc9UCJeBUPtiReHL6YZKtuJcOxv7
    4V21hTOy-ifJP7sPqatFql-rQR7IlDjtQOhEPAQP000P7CV-Lf8b3Vd>
X-ME-Received: <xmr:G4caa-6x-73EOuauulgIORhGQEntKoYjPWJuA2qFewpMeKfIG74fcSr_y7mhUv4N6_k8aGqFixD54Y5_MnJaPv58>
X-ME-Proxy-Cause: dmFkZTEzP/lxnUroKggO8VcH2GF/UfoHWeY+symu1cv7D/uW31zqMTEtWC+2Dfxl2Dh8hw
    SVjYyPsHPPNljxKjQ5YWHujCXO91LhS27+X6A7VDDIyD/ftbttY5AZGGjBSVOB97Nkmrxh
    NCWW84K7qDrcCcCd5vbnptZmKBjO4qGDn+aQis2yft43vdRNmqWrla6PedqCvD33M5dzYk
    clwt4GZ9f77pV5bgfjgOH5tY2fPev62bx+YzXh/sJ9Tw0GNCKcq34VYI1Rh+pn7T4Ld9Xp
    ByHiir1YJSf29K38jxOAoFyFXYpQt7LpB3RJvpZDsAgIQLTDR3hBlhFdZFgZjdOh8WLytk
    nUobR74AITJmw+Z18fIUzdYRWRp+i3qb0Zw+97oNuQOQIsZ3ynkPNB2RoR+F+QRVjEMw8D
    OMJp5U98/QEgQhyyN06QsMzOxBirvyNB1hf3FvoANcLYVD0e393FjeW1jDdj4toaqihOZ+
    vCpviNd4cJWv+3h39nhDIGbkf5e9sXQMMvgELOmGrfeT36k6g97P6Tle3pzTZ0W6NAMkyD
    vDh4dMZJr8Ovedpq/p8LnJbg0V30q/YV63ztA2TeiX3RGfssGbyhJ+H9rtkMydPkaLYFlj
    3iYtp/0T5Gy8L7mooejVa8RqqMg/72xJ7QWntx4x4ZjHHIMkDlxAwioRIaWQ
X-ME-Proxy: <xmx:G4caaxPIzGLggf79o8Hp9-cB1Oxb5QFEKX7x3EcFWP0c9npiAvkeag>
    <xmx:G4caa1erR0KFEtcbAmxika15_hG2uTv_1jU6uHtefdGAh2ruNUksTg>
    <xmx:G4caa019t0bSxbN2-0a88XCD8fxno4rcQhttjGGtpbUDhPnMjU_ydA>
    <xmx:G4caa9MxoeOZyLpTYqqjJ0eVY35PHllmziC5SoZr5qFKWbBetLjgXg>
    <xmx:HYcaazJXZYB8D3CVH3mczT7aubnEkQ8Riy-V1KGEYK4dfyAzZLr931oi>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:03:49 -0500 (EST)
Date: Thu, 10 Dec 2026 20:03:47 +0900 (JST)
Message-Id: <20261210.200347.1024745166724936352.tomo@flapping.org>
To: aliceryhl@google.com
Cc: engineer.jjhama@gmail.com, fujita.tomonori@gmail.com,
 tmgross@umich.edu, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 acourbot@nvidia.com, work@onurozkan.dev, andrew@lunn.ch,
 hkallweit1@gmail.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6 1/2] rust: net: phy: make &mut Device mean
 exclusive access
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <CAH5fLghhLL_gx64-G6gO5zD3Cr6KomMucS1KMO1NZ8kMA-NiPw@mail.gmail.com>
References: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com>
	<20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
	<CAH5fLghhLL_gx64-G6gO5zD3Cr6KomMucS1KMO1NZ8kMA-NiPw@mail.gmail.com>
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

On Thu, 10 Dec 2026 11:43:54 +0100
Alice Ryhl <aliceryhl@google.com> wrote:

> Unfortunately we can't make use of &mut to C structs because the user
> could call mem::swap() on it.

Thanks for pointing this out. This is an existing problem. Most of the
callbacks in the Driver trait already take a &mut Device.

In practice, there is no API to get a second Device, so a driver
cannot call mem::swap() on it today.

A few more changes are needed after this series (the MDIO bus lock and
match_phy_device()), so I'll fix this together with them.
