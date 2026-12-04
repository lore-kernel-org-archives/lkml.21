Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420440;
	b=yJTvvbibLqtZfM+X3bbSwdQTVgcw3QUu7M8UsWcSFBDaysJu/D0wu2DU/MszOra3qesG
	 /18KwmDS4GVWwz24bM7MZ/1X4M3FxtD7qac7nSBf5gLRcq+sCP8gH3tZ7jURWJugQdQXE
	 syFllrbRxAiKUboI4+Swgsd54GlFsFFf8vjFRTsXC+06LYa16nNniAq7Sps5tGZvLO+lq
	 HQiFOYWDsQq1+0R/0fHTPJaz74HvAy7Y8v6/2neB4OlmhMNIivbkvDSV6/DzUH/eSjZXh
	 P0N2vfJGzDjWR/2CEZ4h2Xft+lys/6TmEhBHBOOciLlpWogdrK+fyNBETlvAMYQzeJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=E+Nrxr8UybpOYwb9obrM95HLgeDYeRR+vdn4waiz1sM=;
	b=ZXypeFmskI1ssnOfLMB4LVOeAvZckqTFwP/YJb1QHsB6AvZuTzogbpIx5IAgSpF391Kk
	 NGbP5yX7A7Fny45TxOZYh3wJS7JqPFV4gyl6ey0DQTsiOB+i7Iw3hUHydXkr3Cz1zMxjD
	 qkO/FoBPDVD9RTilsc/nhPu33Knk8Pld+pReBvcy5GQqJ8B5+PwS9V9LNI8um1aQiC5eP
	 zJY2Fbsmep302LzPihW0w6+3csrd76NTl43ZdMUjqb3TbnTt65yheMOpa3wqGJNZCkT7j
	 HWbj12c1A6+tuSKcUI+yclaOIWrmvwouxR+Ew69b73FAndJYfB4XP0SPs4l89ZnbYlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHGSiDDs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FC260A262E;
	Fri,  4 Dec 2026 21:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHGSiDDs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776C71F00AC6;
	Fri,  4 Dec 2026 21:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420440;
	bh=E+Nrxr8UybpOYwb9obrM95HLgeDYeRR+vdn4waiz1sM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aHGSiDDsFBdymXgXOzdH9Gk/yxIUJ4nLUmLZIEEAqMBc8DpxLB18nI/7E/zfycB/O
	 qFWtaL0LAeWjJ9Jq9qggBZJyzn3UQNDtIZpg/bLk/VkxplzH6P5enQQXEiZBIend3n
	 sxyY+GFLegON+XrlNRdoFkLAdkagXn8D/ud4ZuEMlpjTaE+CqwAxV+Us9QrMkeH+Pu
	 8UIr/h8tlFXVthclN0awhW5jJ0Y5m54aaV8/0pukz9hS77vTwceiUIzcVq8h2wvFku
	 r+nnW7kaZk1VhRtciVObu/MzKJONjwkFT3TwV5tBEGE87h7BzWYMlGTKgRhV27wLw5
	 u6OxCW8e6E6yQ==
From: Bjorn Andersson <andersson@kernel.org>
To: konradybcio@kernel.org,
	abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable DisplayPort
Date: Fri,  4 Dec 2026 15:40:01 -0600
Message-ID: <179642032029.1328189.7661772925196560512.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-hamoa_come_dp-v1-1-a77597e29e04@oss.qualcomm.com>
References: <20261112-hamoa_come_dp-v1-1-a77597e29e04@oss.qualcomm.com>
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


On Thu, 12 Nov 2026 13:44:18 +0800, Yuanjie Yang wrote:
> The Advantech SOM-DB5830 exposes two full-size DisplayPort connectors.
> Both of them are driven by the DP0 and DP1 controllers, with all four
> lanes of the USB_1_SS0 and USB_1_SS1 QMP combo PHYs routed to the DP
> connectors, so these ports are limited to USB 2.0.
> 
> Describe the DP connectors and connect them to the QMP PHY DP output
> endpoints, enable the MDSS, DP0 and DP1 controllers, and configure the
> DP hot plug detect pins. Drop the mode-switch and orientation-switch
> properties from the QMP PHYs since there is no Type-C connector, and
> switch the corresponding DWC3 controllers to USB 2.0 only.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable DisplayPort
      commit: f105660ab4a2db9bd3eb91b5e58ef3f09f5f42dc

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
