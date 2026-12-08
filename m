Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709341;
	b=hFsE25UQNQWLOo7zID9ev0zMdnT82bNeKdts31iaFbPUbZasL6AnukwwM9cKAIPMAC4u
	 HJcV0/49AZp8Fyt5hqddsEVgsaBNerC13xK+rpcBNKGLg3QX6r7rp2sbgnJ4TM/DjcI0n
	 d745M4Ta3H/5F3BBaFpbyyP+cc2cwrnU8zRMNmXJNkgKQSCczY92zII79QMAQsYaDZhfs
	 fWKVeDu21ScwneVp6TZoagOkAtxQyMTWS5YlWjkeXVn7SJFeMCw4LIikPvQ6gFtVob+4A
	 Zi1q+eJiUqWMbK3uaQBS2x2/73oa0/Imc0/y7IYSoIotCr/nUqHFLiuO86t2sVg56VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709341;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5kHN3Cf9F1ij6ZzoGve19+JxYrOBVPRuUaZkShQcGkE=;
	b=5i8QyelcTV9uCmE+CjWpVQ12qmEnX8goPtIarwnTQ6mOXNhNRO3cdSA6gL0Gfp0savq4
	 i15hSBTS8ydgIqUjESQXrRBjjGUgIoHxh7Al8kuIEVesw41Cq000B5r/N568k1gaNvjbW
	 czXk2oUPHCrgG20F6C2JKOrQuM+J0GyK24gooVFUo4YiQMNU6OCJgPC1KtHJ5tDPFd1k4
	 u19RD3QCQQsebQTgR0kbdQHS4MxxKQRdWU4IZQ3r2sGNTlqdbbFkTV/IcO8SS3vuM2YuQ
	 OK8twoCDAeNqf74RuY2Vn0aeeJrYgQaH3Ktk1WV2HeTmNzMptKn346zWQHdNfB8bDuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=RuZY4uRS;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43267606A31D;
	Tue,  8 Dec 2026 05:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43267606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=RuZY4uRS
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B85rolP71591208, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796709231;
	bh=5kHN3Cf9F1ij6ZzoGve19+JxYrOBVPRuUaZkShQcGkE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=RuZY4uRSeNwF4zGkNPl/0NgoAKtpt823cj3p+pBfUZpYB71HaCEycn/Ih1ySiUNPz
	 MwkIL1tqm6ruwgG7YXK5sxzmWJu/BNGSI1ZP0OaovUkAm+KQm72JVz7K4urwiVfGJt
	 wzOpJAPh44kSXOmz2mfVs4lmh4hmkBdDozXUpSa1581U3hfeTcIYKy1ebSNOWByNjx
	 priRkwUxTYb0JuSTqj9abGH6m4X4C1zbmeB1N2lj9dgPmdS6QFfb/CR/knFh5ao5TD
	 Aclh67osHMgR2rhhyDZmYUvduTBSiD7VhyZxUZkZDhM8wVsYeoy48kT05AtzaNZegg
	 xq/GSbQPvkn6Q==
Received: from RS-EX-MBS3.realsil.com.cn ([172.29.17.103])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B85rolP71591208
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 13:53:51 +0800
Received: from RS-EX-MBS3.realsil.com.cn (172.29.17.103) by
 RS-EX-MBS3.realsil.com.cn (172.29.17.103) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 13:53:50 +0800
Received: from RS-EX-MBS3.realsil.com.cn ([172.29.17.103]) by
 RS-EX-MBS3.realsil.com.cn ([172.29.17.103]) with mapi id 15.02.2562.056; Tue,
 8 Dec 2026 13:53:50 +0800
From: Javen <javen_xu@realsil.com.cn>
To: Andrew Lunn <andrew@lunn.ch>
CC: "hkallweit1@gmail.com" <hkallweit1@gmail.com>, "linux@armlinux.org.uk"
	<linux@armlinux.org.uk>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@google.com" <edumazet@google.com>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "nb@tipi-net.de"
	<nb@tipi-net.de>, "maxime.chevallier@bootlin.com"
	<maxime.chevallier@bootlin.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "daniel@makrotopia.org"
	<daniel@makrotopia.org>, "vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>
Subject: RE: [PATCH net-next v5 2/4] r8169: hold MDIO bus lock while loading
 firmware
Thread-Topic: [PATCH net-next v5 2/4] r8169: hold MDIO bus lock while loading
 firmware
Thread-Index: AQHdgXihFBjiA5JQPEmfm0L2ky3ffLdJNdiAgAFZ3RD//4XHAIAAitxwgAIgnACABeoEgA==
Date: Tue, 8 Dec 2026 05:53:50 +0000
Message-ID: <0e93995e54454161bb84d73361fa7a97@realsil.com.cn>
References: <20261201094454.1150-1-javen_xu@realsil.com.cn>
 <20261201094454.1150-3-javen_xu@realsil.com.cn>
 <7cbb093d-bfd7-4efb-899d-f888ee20feee@lunn.ch>
 <a3d73fd9133144f28e716ca6f034c5c0@realsil.com.cn>
 <95978163-95dc-4958-a0b3-0885674daea5@lunn.ch>
 <442df8997b3e455894e44c59418822b6@realsil.com.cn>
 <0b501530-ee45-4bea-9217-d0c790c8f3a2@lunn.ch>
In-Reply-To: <0b501530-ee45-4bea-9217-d0c790c8f3a2@lunn.ch>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

>
>> But for single chip, the firmware contains mixed configurations for
>> both MAC and PHY. It has strict timing requirements. During execution,
>> it uses PHY_MDIO_CHG to dynamically switch the access target. The
>> sequence is interleaved and cannot be split to into two separated
>> phases.
>
>I can understand the sequence is interleaved in the firmware file. But wha=
t it
>not clear to me is why you cannot do the split at runtime? The PHY ignores=
 all
>requests to the MAC. The MAC ignores all requests to the PHY.
>
>What goes wrong when you do split it?
>

Some of the registers written on the MAC side are shared between MAC and in=
ternal PHY. The sequence requires the writes on the two sides to be interle=
aved in a fixed order. Splitting it into two part would break the order the=
 hardware requires.

Thanks,
Javen

