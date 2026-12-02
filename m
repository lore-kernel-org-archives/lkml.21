Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796253280;
	b=Q3oX0zMm/fMIkoPiM2M0rKMJaaJ1elHxslM2NdAWfG9xrKhzCfXpDZKoNk/ARlvA2sCC
	 6nDojwi2ViipOLPcm5fLyPi9P4+dROdWXiVeLQXR8DiSbmrjdIqtyNI5dj82SIy1sIP/r
	 obU2ivzLESn4nhNSP1jsWShOe/IkM2pUkSOlgbliYVXW6yZZZFw1vzeYH1InCOdsS45wb
	 s5k3bdWKXK9qBcV/WPtV5RUOoGecNYsC615vcIx8SFTXOauCo0qyLh2q7iFEnMpoLMqlP
	 +CxNilVX5BWvUBXNUp4Tysj6eu0A7Di8CND/8pqVf2fyezON5l4KLxw6HLczjZMo41w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=udpA52sOxyV+6Fi+mQ0MIDgcX7U8Eo71UjU06tJKBHg=;
	b=EIvpEdV8sbhw/DSWp6NHoxfvOlFWyvJl6B29o1bZ9xaqNGfZEDX+8a0iJh2QPoZJkbZv
	 vpYOHbEG0utCxmk93pGx/ljRpEDB7mkTHD/BbiXr+De2EcqzzwNlkDn9sp+GVkTL9VaSR
	 YbUr3EvLpRiYKdjZr7FQbOt5GmUV2sGIItpRI6IJW7tHdRDbN0tGo0vE9+VYfkLqZHXUf
	 cyIg57qJclGOOiYNe4VYQB/Ix4vVekF1JO3ldk3E6ld3FBu3XlqV2zjNxZvqCM+LsiOTe
	 9c73CTLZ5Ix5LmcgSUC2nuFwLF1xX8yBJ610vAEaJq3cSV5TeahSJ8o9qViDeFcgNpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPw4SXrI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EAF606A322;
	Wed,  2 Dec 2026 23:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPw4SXrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAFCF1F00893;
	Wed,  2 Dec 2026 23:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796253279;
	bh=udpA52sOxyV+6Fi+mQ0MIDgcX7U8Eo71UjU06tJKBHg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iPw4SXrI+iArd8GDaeUWwKVdFlx5CgIMwwAHhddfPQqKGFfWtpWFzDMA4R1KE4ESW
	 04iSftQweG/4Z+w+WFBymmcfLE4OqbmD2MTpqqyqKKfuLYr9xsCLwWwUU08aMVoHpB
	 0rn5jUti1HMajBUHJaLY+dGPkDaJWLiURhOXZBKppWlptwsOt3MIbUIOmg+yOWQh32
	 N8heN8ZleAJh2UQUrjwWWXHYcpGL8lXxxO0b+Xjr84MWOHASL3PaOSBorM8JjU/X1M
	 ZBsBjcu+1GsHFf3IYCvZ7ZQ/0b+C0RaOaK27wAmp28deO58aI5nZh9G01qENKzwCuW
	 5F89mh751J+TA==
Date: Wed, 2 Dec 2026 17:14:36 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>, 
	Mahadevan P <mahadevan.p@oss.qualcomm.com>, Nabige Aala <nabige.aala@oss.qualcomm.com>, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v3 0/3] arm64: dts: qcom: nord: Add display support
Message-ID: <axCmNF-ztB3bdQja@zenbook>
References: <20261029034728.633495-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261029034728.633495-1-shengchao.guo@oss.qualcomm.com>

On Thu, Oct 29, 2026 at 11:47:25AM +0800, Shawn Guo wrote:
> This series adds the display and remaining clock controller nodes for
> the Nord SoC, and enables the eDP outputs on the Ride Embedded (eDP0-3)
> and RRD (eDP0/1) boards.
> 
> Dependencies:
> - [PATCH v2 00/13] Add Qualcomm Nord display and eDP PHY support
>   https://lore.kernel.org/all/20261012-nord-drv-dt-v2-0-a2ab9af954d2@oss.qualcomm.com/

Seems like there's plenty of discussions there. Please resubmit this
series once dt-validate passses on linux-next.

Thanks,
Bjorn

> - [PATCH v5 0/7] arm64: dts: qcom: nord: Add remoteproc and PMIC support
>   https://lore.kernel.org/all/20261014063953.549379-1-shengchao.guo@oss.qualcomm.com/
> 
> Changes for v3:
> - Tag the series with RFC due to dependencies
> - Prefix DP PHY labels with mdssN_ (Konrad)
> - Share a single MDP and a single DP OPP table across instances (Konrad)
> - Drop odd blank lines in OPP table and redundant comments (Konrad)
> - Link to v2: https://lore.kernel.org/all/20260920091930.2215803-1-shengchao.guo@oss.qualcomm.com/
> 
> Changes for v2:
> - Rename label mdss to mdss0
> - Drop clock controller DTS change from the series
> - Link to v1: https://lore.kernel.org/all/20260918013740.1355096-1-shengchao.guo@oss.qualcomm.com/
> 
> Ritesh Kumar (3):
>   arm64: dts: qcom: nord: Add display subsystem nodes
>   arm64: dts: qcom: nord-ride-embedded: Enable eDP0-3 display output
>   arm64: dts: qcom: nord-rrd: Enable eDP0/1 display output
> 
>  arch/arm64/boot/dts/qcom/nord-embedded.dtsi   | 407 +++++++++++++++++-
>  .../boot/dts/qcom/nord-ride-embedded.dts      | 124 ++++++
>  arch/arm64/boot/dts/qcom/nord-rrd.dts         |  62 +++
>  arch/arm64/boot/dts/qcom/nord.dtsi            | 264 ++++++++++++
>  4 files changed, 849 insertions(+), 8 deletions(-)
> 
> -- 
> 2.43.0
> 
