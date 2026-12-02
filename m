Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251654;
	b=xU1UP2Yi78YFvuxYXp7HDQLOxMRoUoRRW10gw1Qd9Xyv3XBt4ezI7asfzaJZJHT17NX9
	 rlMes9P+6v5DnsMK7cTvBU56b3N8Yf/++NmzHPv+OdtRNRTZdw2tu7WrhcSiCw6Aqex/K
	 cEGVZA30QFLp/M/w5Pqdut+D9anGyTUFgmD6NvjJ8yCebCwYao6AzhLeQP9gQkTcvE9IN
	 TwsUEgpELInfBy+eCyHNSxfKWoabWQ5/wUtTO3XuGnzSk6BLR+redvN7IwAAkrZHGDZnW
	 pe0D2itNTtphieF6U7BUgPCP8NG/vD6kwXwZE7cYgiJPE9NwTianYybv3smywxVUV7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3Yfu3KOKOwtVubtnsUcuKE/hkfsk5GAFFso7txY2LUw=;
	b=3fdrcnTvSqFzRu9FVWxsZN+iI5qIBLp4PUOOSx1QqKO8aLz8N1Z6JR/2wFdDMpBYXc2G
	 OlNot2EHfE/XBLE6nkQf8+NYAS9ueRvU1UQ0I0FH0L6WKKRvq42p4Gq2yE+DAoMumWuM1
	 SFVUVlYen6KwXiaL0EQVlJfrdIB3+uneIH5cJk9Gn41r9pUE+ho3DjYCajUBtM/zqy8OG
	 vSFRJZ/TUpqyFieCcMMxikMRjDILzTQBX/yKGEjWRPxxq3nAqtM/ntOWxkWH9w1F+Z97H
	 0YIFE39I8er5ia8nJBs+NiPL0oKRwKYySg5/N/H0ynLht++5S65Izx55n6AeUpbcrWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fHNopA/k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5961E606A33A;
	Wed,  2 Dec 2026 22:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHNopA/k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D0D61F00939;
	Wed,  2 Dec 2026 22:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251653;
	bh=3Yfu3KOKOwtVubtnsUcuKE/hkfsk5GAFFso7txY2LUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fHNopA/k1A7n+U+CBhwpDiCi56i+63ROJJNWAARHxihiCAqBTljNJfe/UQwlFyxmh
	 DChOmxjFsUV+qsfmrbO2fZQ6zqo2A3CHA1szzemJp9D0sP8g48BW2m/ALpfrgCMo3Q
	 yu1VdyEcTNXLrfCu3/ADTVKgO1x5iErm0Bj9w5dtMFkrCRGux+OZ2Jbz4hpjJSG0JY
	 WQZfZ0+0obn9GHG+sWFRRiuwS5WSJBqO4/aPHSPa5uXykdAYMWWPyPMTRHE+jYF2Px
	 7XBr1MZK5U9sraLlPUPO4RBZnIpwWqLgcFfjg4ZhDZT7pxRalNe8vkIBq8Z5skYZtg
	 Ceu3yhkMVStUQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Ajit Singh <blfizzyy@gmail.com>
Cc: konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v2 0/2] arm64: dts: qcom: Add Vicharak Axon Pro
Date: Wed,  2 Dec 2026 16:47:14 -0600
Message-ID: <179625164001.296460.1518685298580802957.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261030074404.33517-1-blfizzyy@gmail.com>
References: <20261030074404.33517-1-blfizzyy@gmail.com>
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


On Fri, 30 Oct 2026 13:14:02 +0530, Ajit Singh wrote:
> Add initial devicetree support for the Vicharak Axon Pro SBC, based on
> the Qualcomm QCS9075 platform.
> 
> The board description includes the debug UART, UFS, USB 2.0 host with
> an onboard hub, PCIe1 (NVMe), GPIO LEDs, GPU and DSPs.
> 
> Changes in v2:
> - Use the "lemans" subject prefix and name the SoC as QCS9075.
> - Drop the PMIC gpio-line-names, which did not match this board.
> - Drop Ethernet and audio to keep this to initial support. They will be
>   sent separately.
> - Link to v1: https://lore.kernel.org/linux-arm-msm/20261029133654.6585-1-blfizzyy@gmail.com/
> 
> [...]

Applied, thanks!

[2/2] arm64: dts: qcom: lemans: Add Vicharak Axon Pro
      commit: a975def376c2d53c4fe20354c4f4173f5f9752f9

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
