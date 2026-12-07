Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686914;
	b=hMvr5SNQjysKgtLsvFPfWZTjwasCOLZObD1+gg1zquVfoQVp3Eu8DonLcoryC6YwXuPA
	 WJ/O/ERZce/aHLmllVYYcORHVP4PtgQ82e1mR7RiERcAzxsFhDynXQ4URSASu0koVyL9e
	 oLYLCyy9guw6WUty7nSXqG8BctHha88O8IPLB0J08OW3K0i/64LjyPpcKcKbCZMg163vG
	 hu9rkYR7PMoFJn3RvuOR/ALRXO/1UsHrS2Ewhr0LTgQ3FXT/O6De87gI4No5BR2Ag+WHB
	 J8SjHrAhBeznl/dvv8XQPnPWT87WMJ2W3hSt4+snQRtabjybCERaqMuV4iSKxikWZWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686914;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yrBKqeN3EAUp4T1YAmLZ8ex3y5h+sDIJr4lTjCJmrb4=;
	b=w6E0pSL24ONMDRhc7u5ThWPoVNfDgybHNa3o2xIe/n/5JryfSqqU38M8VyEJgYknaFSG
	 PGBTu/9p5taO1jQ2uG/zph9OM1bEVQVjcVJuWPmunXWjM6EVAaSBHTEmcthn2fskzNI+C
	 x9AGkAhX6ygSaO5AN1isoR2lFybxfrlbw2J8WZuBDgWeOLBsR3xxekgDRBKxHA2knqO8u
	 txECLoYWoWnL2Tq/7X2pdSjBfTUJBn6BKY42j9txjc63xcBXAo0GE+YZYhbY2/fg8k6rN
	 1msWQjyojkNQOHMXkWIyzFGNLaXE0LAtHLM3tbmAvf/RiNrGeWIhuBnnyH3ANOk8MLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=pElbwsRk;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BEB606A680;
	Mon,  7 Dec 2026 23:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BEB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=pElbwsRk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=yrBKqeN3EAUp4T1YAmLZ8ex3y5h+sDIJr4lTjCJmrb4=; b=pElbwsRkm5r2YFKwPsnKnZdAZj
	OqUtwKuUpRO982wIWsgfrdMRq3lLeQiMiaRh9sly2r4Jz1C0eD1C/kjvBlJh7E90q1sP7K7So+F+o
	hbGHuHQjL5xyZsMEJIzsJSfHkKtIm6J0iNwki5pxlkkkFOSIJuOpr2xaejGk/WaJohVZu6yPiewPm
	17Do4gVLeDTZ44DhurI6RfpvK/YXEvXb/9r7Kot0PMp90qYuDUGFGijYDkrbN+C7ifh5yPxnbZkbI
	znJljLCyLri43FUVcG1NqeGLb7huPR8AuqRdnHLJ1o6JdIWPAATtXxTKiq5PBvnfzn5rUz9pOaegw
	W+FN+JfQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Add Bluetooth to ArmSoM CM5
Date: Tue,  8 Dec 2026 00:41:24 +0100
Message-ID: <179668688582.2247511.12045873828173015720.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127082340.644739-1-gahing@gahingwoo.com>
References: <20261127082340.644739-1-gahing@gahingwoo.com>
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


On Fri, 27 Nov 2026 21:23:40 +1300, Jiaxing Hu wrote:
> The CM5's BCM43752 (BW3752-50B1) has its Wi-Fi described, but uart4
> has no Bluetooth child, so hci_uart never probes it.
> 
> Add it as wired on the module schematic, with the HYM8563 32.768 kHz
> output as LPO. The binding has no BCM43752 compatible, so use
> brcm,bcm43438-bt like rk3568-9tripod-x3568-v4.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Add Bluetooth to ArmSoM CM5
      commit: 68481fe123ff77964b53b5ef61743279fda79c6b

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
