Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117226;
	b=fIRjH+oURW96i+tZX27kmOyZLDxqbph/dodtxgdUGVZCcvbxYD6ONFmX4ETU+mJkhw9N
	 YZQ4EMHWQfPNN8/lYzP6tjdq9aVG63GAML20RY7cgNhV5hnbnor4Awxfz8tL8ujL+vT1a
	 GsHK/4ApmtQ/B2JURnjwijrPQVp8EXcrnZXamSTCyrw60Wc5akSevLkJTkAFksf09SZP5
	 N1dVtrk0HPJK7sqqSI3wqcZ/KqdATEbB3H3d2wl69w9DgeGzmtvR5nHtGLhCQrRvPBq2Z
	 XF+a8/oMTfj1xwftMNH1Kd2bKbJcBCQbLG8YuBsi2i11Z9OvooTzls7z8Ipd0tNz6Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117226;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=CP3UohAqI7HqyE/xvkU7GEkUI0tRdOlPow1ndRd8z9s=;
	b=uRZrPGKrFNRe36cLrBph5cz04dTzzQg/pY+Hacxk0cuyPuADPIb/GrI+VKGRzB/OX1Ah
	 xwesK1KG7zY3nh72fRzPF/JiNmyPjdZe4O1tD56KRlj4ANiACrEXnGwghABmZU6H4LJkj
	 aL0h9E+XrYsNXAsc46GN6odMvjTkP3tdgankwlNDD8mqxJB8iCx94A24SXu1csXpHx51Z
	 fuz89xoRqYln9wa2HuLQ5CEGGCvzWeLXTbv4XwXa04ttKEVlI8ESiN7rzRaihnunHZrMm
	 LskDH13dXv/EVUbRShMiMbndf+NUugR742ko8M5NZVLWW1eTXwYOVvBkHcV4zxxsBDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Dwk34XQE;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1F4606A338;
	Tue,  1 Dec 2026 09:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1F4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Dwk34XQE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=CP3UohAqI7HqyE/xvkU7GEkUI0tRdOlPow1ndRd8z9s=; b=Dwk34XQEb3JAh+N8FXwb9L6KkZ
	2Nlj/Gh06+S4xgP8KUTxjrsIeB9nFzuAJc0yXAJ5XE4x38fddUtjpUQm1xQE0kXfTf/fUaW/Qf8ed
	knEPJ0fOCip75aEovpbva4Rdhsx1D7A2q1ad+RFSIasODGL0vIdtGODzeyMWU2ien9RxIB69UQ1Yq
	zDigZMUqsp22WaZ5VZTyOnQ/4hc/11zLSjIZ6p3t6coyCDE/VD0S5Kq0D7ecSpgrnOnFxcQ/KeHMQ
	hVkYWprm4P71Ar5gS0Z/YuaPAkcXXO4IhOA3izRCfYVGj6LmepkOwePl15QkZkKFoJqcjv9g8qO4I
	bhyl3vqA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Igor Velkov <iav@iav.lv>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Artem Shimko <a.shimko.dev@gmail.com>,
 Guenter Roeck <linux@roeck-us.net>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Add the watchdog reset to RK3399
Date: Tue, 01 Dec 2026 10:26:38 +0100
Message-ID: <dMeC7SNnRIS1C0G4nfH53g@sntech.de>
In-Reply-To: <20261201-ping-rk3399-wdt-reset-1@iav.lv>
References:
 <20261027-rk3399-wdt-reset-v1-1-de9615abb0ec@iav.lv>
 <edacd4f1-1124-4439-9eda-633c7a4a6f8c@rock-chips.com>
 <20261201-ping-rk3399-wdt-reset-1@iav.lv>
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

Hey,

Am Dienstag, 1. Dezember 2026, 03:26:20 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Igor Velkov:
> Hi Heiko,
>=20
> Gentle ping on this one.

as Shawn, pointed that at some other Rockchip-dev, I was sort of
waiting if there was some sort of additional input, but I guess not,
so it should be fine :-)


Heiko


