Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508831;
	b=MmcpRMXr/CquKmVSvr+aLCbxfQHVGk9AXOEejkxSMDy1f7AxCoOX/eVJ8NfdoZDCISnp
	 p83Q4+zzh681eXgz8GmD3DXklWckk54kSjTf88wD6d8bqFGfwg7sSIaXrIKlA+mx2T8YG
	 SHzMiyX3FXXp2yT0ayx3jsFmTka/TZ1ogBAtwTiyV5vTpGtzKNR3FvNM5S/WyAx0jR63B
	 IR9W+hipEACQDybe6SilaEzbgYPKDkeQIg9H+SJwVZf36HsgmX52FUah5rSfxXOHxkgLX
	 Seb0CGCicY0FPOCYiX98kfwc4+59BCYRkZPUWvnAKE+GZOp0fP94v7Cp6iZqfL5rzpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508831;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=OfeqAWCAAbSTf7GXpQLSYaV2lEkxjWxzVzDlMwsqCJw=;
	b=Z28jFVEkCdOzu70L9qO7Vg+AFgMZa7sqF5V06reH0g/paMFZbb3VzM58O+C28KRbandq
	 Q+tz+4u14576q+ETKtFFEBHMyW5ZyX71cLoMguJ7hFqzym61hYNSaDyDfbncttPRulz4R
	 v6ZA+6wD4hWsg5alYTv0ABWvKcXWNSYTLMM9ljPCO5ZaBFInrQjlrGUm8J+SZX+A1h6RM
	 6Bt6fvXbbn4nDFo8C7JJ1LDmw/dwlG2CGkons5N72wccx8hUPal0AtBo5iSaSEUJ98ULK
	 sxxtmIf5WJjIvawraI/wZ+MjKPwiQqwLkPR5OQwoyEmQpGXIx6NjL25WXIYlpVEsMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=HLGMU6BB;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90909606A31D;
	Thu, 17 Dec 2026 12:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90909606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=HLGMU6BB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=OfeqAWCAAbSTf7GXpQLSYaV2lEkxjWxzVzDlMwsqCJw=; b=HLGMU6BBCI6zMFcDuQXmp13lSh
	MgWcrNrpXG833uK4urYco5kBYGHitzy19kW0gcMsPTeELia2euUBKm16pPYs5kFdDoCKve3A0Pq3U
	qALtbbUh77M2SYkBaRMhcu2z1FdJuGipvezFwIrbcXdg9+IjnrOopo4IzMP8GDL68/CPXroOQCIEa
	wHv9kGs7aHPAhXXbRTRLNrON8BNaezxkKKewVpYNDkk708x5jLeHJlyu84/Ze6N/zZVm+Q2b60e+I
	RJpQxWkI6yJfIyzhrxBDT5t9rtg6XoSCfFayo9aRtvHMq5bq49nMKrKxzCz1lR5D2TFYj8OxV16M1
	WViOum8Q==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Conor Dooley <conor@kernel.org>, Arthur Saylor <me@asailor.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, shawn.lin@rock-chips.com,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Date: Thu, 17 Dec 2026 13:00:03 +0100
Message-ID: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
In-Reply-To:
 <010001a2825a9be3-8760b29f-adc1-418d-9ef7-7b4785cb38da-000000@email.amazonses.com>
References:
 <010001a2825a9be3-8760b29f-adc1-418d-9ef7-7b4785cb38da-000000@email.amazonses.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Donnerstag, 17. Dezember 2026, 05:55:05 Mitteleurop=C3=A4ische Normalzei=
t schrieb Arthur Saylor:
> On Wed, Dec 16, 2026 at 07:05:01PM +0000, Conor Dooley wrote:
> > Where does "NLnet" come from?
>=20
> Hi Conor,
>=20
> I took "NLnet" from the board's existing firmware sources. The 2023
> XiGuaPi V3 announcement [1] describes it as a DIY board and links to
> the 6ang996/lede repository. The post is in Chinese, but the device
> definition [2] lists the vendor and model separately:
>=20
>     DEVICE_VENDOR :=3D NLnet
>     DEVICE_MODEL :=3D XiGuaPi
>=20
> The V3 DTS sets the model to "NLnet XiGuaPi Board V3" [3] and includes
> rk3568-xgp.dts, which already uses "nlnet,xgp" [4]. Both iStoreOS [5]
> and ImmortalWrt [6] also use "NLnet" for this board.
>=20
> I couldn't verify a connection between this board and the company
> you mentioned.

vendor devicetrees often just copy existing ones, without adapting
correctly - especially as finer dt details are often overlooked.

=46or this reason we sometimes also end up with "rockchip,$boardname"
as compatible.

I _think_ this could also be one of these cases, where just an existing
thing was copied.


Heiko


