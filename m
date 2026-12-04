Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397243;
	b=c2Er/lt8BGzhJ/Nm3veZ79Kl1CzuqV7Rc5eue3DhHsXndR7dhpQdIlrGeqRBmaBSm05p
	 gjN4qPvACc5ft6+PD6AgI00sm/HjXWQWd+fTBi4VwQU8KphJW5juNWUmwg2Fg6X/Y4Q4+
	 j8BIZ9DpBfdCf+evJDL9xE8TTNad9WRJ/USFKblyFAL/bl1/1+GIClHGRUHBY5jUgypu4
	 9GBZ6sHkj8T1GVGR/aZUifq0yGaS6sPQD46KZrLE9b3wyZqfblyWAeViEWQWdxgyAeaPM
	 3d7HYixWMllF3fjPI3xGkBFKcYQnu0uc+/u8SOAE3Om3K5gQv3gvNtZAXcEDVrgwE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397243;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ro3Tm6yNJRTcZsNRWEOdD9y3lKJERLZ1nD/kvOhpKd0=;
	b=yzAn2wwgtCLgih1yP77o9VIA/0/JF9zzZfkexE643FNmm25ygfFmTD+9eV9h0Lx3c9Ac
	 R29hcXIb8uBziiAd/rtM/xBF/IRjgJz7ZuB2JndX1m3nMeR8TmBp+CtQ5oVVZS96Fsnlp
	 hLkZcm93GU2GCX08FCUd2VN0kJtFPSlRL2o5wpv0L2GOhSolQGDY09dGzN0j6718bUptW
	 Qd8rKdUPrN4iWm3joQPkWYD7lVntLuFClwUcoU/XAiBvEa9teZfYDzc0C/n514bUOTG4Y
	 oVcj5KyzZovwWcZaK3sDqlObNsFi+36FDuIirMBhVAM6b6J81anYrCD71IJGKuUj41w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEwCvrhD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07058606A322;
	Fri,  4 Dec 2026 15:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEwCvrhD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB9E1F00931;
	Fri,  4 Dec 2026 15:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397242;
	bh=ro3Tm6yNJRTcZsNRWEOdD9y3lKJERLZ1nD/kvOhpKd0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lEwCvrhD0TYq/ew+oMCWeKaPWrjK8M848d0ySfZnLP6hprWT1D39BhoO//JtXGufi
	 CWMsN7YFvckm8vvd6AVDwb+ol1MxuarX8AuCLEycQWOFTx91VqSsXEiG21PKAWwaft
	 Kh0CGWMb80SObXETr0O0DjzW+xuKNlf30kXnLI1JFlveXY2btEUppmFzSOb74fd+zg
	 ggGi5dR/tcM2q+H9o5e53DBZ10e+LaE060/aleMb+6pbKJn0mkam1PKlljv5m9GfHL
	 pBUs2i9RxADF1X33QigP6TsC8ZmfZnCs3kBDiOA8gGP0Y1QsCwgf1wGpYmA+i9VB1s
	 e5j/AqW+XPSpQ==
Date: Fri, 4 Dec 2026 09:14:00 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gary Yang <gary.yang@cixtech.com>
Cc: neil.armstrong@linaro.org, linux-phy@lists.infradead.org,
	mani@kernel.org, linux-arm-kernel@lists.infradead.org,
	fugang.duan@cixtech.com, krzk+dt@kernel.org, Luo.Liu@cixtech.com,
	devicetree@vger.kernel.org, conor+dt@kernel.org,
	linux-kernel@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	vkoul@kernel.org
Subject: Re: [PATCH v9 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Message-ID: <179639723952.3252837.11488581653328622290.robh@kernel.org>
References: <20261204113906.563606-1-gary.yang@cixtech.com>
 <20261204113906.563606-2-gary.yang@cixtech.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204113906.563606-2-gary.yang@cixtech.com>


On Fri, 04 Dec 2026 19:39:05 +0800, Gary Yang wrote:
> Document the USB/DP combo PHY of the CIX Sky1 SoC. One PHY instance
> provides one SuperSpeedPlus USB lane and up to four DisplayPort lanes of
> a USB Type-C port; consumers select the part they need with a PHY type
> cell, using PHY_TYPE_USB3 or PHY_TYPE_DP.
> 
> The PHY performs Type-C plug orientation switching and USB/DP lane
> muxing in hardware and is therefore described with the properties of
> the common USB switch binding. The plug orientation is switched through
> the S5 system controller, identified by the "cix,s5-syscon" phandle
> followed by the PHY instance index.
> 
> Reviewed-by: Fugang Duan <fugang.duan@cixtech.com>
> Signed-off-by: Gary Yang <gary.yang@cixtech.com>
> 
> ---
> Changes in v9:
> - Separate the port descriptions with blank lines, as requested in the
>   v8 review.
> 
> Changes in v8:
> - Rename the system controller property to cix,s5-syscon, after the S5
>   system controller it points to. The previous name read as if the PHY
>   node referenced a syscon of its own.
> - Drop the redundant type of the orientation-switch and mode-switch
>   properties, which the common USB switch binding already defines.
> ---
>  .../bindings/phy/cix,sky1-usbdp-phy.yaml      | 150 ++++++++++++++++++
>  1 file changed, 150 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

