Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688462;
	b=E29YmBSRmJNZhc+pEvzP4/wlI4JbxMPfbclNQW0Z51yLs1hu4L7SBTp4BPDecUSXiTIZ
	 zfK5iEfhd6K7zAo+RSQ7A792U/FeYrxkvo5WUzSPfh3/DGR5Ts9SuH7jtVfJ1rz5Zia37
	 t2xKBa+rWKSLEzQzJI6LdKV09tw4Xt2wGAvlUzX4DtorlsLh0q3eMlbJjr+G4O6u0nhnX
	 k+kuL98ocS2Wm43tdfzh/DeDkGTxx2HWNcqfrgid/7kzg3aZokcnx29rVejjKNVPedN0a
	 +ypVZ6wZHGKHe4c5JtCHzwDZr5jrpavIhECGsqdkkar7L+izQ9oVEkTIP5mBm5YiM8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688462;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DQJA/ICmNe2pjkSgYiKsjoZ5kAXaWtKxGPv0SCOaQSY=;
	b=rG4OUq0ioRr7mZAblRBAa4yTP41t6N4Fqyc7cMpvadnMPk0g1ap6Y3OEFLP76imGGSVv
	 ZcrIsJk8aIbYT8Yqb5b3ZF2BVPRA0GtnDKFm6VHRBvQTiPK85UYdUKBuWMulOGQxW6knP
	 kL6aBdsX1zBvX+56kJ9zpmuQa9pqgIID/RLdQOd+/ffw4DRlABpVF8SynNmJA7A/croAD
	 Wch20Xl2060C+5V/FF1r0yBZ1d/bMw1KUsvrtBwR9u4UZpfM0st7QzVCcYVGFF3RJ769y
	 2mrLg0bnYVFhZFlUzDwH4Pfb//1JlufKRDNPWKwZuPT0NXCtWvf6t4Ylcjrht6/Tp0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=qFaeg05H;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A611F606A31D;
	Tue,  8 Dec 2026 00:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A611F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=qFaeg05H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=DQJA/ICmNe2pjkSgYiKsjoZ5kAXaWtKxGPv0SCOaQSY=; b=qFaeg05HrucEZuJ1qPV45BxsYt
	DoSv6oMtRGn9RXm9kZk0B7yFJwRG7o0kojG83M4Kb2qZCDTBKfkH34E2tdeNkDTtC2UGqqrZC/bSx
	qvq7eoElrgxJt1H3oANpFroLpiH3HQNM3y5ym4NmJX1mRSugyDRs/qYXzbPduOraTBrDkWyIc2FXB
	HckwZD4WLJXnXEzJ9XaZtewxPfpkjn1qHfkCvJCxpkG0WDO1b5O7hy0hl4Xy10qSLBf7rFX305t2E
	K5FmugGFSuA+3bXN1Ou18MFsz2fAREIeTEaIwKXPwVJaqH9UrNL05UpayDQe+4IwXmW17h2/CVf/Z
	gj0+QgIA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sylvain LE FLOCH <vantom@protonmail.ch>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: dts: rockchip: NanoPi Zero2: enable PCIe, fix the microSD sample phase
Date: Tue,  8 Dec 2026 00:41:33 +0100
Message-ID: <179668688567.2247511.5792162878962805757.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
References: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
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


On Sat, 05 Dec 2026 22:45:33 +0100, Sylvain LE FLOCH wrote:
> Two independent changes to the NanoPi Zero2's device tree. Both go in
> rk3528-nanopi-zero2.dts rather than the shared rk3528-nanopi.dtsi: the
> M.2 slot is the Zero2's own, and the sample phase depends on how the
> board routes the microSD lines.
> 
> Patch 1 enables the PCIe controller for the M.2 Key-E slot.
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: rockchip: Enable PCIe for the M.2 slot on NanoPi Zero2
      commit: dcd7267d63f2e54dd86e5794930126ad5d8a4008
[2/2] arm64: dts: rockchip: Fix the microSD's default sample phase on NanoPi Zero2
      commit: 263af02de48bfaa9207234fb77f571d9c630b17c

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
