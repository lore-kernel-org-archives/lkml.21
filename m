Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983429;
	b=rPodYb8MAd0XD/p3grsZkEI0XvR+VvwBAz29UBXkMD2uSw7NndEA5Jm4qd7eTjGSAMLP
	 WosFDTujGI7nzOkOa0WN4TNHC/nyekRJDlsJQ/bqnVohkw5QP0DI145C0Ri0iI+hKzj+q
	 /iBAxOHQFtLquskbejhqf1IiotWlp4sjA4zKxTD0eDZzAHOopzf/llxB5bYOra4/stotC
	 IYNcd9w5bY/ZVVH/VemHtvyHn7TUyDEpDMQnAco3LFBjQ/aNFq3txgXqes5NtPDzeJqyI
	 AWajzdgIDLFt05HByCGRi8gMp+yY1dyrZJPKe8hF3pXRoFubZ2bQKWFx/rOBtjPhxvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983429;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=nN+UzmcIuGJFT+sSyAEragyoqbUaS0RSZ3u4Bk6GanI=;
	b=VJRD444T5WTPSDCdYBU756G9M6nMBpJPap7gx5icyxO4+BUO/WP1laKOVl96iyuoby8Z
	 cRb8MjmtEE/v/q6MJwWsB+/emlb6xK9mBTKHcFKqVXq2Tb6awaYVCv+1cNJ0G/P/q9IMa
	 kKGfRY1mrZsDSEKyDttFSdm8omcaL2xmcMKxNYwoSOilaF2tPrkiZSpQvhczh9kNG60No
	 AWvROeCMj+OSlKY+GYGx2Bp0j05OgDISVHluAR+U+nDASdReV2PyIJ+GQeOiaWutoOnwv
	 4jXGEu/PALoJp4Fws+qO9emGR5ytNwKYzaHlbowAXxNFdT5tJSoXREh6S+mLft+8fQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=veRFasGq;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76E760A2609;
	Fri, 11 Dec 2026 10:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76E760A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=veRFasGq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=nN+UzmcIuGJFT+sSyAEragyoqbUaS0RSZ3u4Bk6GanI=; b=veRFasGqiYPSED+qbpOtDJNepn
	pId3qTedc0o5mgssxrGlXpUFK3BRFqaSHcy4BayfuWpAdcHk8RB4QKAr3kJnFjdKipoCBapA6CPxk
	kbfeLBWvQuiyuxrXuWZN1V1aqtOpDfKaua88LqhkgXkta+s87Os+cL5ztbZ2UGEnl+o1U3PIe6mSR
	7Ce5+csQoNQc5PGwam5D7q/uYQ8y3Z552M9B1tkhZVl8QcKK1/pIeDJpotHhwSWeEw0VHpE7vWy03
	0z2tjO7qL/qwUQzeVvsDvjLftlaGDCUpKoNZNoDLXgGytX6e1K4WSM0TEaSNBPoz6bv+OdiQgDl0+
	5yn7FRiA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: devicetree@vger.kernel.org, Aethersailor <me@asailor.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Date: Fri, 11 Dec 2026 11:03:30 +0100
Message-ID: <PfgBS3E0SBGJN_FiGOv9zA@sntech.de>
In-Reply-To:
 <010001a2639d6d46-765a31b9-8895-488c-af05-1222e187d9e3-000000@email.amazonses.com>
References:
 <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
 <010001a2639d6d46-765a31b9-8895-488c-af05-1222e187d9e3-000000@email.amazonses.com>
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

Am Freitag, 11. Dezember 2026, 06:39:51 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Aethersailor:
> From: KCrO <2209352301@qq.com>
>=20
> Describe the RK3568-based XiGuaPi V3 carrier with onboard eMMC, a
> microSD slot, two RTL8211F Gigabit Ethernet PHYs, HDMI, USB, a PWM
> fan and PCIe expansion slots.
>=20
> Use the common RK3568 device tree. Keep the eMMC and microSD aliases
> stable and use the SoC's CPU cooling map alongside the board's four
> fan cooling maps.
>=20
> GPIO0_D4 controls the PCIe reference-clock, Wi-Fi and WWAN supplies.
> Model their shared enable and the separate supply inputs as shown
> in the V3 carrier schematic.
>=20
> Link: https://github.com/immortalwrt/immortalwrt/commit/edf9154f6d2436da3=
af2d66606044c3ed8401639
> Signed-off-by: KCrO <2209352301@qq.com>
> Signed-off-by: Tianling Shen <cnsztl@immortalwrt.org>
> Signed-off-by: Aethersailor <me@asailor.org>

we generally expect real names here please.




