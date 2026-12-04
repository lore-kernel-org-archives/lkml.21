Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413370;
	b=cMguc6QFKlw2txz7Zrol1Fmo+72MtgArip5uYdYW5P+dXC8YS7h7G2qxAgiP066FcMKA
	 FgP8B4bSqxOVhqER/Yc1dK5srN7bqS7Lq+TqtcOhuEj5BlMmFW4OTjvkKM1Ze/HwdiROd
	 Ln5PDzmaPTLCAZaizOz/bKyZpBCxIu7wvLozGIf4hl3cdnDULnY12AA3qrn+6PXYYxHYJ
	 UleELV4HGALojsYoj0wq+o/zjleg54hKush4+EA/jxYQm9OHywkX2XayTdU7pgA1gazXU
	 uibQLO0S6D6ZmYdB90ic/b1/jXj775ca9hxpdtaufyf4yiLOiPJxSwWGA4ftPpPrV7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NEnwZMGIG0zoDIpOz3Q61IZt2dHROXKxKTvMrEAoTcM=;
	b=nVpm++E0w6l5hTC040cWAtrPqFQ444REpfstQvLM2w9/qDcyAMCNJiErtXIicePeKKN5
	 8jFRsWRQCtpvOiDpmZUPhSDjkJv4dIvrTNdDYoGnSHI4CReCUorUOWDimo/gdqv5XHUqz
	 hud8DQo4Om/VKDX0tIT/hyM/2qwkyXMiqXS/hNgkgxmDxbrLQ+PpIP1ZVqwo/xJYPtokw
	 LOssSlNr3oUsXugAnA+drcMsVe7GYeuPWJW0E6memqfjyqhZkcb/ssm/yqOKfDiLMRb3l
	 3AcudiFjJ928rq1I6gvNVvb/G8PbWzjPNKvpAP6QgWzv7UiiSFe9ObM5+FdhdTqhYIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=On10FE5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2EA606A69B;
	Fri,  4 Dec 2026 19:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=On10FE5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211281F00A2C;
	Fri,  4 Dec 2026 19:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413370;
	bh=NEnwZMGIG0zoDIpOz3Q61IZt2dHROXKxKTvMrEAoTcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=On10FE5XzeXnYFYBbhIXk6icnMz+tEzsMdJpDdVjk+TmIQfiA3yfv2Xw51CbCekDp
	 8oV4xZAjs60gc7kB/9L9X3ra79Bnp6Mxo87/Sy6KLILuvCqZQpqsoKomHtvlFji1/Z
	 +IaIeqscmXT2yai1PDNBkKxyLqY7YOc9GksteoBCn8SlghH6UY0JVdGkIM+MCXhGw1
	 CTxFWMvn1Hz1xm77m+HAcP5mj1l6yDjUIjVBY/DfCart/hQFlPeM3jCOBE5RiIVYTZ
	 JUTf8duKRQHpZjaeTvFn80unyXOjsGRKu7kzBPZ5z1uqX6SkeBNquG0mCfg4a99MBa
	 u69cBIu5BLynw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	Val Packett <val@packett.cool>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm7325: Remove duplicate motorola-dubai dts
Date: Fri,  4 Dec 2026 13:42:23 -0600
Message-ID: <179641334361.1124094.470130527449575401.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261018211638.1137923-1-val@packett.cool>
References: <20261018211638.1137923-1-val@packett.cool>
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


On Sun, 18 Oct 2026 18:16:21 -0300, Val Packett wrote:
> Both v2 and v3 of the patch series landed, so the non-split dts is
> present alongside the common dtsi + split per display panel dts.
> Remove the redundant non-split dts.

Applied, thanks!

[1/1] arm64: dts: qcom: sm7325: Remove duplicate motorola-dubai dts
      commit: 156393a3deab21d21964d9e5db96afbb611dcb87

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
