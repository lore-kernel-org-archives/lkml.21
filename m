Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267040;
	b=dAeupHYMe3QvNYEN4HBDE8MxpiXCeUSD4jxgMQS7Qo/aFoZPKtD2SFxuQu7ANK9nmKjY
	 S/oOmw1MJJtxG3/ODGlZKsGYlEakNSgrrPIQAul8d/q64KTy4SKrmuXctY5TwWSiuZ+tT
	 5bDU/0S/QAd50+ZrnBGAm6XSG1wAEXckaLJnlEReDVmvYI88LoLt3+2VYB10Fvz2i/OVW
	 ocWamCFxzAg2LRCpBlJRJQ0nNwEbpvyXiM0lw3U/diSgYYiwtiGY1z2q3howS7M47JLTD
	 C5yWZlmVM1EmctXXpTef71W4/CaTmNyNHaHYi3vY9W3lGuhDthpQS9KDezJGcHAmqlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7uxhwLUPyFM+X7XsC3XVymACnGOq8rkEwBt0GL0U2iE=;
	b=WNftoNWpK7+s0f62siVtuPxKdpwyhwGb2NCHI1bRmATAjy81mawgcL9KppJPPZ1sghwc
	 GfMm8EM4Se05LzhJCWNkChg+6W3Qbyq3CEFXg0FuYOYd1QrmJoEurHk0r+gzOTtPS8tOV
	 jcdVxx/bIvxa2+Eyuiqb4PuOHAcRj6pq5HiU/aTYX4bcvUTGrqWD6OtKd1o8KbpsONItS
	 vgpR0axFtI6eCWcLyZ7mto97CCGXC1u7xOL9fh7ohrg6wz7W3gwc0nucpDJOkKlPBx0sR
	 F6XEA6wAVE7l1JjDVmUjiA+yjo6wgwC8CquSkHFKAqRikf9Dvs+PpXTocQoz62x5edg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4bG785I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD0C606A33A;
	Thu,  3 Dec 2026 03:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4bG785I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B57C1F00896;
	Thu,  3 Dec 2026 03:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267039;
	bh=7uxhwLUPyFM+X7XsC3XVymACnGOq8rkEwBt0GL0U2iE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K4bG785IhbVIkCmhgfjW8w7ayuBw5pFugoaSQme2Zb+IzD7bsdNky0DwyVENDKdPn
	 uYTp5cGW30KfPag56p+IaXl70EOA9hNMr80r0w0c7K//vqZm/1G130aeTOjgFLIo+i
	 YR6D65XeQORn0f52UdlltRVAue2qBay8vZtXH7PbVp4m2ITpT1OjUX0HjOzE8CG3nU
	 ApHgLKJQW0ll0PDdDRYFgbjRH2EvtT54tDo4GUup2q/7YKWhJElj68kX8bX88GhLku
	 rU+vnXMbSUcU4eNbP3wTFuNm+CbxBAGLFQYyr8icsTTG5FbANykTrAgIx+H6z5VNfB
	 Uakdr8dlcabYw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Birk Skyum <birk.skyum@pm.me>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] arm64: dts: qcom: Audio fixes for Snapdragon X laptops
Date: Wed,  2 Dec 2026 21:03:35 -0600
Message-ID: <179626702993.392760.3569308665404103737.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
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


On Tue, 01 Dec 2026 12:36:36 +0100, Birk Skyum wrote:
> This series fixes two audio issues across already-upstream Snapdragon X
> laptops:
> 
> 1. Route HP OmniBook X 14 internal microphones (VA DMIC0/1) to MIC BIAS1
>    instead of MIC BIAS3 so they are powered during capture.
> 2. Add DisplayPort audio playback DAI links on the HP OmniBook X 14,
>    ASUS Zenbook A14, and Microsoft Surface Laptop 7 (Romulus), matching
>    their upstream topologies in linux-firmware.
> 
> [...]

Applied, thanks!

[1/4] arm64: dts: qcom: x1-hp-omnibook-x14: Power the DMICs from MIC BIAS1
      commit: 48f6d3f3384e618e73891ed64850a91454e7be06
[2/4] arm64: dts: qcom: x1-hp-omnibook-x14: Add the DisplayPort audio links
      commit: 144f1820e335fbc413b83774fb04be051eec3b25
[3/4] arm64: dts: qcom: x1-asus-zenbook-a14: Add the DisplayPort audio links
      commit: 42fd73a55362dd5d70cf0e0f2b2187546ded7d64
[4/4] arm64: dts: qcom: x1e80100-romulus: Add the DisplayPort audio links
      commit: 496e14cd12222da9ce4e065358939b22ab482334

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
