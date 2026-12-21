Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835079;
	b=v5A2sLFozGwv4hfrGDlCfxIKFklDnlkhhV2hn6qO/oPGNZXk24sqbPHjZ74R1O3IaJUI
	 O/T//ubC6UpEVyx1sHS4kEhh1IEwPQV6ikdJhkMlnnQlS3C9PmWLJmhgCetwcyfJMo+4X
	 g1vDlzEW53XuzRN1Yhyh0TDA3t1Ml/2xB2dpO/+Tmdun0eGBnHAU0gsFZ7ZR+uSHdNK2G
	 EE4I2YD/lAgNgxvt7Km6fJ+qq6j2FGbp4D6IpLEH8FGxaR8H0A7US6APOZ0vmWTOFYprv
	 dQqU2YlkerzZDTmgPFsaXNEvD5Fhhep+DNIIw4xnqtZGKy8J0zEoKT9I0iorVC65W6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835079;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pAiIQxZsdDDpeRRIHtuze7J+/WIOv4ALffp+qQJbaPY=;
	b=k0ZEH9kvfIkO7/CJUZItCfMkiySWNaPofySMJqP4I5QxHTET6MqoGS1WO8Fe1Nh84GOR
	 khoKO0Zg5PIsYd456yB41HZvUFdULn+wE2v/P6LP8nyO22jg3INVuaVle8ZzqjiZIuA/0
	 Md4OtRYNN4OsOimNZ714bCC//cF9XBwu20NFZZPYdXmvj2FVQXlnZptcmTjDtaLvTz/kb
	 TMDDHq27W8PVvsldxNkNakZF/cM1tPSSxLmDa/tQvRFu5phBp1Qz2GsTnUVjzdix5HZfE
	 dXWw0LYqS8Hxj0xaQBGMbGT90N0Vx/ZbAnz/hiVERrevpvBd1LqtB9dNL6iVvR4vxzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=vJPemvHy;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3E1606A31A;
	Mon, 21 Dec 2026 06:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=vJPemvHy
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL6aN7M1442329, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1797834984;
	bh=pAiIQxZsdDDpeRRIHtuze7J+/WIOv4ALffp+qQJbaPY=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=vJPemvHy24f8Ae5q3chyHaDbs+0FVP34yc+WTesHnbHiZj3gmO2Oza/eX/hVPUmY2
	 /Pe3ivBdHJqfwJPi8KhxD2W9kui+DCKv0bREwE8G9LRcV/sFnzpmFEhj8ETl+vSS5H
	 3wubW3+640VhP4shHJqAaGirAgxovkIyEYSDUGoccfQrsMhmq3HQiXJC3TO7GqjX4i
	 izf6odrKwApihwpjvoJe1jaVdygVYtTzXp/GKQRnACyoYzGdRlzQPSOsQ8qYi+9SMY
	 oCD8ZtFoSRYn9JmUvkZlGwtVepjK/ppe4m/gdn2WB5LMiI3iFovXzYhXRD4NIyTTT1
	 lHj7dpB27qkYQ==
Received: from RS-EX-MBS4.realsil.com.cn ([172.29.17.104])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL6aN7M1442329
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 14:36:23 +0800
Received: from RS-EX-MBS3.realsil.com.cn (172.29.17.103) by
 RS-EX-MBS4.realsil.com.cn (172.29.17.104) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 14:36:23 +0800
Received: from RS-EX-MBS3.realsil.com.cn ([172.29.17.103]) by
 RS-EX-MBS3.realsil.com.cn ([172.29.17.103]) with mapi id 15.02.2562.058; Mon,
 21 Dec 2026 14:36:23 +0800
From: Javen <javen_xu@realsil.com.cn>
To: Jakub Kicinski <kuba@kernel.org>
CC: "andrew@lunn.ch" <andrew@lunn.ch>, "hkallweit1@gmail.com"
	<hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@google.com"
	<edumazet@google.com>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>, "maxime.chevallier@bootlin.com"
	<maxime.chevallier@bootlin.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "daniel@makrotopia.org"
	<daniel@makrotopia.org>, "vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>
Subject: RE: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting a
 provider
Thread-Topic: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting
 a provider
Thread-Index: AQHdi5Yr03lKQ5SsJU6GjxK/XoUlyLdkYAAAgAKy9TA=
Date: Mon, 21 Dec 2026 06:36:23 +0000
Message-ID: <b72f392c972347e8a60937794e27545c@realsil.com.cn>
References: <20261214064136.617-1-javen_xu@realsil.com.cn>
	<20261214064136.617-2-javen_xu@realsil.com.cn>
 <20261219131934.7a36dbf3@kernel.org>
In-Reply-To: <20261219131934.7a36dbf3@kernel.org>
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
>On Mon, 14 Dec 2026 14:41:33 +0800 javen wrote:
>> A hwtstamp provider can only be selected with
>ETHTOOL_MSG_TSCONFIG_SET
>> when the device already has an active time stamping source: a MAC
>> implementing ndo_hwtstamp_set(), a PHY flagged as default_timestamp,
>> or a previously selected dev->hwprov.
>>
>> This patch makes it possible to select a PHY time stamper on a MAC
>> without time stamping support. New phy drivers are expected to rely on
>> dev->hwprov rather than default_timestamp.
>
>This lacks context. Why do we have to select anything if there's only one
>option? Cover letter also doesn't explain. Please improve the explanation,=
 and
>answer the unanswered Clashiko reports.

Kernel uses the MAC as the time stamping source and new PHY drivers are not=
 allowed to set default_timestamp. So on a MAC without hwtstamp support, th=
e PHY cannot be auto-selected and has to be selected by user.

I will clarify this in the commit message and cover letter.

>--
>pw-bot: cr
