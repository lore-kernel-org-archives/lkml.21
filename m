Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530811;
	b=tsWlKszcWe1J4AdlEsM9hsxj2bJfAfu4asOXA8ovmT88H+yoeYSyjRGzvL5JvBW9fErH
	 2cvCuTYoyz9VeNyCmGMa9Gj6XRggm6iEJ3cbebbmr1gkVhzubK3ypt159I4i1rp2Cmg3p
	 QlDHbr1ut9z8U6JKTHA2E0hJ904UfgRPMM/xS6B6UFHzPO0VsHO5vISZY5cLlE9Vv+/dY
	 m5dLInOoQJKMDF4NS5R1c8j7e7T/qoLfJHqf7tbBm9QzDE2zKZvDfRxYRrdqbLXVZNAph
	 j/IT1z29WfuA5P+G+3GYrZaoeaj9S6onYC8FGzJcbVZuaPjGtEq3gB7PAXXPesFa5Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hI61I5umAmA27e9p5J6gBfia0ZcTUbt0P3UwoSNexQE=;
	b=UHWhfGevUWo2CSBqOnrawqLfLxCMrCs/XmPTnVJ2aH/sfoB1hpi9CizlKbp8DnGu8vqq
	 i3/nWcTGx8hBinJd/viqNmg2MmO4+KSPfIBuSID7izW1kuCf81gtByfy/2duzj+V25K1f
	 YPntY2ZRZuUh1/lnFchBEliviLB4ZPD4lO73jaHw629YP6DdD5JFiQS3SZgEG9IKIBNYn
	 Wb9I6l3pE2ahzS7AQ3bGesD56awXZk6oknPmmJRmiigL5mtEiFXCq2w2ZwuJlqO8I64sg
	 HDdlqSXeXKZKcvgh1VeHLOBcG0dyW369vIb4ggewoxcUCP/lJxZavG4+hwI/Pf3qh5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibX7MK+d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37DC606A338;
	Sun,  6 Dec 2026 04:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibX7MK+d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6510A1F00A13;
	Sun,  6 Dec 2026 04:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796530811;
	bh=hI61I5umAmA27e9p5J6gBfia0ZcTUbt0P3UwoSNexQE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ibX7MK+d9rZP7r6PB0Vtl+Se9GIC5gv6ToHg88blRoZpnPgdOHbi3LhFypsM8zJj1
	 6nJI64TLyOPhEW3S+Q1QCra06wN0rNL2r3qSOfev32GyTfEznKIAMOBMk6ul63+PXF
	 Fcrf/6h4GdYnyS8Glcn1mw5cZOHlG8lR03noyX7UMbVNSM8cPBfvuyMp7kNspnEasm
	 r625j8Sirxprm7XFXV0qUHYffLjnYWH4u8XQtdzoE5DXlG+EiYPfmWOTEMdTPNWjvY
	 CxiL2IRfR5kg/rfCfMBpygismBFVEWIZmClguxVWUVttrvng+JFvR49cHnG9vDEe5z
	 +pq87UiJX3rIw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599ED3808236;
	Sun,  6 Dec 2026 04:20:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2 0/3] net: ipa: add Qualcomm SC8180X (IPA v4.1)
 support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653080989.2477196.7682396645541444082.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:20:09 +0000
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, elder@kernel.org, linux-arm-msm@vger.kernel.org,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, krzysztof.kozlowski@oss.qualcomm.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 09:14:04 +0100 you wrote:
> Add Devicetree binding documentation, IPA v4.1 register definitions, and
> SC8180X configuration data for the Qualcomm IP Accelerator v4.1 present
> on the SC8180X SoC.
> 
> Register layouts, resource group limits, and shared/IMEM regions were
> cross-referenced against the downstream Qualcomm msm-4.14 poipu/sm8150
> IPA v4.1 driver and SC8180X devicetree definitions. The corresponding
> sc8180x.dtsi node will be submitted separately via the Qualcomm SoC
> tree.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/3] dt-bindings: net: qcom,ipa: add qcom,sc8180x-ipa compatible
    https://git.kernel.org/netdev/net-next/c/46cc04db0cb0
  - [net-next,v2,2/3] net: ipa: add IPA v4.1 register definitions
    https://git.kernel.org/netdev/net-next/c/b6515b7ef3c9
  - [net-next,v2,3/3] net: ipa: add SC8180X (IPA v4.1) configuration data
    https://git.kernel.org/netdev/net-next/c/294cb48bac47

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


