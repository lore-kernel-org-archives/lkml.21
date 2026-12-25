Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242743;
	b=cWHVkOrT32jR3sozAb1PeVGgsQ8xgda6deHlj6hjYbVmbypes28FnFfZGPvCimALtHNM
	 IKpn+TKlkRqxUQ2PbZM+zy8KVPO7ze8ooat8fWTdy79EqMKDdHUobY+6pCvgydkPJsIyg
	 vnOj9SM+zhzCefhPh0Utxtd9xs9zJz41EvE72lGhLXI9vwcedyjyYzRf9IOHxlYsWnqe0
	 Bdrv2rEblZDFikPBCyjC9lZP0zifXfWzpERysmGV8CXVDZ9/BWQCNthUl0iydZPkYxxrk
	 AiQzAbRkQwM3ilq/qeEJP4h9saCe49Bd02Blo8jNgm+dIx2QuT1zUAQCXG/ZcijuOFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242743;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=p7tMMPNzMlMoPS1UFcW1dp2Jr9BVoe6mXBxYHYJY9Xo=;
	b=wPNsy1feJ9UEOkllkE3Jl/MMGxJ1BRdrCv6gi0ElOHRLWw53KBgVl4xWHwduMP49Whlo
	 zIvFKUD5cyy3gXvWAKmuyEsxA48w/WsKuhlRrtyyae53KBl5Kub14QABLqb2MocKuuTmd
	 REz86ZmCTtWhvHOjpReU9FQvGk1awGIOSP9oh2hyI5GGr3/xe+M35/9p8xzwNKq2G7kUb
	 hjLwgBTmdlm2Mh6r+uPkhLbT8s31foU9rfq/W+GHdAfmU9juZavqs4pAYpzKSTy2jWrgT
	 8buFhUF9iHPvxdAxTY+UnqIuAmaHGHc/HR3SKhIjQ8sS9FNJqrjiPZ2ut7oqHXNzqQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="O1kfX/cd";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0EC606A31A;
	Fri, 25 Dec 2026 23:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=O1kfX/cd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=p7tMMPNzMlMoPS1UFcW1dp2Jr9BVoe6mXBxYHYJY9Xo=; b=O1kfX/cdfHiUfOSwaIw5ojsWlu
	urSK90QbZ5QoHtkCJnCNclOYkH4GPxHDaF4peePx8xHxp8YKuDclCamjIJ4Klgy2AbTSpllMmMbt7
	vsNP9hYJkANzFGdJr34NglACWKJ6h8UnaJQRZsh0lydSmauaLjqEcm/iNO0gIrY0KjrdSANUQEqy8
	o0DqXVI90cIzxLJo/yxcO3lxmSSm5IQauxx0t8q/pozIr+LfcUGJIzc1dyXIZVKyO68mBee9mJ85V
	9NdsyW0x+Xec/i52Va/es5P8oE0ntWeDE61zkDl+WzzixpiShHkGr/IuKccG+ORj+X46/fFWxG++L
	2E8trZmQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Coia Prant <coiaprant@gmail.com>
Cc: andrew@lunn.ch, bigfoot@classfun.cn, coiaprant@gmail.com,
 conor+dt@kernel.org, devicetree@vger.kernel.org, frank-w@public-files.de,
 krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org,
 pgwipeout@gmail.com, robh@kernel.org
Subject:
 Re: (subset) [PATCH v3 0/6] arm64: dts: rockchip: fix GMAC clocks and USB OTG
 power on RK3568 boards
Date: Sat, 26 Dec 2026 00:52:08 +0100
Message-ID: <Pc6WhaPjRKStqq7HIjogjw@sntech.de>
In-Reply-To: <20261225145649.3883587-2-coiaprant@gmail.com>
References:
 <179538782477.3150822.9311810146574826911.b4-ty@b4>
 <20261225145649.3883587-2-coiaprant@gmail.com>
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

Hi,

Am Freitag, 25. Dezember 2026, 15:56:50 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Coia Prant:
> Thanks for applying the series.
>=20
> I noticed that patch 5 ("arm64: dts: rockchip: fix USB OTG power on Photo=
nicat in battery mode") was not included in the applied subset.
>=20
> Could you share your thoughts on that patch? If there are any concerns or=
 changes you'd like to see, I'd be happy to update it accordingly.

the discussion in patch 5 [0] with the remark about non-controlled
regulators was not concluded.


Heiko


[0] https://lore.kernel.org/linux-rockchip/20261113115050.362683-1-amadeus@=
jmu.edu.cn/


