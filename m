Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353609;
	b=l3xsHIJBouiZI3C5g7Xk7giKX/lA5+6ZVUoK5HXw9X8MEHtgj7ivfllyrbirvWUOJjz2
	 2+n+UGHaOKzma/So/SJwLQ7+ceTXyQj4lgUBhF5TfZI/QsMMguaVemepNCM2ethJJ1WLo
	 MLSsa2QXgZ3jdVOt6NUSD2Q/TWJrBAN0z926IZf1blxLUziNtz/0W8azF2YiuGt9+Zrgz
	 1ilP6sCvVRVbQ1HJ21/rjas/GCMwt/S+sWYt6cLrrPaGcpg8kkSFxthE+mZytOT1DhGOr
	 PP+m80CCiR9ATOAWEgnkj8GB5ckbxO+c9aCJj4R7H+X1VnDgciU//v/kmzUqeIkea1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353609;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding;
	bh=y3lMiXkbggd6R+LKMKuCZxwP16h/0AsOBu66fT7c0DQ=;
	b=B9CIod1/FbGIiBgkEVmLw2tB8u0Lgf3cl2JtoH6E5K6ai1XWVciAKCqHYcLtpLopKBev
	 /3jX84G3TvcU/kL7lIhZiWGTlkMty4L8P6AHmHm13FTkJgOo71FtngCfj0Naw+7mle/mo
	 KeevalR3pejHlUChet2HqbMDsjep+ZSxh2H1j3R6P1cLOfLEKQsxFg6Xm80hAaz3JnVIR
	 Cm3C6d5DApkSfRoW//IJGyjEdmYfLzDo/4WC9LSynp7/dqxK4pYSr4OQ88gtFRUDkeHhY
	 jQNqTUyb4ovwrKC/WvNUFsVBq62QzvTWnkWnhlOEABWH2LXayWyrBVSV1Wm1uWoE/Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=OH7vH9Bc;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18177606A31D;
	Tue, 15 Dec 2026 16:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18177606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=OH7vH9Bc
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id A505582CF8;
	Tue, 15 Dec 2026 17:53:20 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PvgYJCYXRrRE; Tue, 15 Dec 2026 17:53:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797353600; bh=5MpZb4HvY9ZIA/eG8Jt+wfTKVI29PCQnKe2zSv7hIGA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OH7vH9Bc80j732Uk/I8Bz+U9o8GKWTBl+2cvwWuAJ/9litbgrLjscxGYeUXiY0ueA
	 s8pRxRANMEcpwVBNWft1s75/T2izKv1HxmjyvkcwGyWZGkr3HNkQrghnBS9Ch4bV+w
	 yaTvcshwpYyYtYvEtd3E7Vquj9jYoIb/6X0rDFezspiIiQ0ZqsTi3L4ADReXdMEa7X
	 MOSa6va7pKU1YDZ4Owofk4+9oh65mBbc6futtnBQQkVNv91+aPaQhejM3BopEYVQKt
	 Uy88RXA28kFPGcOfW3jM37Nbsdt3Jq93plyAZ8P/+6O8jdHXb9NtcKVSnEi4U76R9g
	 M2eEMypnZuzOg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:53:19 +0000
From: Rustam Adilov <adilov@disroot.org>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Linus Walleij <linusw@kernel.org>, Luiz Angelo Daros de Luca
 <luizluca@gmail.com>, =?UTF-8?Q?Alvin_=C5=A0ipraga?=
 <alvin.sipraga@analog.com>, Vladimir Oltean <olteanv@gmail.com>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Taiga Ogawa <zectaiga@gmail.com>
Subject: Re: [RFC PATCH v2 net-next 1/6] net: dsa: tag_rtl8_4: add support for
 RTL9607C tag variant
In-Reply-To: <7482ab00-16ac-4335-990a-812f0c4cedb9@lunn.ch>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-2-adilov@disroot.org>
 <7482ab00-16ac-4335-990a-812f0c4cedb9@lunn.ch>
Message-ID: <18f875f55868396d0849392ec30c5b47@disroot.org>
X-Sender: adilov@disroot.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
On 2026-12-14 18:13, Andrew Lunn wrote:
> On Sun, Dec 13, 2026 at 10:47:12PM +0500, Rustam Adilov wrote:
>> The RTL9607C family of SoCs have an embedded switch that utilizes
>> the same Realtek CPU Tag protocol 4 with 8 bytes in size but have
>> a bit different of a layout. And that layout is also different for
>> TX versus RX sides and introduces new fields not seen by RTL8_4.
>> 
>> The fields PORT, RX_PORTMASK, PRI, PRI_EN, KEEP, LEARN_DIS, PSEL
>> share the same semantics as in RTL8_4 tag. The REASON is the same
>> 8 bit field at byte 3 but numbering seem to be very different.
>> 
>> Add basic necessities for this cpu tag variant to function.
>> 
>> Tested-by: Taiga Ogawa <zectaiga@gmail.com>
>> Signed-off-by: Rustam Adilov <adilov@disroot.org>
> 
> This has some build problems:
> 
>> +	if (unlikely(proto != RTL8_4_PROTOCOL_RTL9607C)) {
> 
> ../net/dsa/tag_rtl8_4.c:365:31: error: ‘RTL8_4_PROTOCOL_RTL9607C’ undeclared (first use in this function); did you mean ‘RTL8_4_PROTOCOL_RTL8365MB’?

Oh yes... i found about this soon after from sashiko review. Clearly i
shouldn't have blindly trusted myself to spot all build issues without
compile testing it first. I spent some time yesterday trying to make
backporting this patch series work on OpenWrt so i can actually build
instead going back and forth with local files like it was originally.

Sorry about that :/

> 	Andrew

Best,
Rustam
