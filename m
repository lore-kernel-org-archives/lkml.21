Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975225;
	b=qkKLEeZhHqud6AVmvInrsKhuFREOg/LD0/Ted1PEYHqNMbhd8B6tTqL3wacjSPscRtj6
	 nlFABt8HKP4BW6qi3YCERmlkp0lIJ5qI7hyPY3v8tm8s1XxoPVmCTmbYUF5huLTx7m5Ym
	 CdgiwjnqPMuubC9PuDDxrOhlF3lJLJ8yM3UUcTyJZx1DaBLbfkkeVeRe1tIiSVxx75CXT
	 D6EKR4fIZQTqkbK4hDgqP674C3t6gWxRQhJ6H10+lpcVUed/ZwaSMaYggk5DDt4J3g4Be
	 hR2NpviyOVLisVJe9toeACdCzGjRt4wHtmzKz6xcECC90SNr43Ah/ACZDd9+Nd/hQhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975225;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4lHWTlPNqwHwWg8u9q6EyCZg4XYG6W1lZUyhFWx6WZ0=;
	b=kelyTCnB1oqpt90IdXeMGezZ8lviy+34xxITazp3rEm0vZarUNQkKgjyn2QnV1t09vlo
	 3P3mKcIBGsOj03I4zBoNbxQLYFSEItbLBPeeOrT+YMkMC5CwohFQUjNDiIkyekduqwWId
	 mts3ZcErPdS4AgVjNwdnVZ/PepZjkK6h9Fz29roUezuvSUTyA39LwKp+uDN9UNT+ARsLL
	 VPdtO9I9mVTLF2Sh97YnPDQ0jPsty+EUCrPrCKrA/9WGXqxUZ1JJlNPSRP9GNmtGC691D
	 IIVakLwRyVG+8G7RxMTJ/oSJjkHYwLRkLLUixOwnYEbaN394CedFbmqBCLTh5wyb6Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=2PLHOCom;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2037B606A688;
	Sun, 29 Nov 2026 18:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2037B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=2PLHOCom
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=4lHWTlPNqwHwWg8u9q6EyCZg4XYG6W1lZUyhFWx6WZ0=; b=2PLHOCommvcabXCCvSL1Zfchkx
	hUPbqYuBDK83fV6v83EbDFTKhnjWNVOfDt0Owo3j7/X2H1M/mXCymCeYWiIErJmVNRrdLzJ65H7gy
	qNVFYwIoN15AzubAH0OTRXarSV8GrbAHWn+Ins2hGwTZYQDLHWnU1HNbPcXNY4ryADJTtyo/C5zpV
	Q0aZiZmKNTwDJ0Fp2ixO/SEZbCKIO65VQ4F8FSX3v8c0Yhw+nMwX57Q0ssVv40TaL2Ci7YzpEG6h0
	ptKpTOMRQOcreLTte88Llnj2tpevHiEW8W97GIDdWPYHlQdVyqEX3hsQV8DvhPI3s+llpyEpECO5c
	Ql7gAFBA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Dave Jones <s.dave.jones@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/6] ARM: dts: rockchip: Add Luckfox Lyra boards
Date: Sun, 29 Nov 2026 19:00:06 +0100
Message-ID: <179597519567.476244.3230022640556244049.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261125214421.1580359-1-jonas@kwiboo.se>
References: <20261125214421.1580359-1-jonas@kwiboo.se>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Wed, 25 Nov 2026 21:44:12 +0000, Jonas Karlman wrote:
> This series adds initial devicetree for Rockchip RK3506 SoC and initial
> support for Luckfox Lyra board family [1].
> 
> The Luckfox Lyra board family use different RK3506 SoC variants, i.e. Lyra
> and Lyra Plus both use RK3506G2 and Lyra Ultra and Lyra Zero W both use the
> RK3506B variant.
> 
> [...]

Applied, thanks!

[1/6] dt-bindings: soc: rockchip: grf: Add RK3506 compatibles
      commit: f752ed13792eaa2efa42de3d7c4c1643ddffb877
[2/6] ARM: dts: rockchip: Add support for RK3506
      commit: cded8e47d77ac1b19a5c8ba1b4f4fc99245505e2
[3/6] dt-bindings: arm: rockchip: Add Luckfox Lyra boards
      commit: 9ae65871cca64bdca80d19a09334925ae1ea65f6
[4/6] ARM: dts: rockchip: Add Luckfox Lyra and Lyra Plus boards
      commit: 1ab9d2d5f144d221e4ded309c111a92b7a9e2910
[5/6] ARM: dts: rockchip: Add Luckfox Lyra Ultra board
      commit: db7c31e8a3341691fede23df4abc66c6aff37396
[6/6] ARM: dts: rockchip: Add Luckfox Lyra Zero W board
      commit: ad85370024767a4e79ef77e960b32e4e2bcffb68

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
