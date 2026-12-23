Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022171;
	b=wMixoM80Bma8WMVrZ7ztGBMQvoeimn1GymWHajujI+uuTTW5TKSjkCJFp9qPavxANx+o
	 aDRMKYMd3Cgj08Xhvh/aKED/lcZqlWMh/bzgn7jIpcuJ9F7ym4y/1YtlA6/vRHxhSRkMP
	 hoJfKCHRPS3fuoyVMG3cgDkbU+ZicZto1SYXEPunukoozEbHJIJxPAkQBA3AiLSStGk67
	 T8xOK0cHiJhu5iOO2iPOAbw5M4uAFYf1PDVwTi3MI8xfiBOIRWyzFPhXZ7ePgEkRFNjC3
	 c9YYYdlqj1ZzKWVQUDFUOT6VqghsyqT0cpYH48mKe8waRwYqW52u6l4X9hl36nB9pZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=lpcD/aEa4Cbmw4p2BVYRjkIOnibACiqtewYTQpS4uAk=;
	b=dTwK08JBQNfhz3awIozg/LX7gruMpvXvA8PP8LFlS13u9dyFojyjw+15GsiP2eirdn1G
	 zfPJrlDyMpUILhPJyn9BTCVLUw9ATIP5BToZlZObbRxe+k/GhQrf0yxplPn5RlZ+32p/i
	 Ty/cXxRjB+4VrZW2/dH81KqVlvDIeT/3C663eNp3hAL00/UUIRWOvodaJjOiaqc/pO1gR
	 PUUQhnFCce7nBzUx5w7pJysnCpqeBgAuhMR36G/b4dZdPnVuPy6QCHQeU7ZONp5t/TbEM
	 kkUzmwGGpE4I5tbcD9dmISeElpI0Uh1TxYEJZuTGCMxnFraLsiCTv5qluN6jX4fpUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yz6fUg25;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C24606A31A;
	Wed, 23 Dec 2026 10:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yz6fUg25
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1891F000D9;
	Wed, 23 Dec 2026 10:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022171;
	bh=lpcD/aEa4Cbmw4p2BVYRjkIOnibACiqtewYTQpS4uAk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yz6fUg25M2n2ne4SLk7JPZxkl/V20eqe7xtjKt78K8fSD0gs3FCXmul5NLVokNFbU
	 Vk2g5pEcdzgm9ovf+OdydwHNAzg1tszMvw9wlitWJyWdcmSkSX9LSp8HVXCjl6E8VZ
	 zEcmWzxdpLlrMrXHYm8tPanj0T3LCgPZNB639wHwF7sW815H4TpvJBRmfv7/ewLkKq
	 +KwfDsHUEFeV2oD2xfbC0JPr4C8GJi437fg3/6Wmu9QiOc1Vj0W8zcYqcviQH7R+l+
	 HtIKVD6zGJRf4rrqz69T3TyC2ho3roCFrxfA94S7FA0elgH/mEeZg0Cqr3he5VtDj2
	 iocZk1SO5yVDw==
Date: Wed, 23 Dec 2026 16:05:59 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Dominique Belhachemi <db@domibel.de>, 
	Andy Yan <andyshrk@163.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Joshua Peisach <jpeisach@ubuntu.com>, 
	Byron Stanoszek <gandalf@winds.org>
Subject: Re: [PATCH v8 3/5] phy: rockchip: inno-hdmi: Use the common
 Innosilicon PHY helpers
Message-ID: <ayujvK0G7F0ZBU4j@debian>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
 <CGME20261124095557eucas1p2c0a2eb2c433a7fdb2b9535674b10906f@eucas1p2.samsung.com>
 <20261124-jh7110-inno-hdmi-phy-v8-3-5e3008122cba@samsung.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-3-5e3008122cba@samsung.com>

On Tue, Nov 24, 2026 at 10:54:00AM +0100, Michal Wilczynski wrote:
> The RK3328 pre-PLL programming, its table lookup and its recalc_rate and
> determine_rate implementations are the generic Innosilicon ones, so drop
> the local copies and use the shared helpers instead.
> 
> The RK3228 pre-PLL sits at different register addresses, so it keeps its
> own register level code and only shares the table lookup.
> 
> The now unused RK3328 pre-PLL register macros go with it, as does the
> local pre-PLL config lookup wrapper; both call sites already have the
> TMDS clock to hand and call inno_hdmi_phy_pre_pll_lookup() directly.
> 
> The RK3328 recalc_rate used to log the pre-PLL output as "vco". The
> shared helper logs it too, and reports the actual VCO frequency
> alongside the rate, which is the value with the 1.4-3.2 GHz constraint.
> 
> The register writes, their order and the values written are unchanged.
> No functional change intended.
> 
> Reviewed-by: Heiko Stuebner <heiko@sntech.de>
> Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> Tested-by: Byron Stanoszek <gandalf@winds.org>
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
