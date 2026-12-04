Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413357;
	b=hYf087Mlyl1cGqZWsq24JHrWA5TgM1rFXXLPYUtP3GVpKOWcmhBi3/fG8cqW3OSBBJ+k
	 1FFgCy/mqiipqJEEdmu1MEyWEhmaEeS+RCs1s73KrhReQApe1O8OzZvMj9Qb8xNTJjkoj
	 iDLSioM9V4dzCMm0v5siNeTi9x0oL0PmilQm+ZniEnYiQH101bWWQQbCI9lb8a40Ih1GH
	 W401zpSTmGTZ6r5J38CTbD/fJFILXHs4SRJu1Av2nJWSYo5sfoUqipafJuLPn4j8N7JWQ
	 iuDLlA3nrUNgfg3o8MQz/EFyaqspIeqxJD2O9rXhyeU5QrZieaMFOeTCnLS37mhZ2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G4nIPE3re/tnYLG8VM/NcrdpMIVwTrLAh/mDuh0SzaM=;
	b=SdveOSVifMS1Y86aMd0OymLyoZsN0Lrxv0SY3yLLjcFVssP9SJGxsYyZqzchXNP9CiJi
	 6NBtcKyXj6q3l2u/uXvLzchZ2RA1LiTMn9mAMHBUhPDAg4wo8CYQDhTapibo3Tm3xpFQV
	 8jCT6W5rtvKiygw4IZOB5+t5ty74mCe/PhLb0lMvgk1nfGjGTr1T0F6987Kb2P9d/xuS8
	 pkiCOCXmJ+OGYTbllHn+IcRFQT9jSi/Wo6GNoJy3s+da25FnNGdZhTqr2x7du8JIK8TXu
	 HXXvCt77Fksd145VGvL8NBvatOiH0ucP4oMTqDtBGvjC6qVCHg8u96HkKcRV2ka/19w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKGmLHi5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB7D606A322;
	Fri,  4 Dec 2026 19:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKGmLHi5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 829051F00A1C;
	Fri,  4 Dec 2026 19:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413357;
	bh=G4nIPE3re/tnYLG8VM/NcrdpMIVwTrLAh/mDuh0SzaM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fKGmLHi5nqhYrjt1RgAhbWpYo/zb6lsFxPljVeK7OeLauHostrdZv1aYi2GOFRNtA
	 ldi8M00FHdL3qgtmc/h0jHkqbHhYGwwUAREBmzCezMg0AXIigXYn1hTbiDINObgnxJ
	 2kQsKRnIFe8lTYp2QZVwSVjncJGF7qXdxWpR//MW4mxKAehISxpB6Hw8j5iT2f6s+F
	 AcWQTscTg0W2aPyGOC7pkrtehtOhAYKm1g2gZDQNj4T8xSw5a2R0TrGu4xE/HlUo/g
	 wJVDy7lbSRj6Not9jrCQUEkvQdSw3pRJiFcgri9goDD9ZLS3qEM1qj3soo9IdEnevk
	 sWte+ZBBzJgfw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Karthik S <karthik.s@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] arm64: dts: qcom: qcs6490-rb3gen2: Add HDMI and DP audio support
Date: Fri,  4 Dec 2026 13:42:12 -0600
Message-ID: <179641334370.1124094.5221106521111930616.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261026132517.1133138-1-karthik.s@oss.qualcomm.com>
References: <20261026132517.1133138-1-karthik.s@oss.qualcomm.com>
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


On Mon, 26 Oct 2026 18:55:14 +0530, Karthik S wrote:
> This series adds audio support for the QCS6490 RB3Gen2 (kodiak) board.
> 
> The board features an LT9611UXC HDMI bridge connected over secondary
> MI2S and a USB-C DisplayPort output. This series enables audio output
> over both paths:
> 
> Changes included in this series:
> - Patch 1/3: Enable secondary MI2S pinctrl and add the MI2S dai-link
>   for HDMI audio output via the LT9611UXC bridge, and sort wsa-dai-link
>   to maintain alphabetical order
> - Patch 2/3: Add #sound-dai-cells to the LT9611UXC node to allow it
>   to be referenced as a sound DAI provider
> - Patch 3/3: Add a DisplayPort dai-link to enable audio over USB-C DP
> 
> [...]

Applied, thanks!

[1/3] arm64: dts: qcom: qcs6490-rb3gen2: kodiak: Enable secondary mi2s
      commit: de9392271abd86d1d1870054e1c8435a7258a376
[2/3] arm64: dts: qcom: qcs6490-rb3gen2: Add sound-dai-cells to lt9611
      commit: 3a81bb6534c09b68545d59d4e435bac66fcb38be
[3/3] arm64: dts: qcom: qcs6490-rb3gen2: kodiak: Enable DP audio
      commit: 0b3376ae656721ab1bdefb3f946b92a306822bf3

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
