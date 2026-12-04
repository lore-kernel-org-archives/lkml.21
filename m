Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413372;
	b=P1JKeeoBrWhNuM9oJaoX8TBO/iiCBaczJBeruwqPA9QVc8T8k7RKY0Cf3ewCOq5Ws5MD
	 n3jK+KIopl7RVyVBnrZ7WPxitGQYl71oVHvkOeWLtgw4nsgyhm6dOdOTOYujN6OYPlBMP
	 /GjpJS8Jko+Q/1OmgVLP/tugauLRLSLjyrLWn/L+CfmT7jD5xQL9MUt1eh7sYvLjvF7UX
	 h/b0Kntwtl6gAW2X+rwMS9SkpvTj02uX//bRQ+PxquAB36JdOiGDPimsOVzrahnTN6ato
	 IlfPyzwhjhJDd/rd9o2RBLAjPWT8GLCdifME3dryYFNyu1HuvIF6wGCW1RUr2SFaIvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3KEIlWtnYhAx6DSRxY+zc11ZCZt/Z/vkldh3OysLfpY=;
	b=ArSlouobBCNpzk4BCBP2cZYLALgIhbHe2GU2ybFLX/hS/r2Tt0dwx2lyWWtxZ6T+6Hf+
	 KEWsXjVknMyUZv+C510bZ1aLXhjisWkSvvfci8MLigZl1az11GbjK5duArHksD7hqyzeq
	 ClIw9T4L2Bp+WUOYwUkoRJiVvpJW9z2ZQeb623HA5aNtGfbv0bqbsFixbxzYviyDpnbJC
	 ya2tyRF3QUiNX5Meye8NMjMCeukwy9YRnZ74EvPegaAlzcNCa2qZGBBX+UgQw90MzGB7p
	 22YL1zR7XniT978WO0vku3eG4rKyTkSHWO6u01YISzyVl5jI/Avw+bUNsRN5TTHlHPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNMVjuh2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152A460A6F75;
	Fri,  4 Dec 2026 19:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNMVjuh2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1425A1F00A25;
	Fri,  4 Dec 2026 19:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413371;
	bh=3KEIlWtnYhAx6DSRxY+zc11ZCZt/Z/vkldh3OysLfpY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nNMVjuh21myY2/N+RkTTeOePriptDZC79EGKjcDUfDdMXE6BGcHzvK/2Hg7ZeROLp
	 w0tXiQwuilrnkAk5pFXtKa6tYDMzqUQiiIWlH3vY41QHrsN8jT3eAbq2qXFFuTSdQa
	 SCR9xV6e13SMM/R3LdturApx4LTHPJkJXYdIeSJkoE7InyfwLri7IoILEC3waGts8M
	 kBsJu45IiRtSLI7XHTxM0kZZC7GsPQ+sPLNSX1WIMgE8g1SmYICLtNOKrw/nwJIPOz
	 IWBEIqpzpqH7x3fMPKsjd1RjEJC11yoZUmfRaotzOr/TrXu4YOrgUfsXTHgmg9JRsS
	 XSOgA9A+MjzdA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>
Cc: Imran Shaik <imran.shaik@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	quic_mohamull@quicinc.com,
	quic_hbandi@quicinc.com
Subject: Re: [PATCH v4] arm64: dts: qcom: shikra: Add WCN clock to wcn3988-pmu node
Date: Fri,  4 Dec 2026 13:42:25 -0600
Message-ID: <179641334332.1124094.5137950993212139754.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261005-bt-wcn-clk-enable-v4-1-efc9f9be9119@oss.qualcomm.com>
References: <20261005-bt-wcn-clk-enable-v4-1-efc9f9be9119@oss.qualcomm.com>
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


On Mon, 05 Oct 2026 15:18:09 +0530, Yepuri Siddu wrote:
> clk_smd_rpm_handoff() votes both active and sleep RPM resource states
> for every clock, keeping them non-zero until a consumer takes over. On
> Shikra, the BT WCN clock was surviving on these proxy votes. With proxy
> vote removal on QCM2290, the sleep vote is no longer held, which means
> the WCN clock must be explicitly declared in DTS so the wcn3988-pmu
> driver can manage it during power sequencing.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: shikra: Add WCN clock to wcn3988-pmu node
      commit: 56f13745d32f63d5a4ad1c7f7966a85c9cde24ea

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
