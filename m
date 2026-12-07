Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686913;
	b=nl7CKMw1uQp7ndLwlpkv0saxLDOx3Br0SvCXvEBs1NwW2lkkPntPDiPPsfSYhpodEFLh
	 z0wH3RLoas0RGPM3cTvbMAKedgmGDkMMC+8Hq33upjtI4i7FlPp4VTWOT8M5CXIUvKcPi
	 ZfGjgg66qIB10oH/N+vDqFptpm0e6RNgVbHNpPr9NEPJzQPnx1xGLomJfmCqdn1++whtW
	 jlX5PQMQ63SSL3VM+HjaNB9iAnwOTrH2qYfvte/zVtz3DA6uFlZGd7xqsvwffkmE1Gm6s
	 wp5Jsb0CnFjalC0LaJjwLN7gdYXogMEsDeup70rz77y2Pne99Z3rhKsnpeeLkGZgfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686913;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/W0n49cgjxck6+8nLLG5bvR9C/cg2KVRk/+kArkFhLA=;
	b=RMNHAdNEKad5y4N4XOTPtProMJrlVvMb7oOq7xO+2h9Ua/DXIY2lTzZvU5d9bAHbHpMO
	 S8+s9N/tdApi3h5QxUxDpTQBpg6aqJ+gtBx0jj1dv/1gbuR9huEqg/HcCr+RIazRxUkPc
	 CQ7LKk6sNeIWSEgzuP/Up99MzBz4fTC24GiM0lJ2Jkb4fm7l9kCSeZw/gLVnmuGq8Kn18
	 5BaLMjSZcZVv5JIi/YsjSCdNFD+1dPScxFLssAVa6DomJDuHgMWrf/paEP+aE2oje0Ou/
	 Zi7sYhU0n1OmwKo16jslvXjZkSUSR5zBYa4pBLjjhom0ReTmx/pTuxGjWltE0iiws2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="JN9tUx/D";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834D1606A33F;
	Mon,  7 Dec 2026 23:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834D1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=JN9tUx/D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=/W0n49cgjxck6+8nLLG5bvR9C/cg2KVRk/+kArkFhLA=; b=JN9tUx/DnzrSJCo0TrSDlGwi4I
	MIVdWNtAbi+4L0rxyWD3jQEzwFzRUvkyuoIswbsehwrrFLIyYTWEQAZR8wCumbpyYW/Y/LIC4Za17
	wW92q9AkU+TGjZ/tYh76BnOsER08Z2vD+7ZKYhoZwjU2TULZlkMGvvyXnOuTXQ21vdx2+vvYRN5J2
	puTkw4a9esQIlsY72xjS6IXuJ7BOku0t7rHOMB57dJ6UaAlE5X7mhZ0vYZ6Ax+L03ZBnjCJUitRS8
	tQypHG9wnedILKd1TWDJODkjbSbw+lYsEwPDG02T+0PjNT8A5s2mAlWYCKkDWHrfTi5is+jlrRj8I
	YsO82VCA==;
From: Heiko Stuebner <heiko@sntech.de>
To: linux-rockchip@lists.infradead.org,
	Abduwaris Nurmemet <daabu@qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Subject: Re: [PATCH v2] arm64: dts: rockchip: fix SDIO Wi-Fi on the Sakura Pi RK3308B
Date: Tue,  8 Dec 2026 00:41:22 +0100
Message-ID: <179668688580.2247511.5688516650119709749.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_8CBF26AEE0A30976D669C6FF243C03645907@qq.com>
References: <tencent_8CBF26AEE0A30976D669C6FF243C03645907@qq.com>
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


On Sun, 29 Nov 2026 17:14:38 +0800, Abduwaris Nurmemet wrote:
> The AP6255 (BCM43455) SDIO Wi-Fi module is wired to VCCIO4, which this
> board supplies with 1.8 V.  VCCIO3 (eMMC and SPI flash I/O) is also
> 1.8 V, while VCCIO0, VCCIO1, VCCIO2 and VCCIO5 run at 3.3 V.
> 
> Describe those rails on the io-domains node so that the rockchip-iodomain
> driver programs GRF_SOC_CON0 for the voltages the board actually uses,
> and add the matching vqmmc-supply to the SDIO controller.  Without this
> the SoC configures its SDIO pads for a 3.3 V I/O domain although the
> module runs at 1.8 V; the resulting drive and slew mismatch makes the bus
> unreliable, and the card either fails to enumerate (mmc2: error -84) or
> only links up at a very low clock rate.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: fix SDIO Wi-Fi on the Sakura Pi RK3308B
      commit: c0356bf9c11851eb22ad1885221012cd36041ae6

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
