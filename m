Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765896;
	b=OYoXa8FvkYb5qYfCa7Ep6Og/3uCEhxWlTgyoHxW6vTPd0vQ1oUREQ2/k3VGwSA/xVsfg
	 4r0V46seIFUJuxNCAv9GFq760ZGgD2mRp44xFtbm8aiPASG8PdyfDiX6UjkMhmvDTRvew
	 hjf+prngpkCiSurEcVqHn63LxKY/KMY0ga1jZm+FHFeUEZ/+V1S7iaejTMspRN0CljwDO
	 MFuLIReK6vdhDc1z7Cu2deP2dpZuoAYpt3glhUeuBozAjdMuDWU28p5j4KNKfD8DidNnL
	 EuCSCatN84qweb5gTB98zC7fMoNK7IEFnBJgzr4Q9/3xKiJUDm10S34vUpum6ShNkWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765896;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9lvFJoDnsEDjuMQqI+X5Ed0wzLrunqbRldzt9njgXKQ=;
	b=tZj9IlR8UfEcDD0btgPAguCTs3kjrKWrSkiMIKKUMRXyiQW2YDePJ3zGoJUS+g+U/QKR
	 I+QFN1LlaTj5ohscx66WmwgjatLX7aSbr3bzrngHs/9KADa87nYqY49/WlAPN6ql//FqG
	 rGaZGeEy0sIhPhCZfPrIAfXE3jBw+tRJTa1gQTXUt0ztjT6G2pJvMjiqLA8sAAHvfDuix
	 /4QjGwVg4Bz7UarL2088Sh2IAzkLUqPL1rAu26gmZfFCumShaSBSGDp2M93IvfMRr4VE9
	 IO3YhLMAcAth2crx2kN62YRqByzHWDsw/7jOGelwixrwubVupQJJM4fH/1liOzzG06Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TjOz6fQX;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAD8606A680;
	Tue,  8 Dec 2026 21:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAD8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TjOz6fQX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=9lvFJoDnsEDjuMQqI+X5Ed0wzLrunqbRldzt9njgXKQ=; b=TjOz6fQXW0t3Ep1cAelk5N/w8a
	QfgAiVeJS6CKUkH53gq6pmR68dIm3fZexmQNmw4YwxXaeATkmSof0YqCXSSHIqDuothK9z50tLgKJ
	qij6bm9z2p4c98Bbr4FGTtm2Wd4JUJO4ceUY8YtjkMmxhN8EEBa9o4VXHnooERFCR909KbzFKgejR
	7bY6cdTH281eAhMFwVZ5IvUN+G1td4ekji+fvlyLt2mBlZjy9KPadbHHulguO1I960rLOusgZcsQw
	fIKpzmJNva55CrnnPqLaiz6xG8+Q1ekaItLPPsoD4do9I2c1UQSDqRmfy9zqf/T05qeTrX6xcL2YG
	2ZmZ/BOA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Arun Iyengar <aiyengar1990@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Fix the order of the RK3588 AV1 decoder resets
Date: Tue,  8 Dec 2026 22:37:56 +0100
Message-ID: <179676587325.2470885.537005801856676754.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113-rk3588-av1-reset-order-v1-1-d73f60222ff9@gmail.com>
References: <20261113-rk3588-av1-reset-order-v1-1-d73f60222ff9@gmail.com>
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


On Fri, 13 Nov 2026 20:37:56 +0000, Arun Iyengar wrote:
> The binding lists the AV1 resets as AXI, AXI BIU, APB, APB BIU. Use that
> order. The driver gets them as an array, so only the order in which they
> are toggled changes.

Applied, thanks!

[1/1] arm64: dts: rockchip: Fix the order of the RK3588 AV1 decoder resets
      commit: 1b6d5ecda828a923e41f4a404d1f9db1eb78663c

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
