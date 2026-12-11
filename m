Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965221;
	b=JO8q9RxpIWQwV8w0OTSJTg+WVsMiJsqbMFkEAh7KehnxNyuxlc26BuqHWM1lNNpmH3sl
	 29bb3IRt7wBxqYrSaPmZuKgAI9VZ7xIJwdq9BnraK70AJEAVfvuex2UPLx5o8ebVQQ4b7
	 pFOBHHn/WfPxe2Rfs6pZMTOqmz578jb9D2BX8XbSIx05EuuCSzPv/TletP6CuAXWBw1di
	 GW/2fjg8u4o4nRkycq/OXIGSUZgCD5y2Q20sH1eWT0KcO/wb2M67OTn5RsDE6MFmZQKWS
	 0uFlwVV1fBpJNY63FgvEHqCcc0mZic1Gzbu0niVsCxO9AynbcQQXB8qdtcCLiyuAWDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965221;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2FjyV+vy6M30rW90P3muYGxWF7vja35s+Dfhaoea77E=;
	b=5STXNcu+4Gq9hJkrTyIanu5zZxwgVbAQnNPg6KOwU4s0S1kOVzXF3/gOSzRqpzzu149d
	 NJuS9GfdoZjAgVmdk138pHGLhsOlLwmtP+1QEtqci+oXsXqwrRoPHhDT7SbFt1vxEFFAe
	 y4yHnYqwuuH4tReBRNPLQrPrdH2DDCahqI+LPl5p6Y1LomBMjbgw7SJRw3HGjg+tIrqAd
	 lJIpi2FVJ1YCT0q5NWsPDc4ECjbiPCxH7TPbXcB3WbIKPkZElUU5vHY4/DNpQ7veEZdA2
	 DxxqxSt3VI621jM7EpDngIz23OZSyRVy6nG5pPj2wqNY6qpFO9+fsBSI7u/YjYHeg3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqovHtDN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CDD60A2611;
	Fri, 11 Dec 2026 05:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqovHtDN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272371F0093B;
	Fri, 11 Dec 2026 05:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965221;
	bh=2FjyV+vy6M30rW90P3muYGxWF7vja35s+Dfhaoea77E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MqovHtDNxO08+w3Y14kF67Tr1SElg3whaG2mpzhsvEbh4USJLZOj2zW7RGY+iYxK9
	 X0hT6sJYbOqXpobrmGxGAELNYcRkUyPL2olcvJo2vq9stYRJJMED9c49kncC9SD5Qk
	 GCpDHB8FWQc3/YYSiK2BByKskjqxnRiF4t4E98evwIgrv5q1A45g9gT8uYDpgXDKL0
	 1xbEkV2Naxs6H99TeZuSUyjYX9c9LwxlnR5pSHLXuJdSfxCty0c3v9NWln1QIpiaBb
	 gggeMEi+c0jZEv29RJ6Z4kY4Ugp3pj2BsLz2D9/8AyXB9YRvFtfNiwg5PlUMu6pj4m
	 6xMHTSFD3r+qw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA923800449;
	Fri, 11 Dec 2026 05:00:21 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/2] net: stmmac: dwmac-socfpga: Add Agilex5
 TSN
 GMAC support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696521964.4077431.3799510272593781705.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:19 +0000
References: 
 <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
In-Reply-To: 
 <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
To: Muhammad Nazim Amirul Nazle Asmade
 <muhammad.nazim.amirul.nazle.asmade@altera.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, maxime.chevallier@bootlin.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dinguyen@kernel.org, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 21:08:58 -0800 you wrote:
> From: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
> 
> This series adds support for the gmac1 TSN port on the Intel SoCFPGA
> Agilex5 SoCDK TSN Config2 board.
> 
> The TSN port (gmac1) connects to its PHY through a GMII-to-RGMII converter
> implemented as FPGA soft IP. The converter presents GMII to the MAC and
> adds both RGMII TX/RX delays, so the MAC interface selector must be set to
> GMII and "rgmii-id" is the only valid RGMII phy-mode for this port.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/2] dt-bindings: net: altr,socfpga-stmmac: Add altr,socfpga-stmmac-agilex5-tsn compatible
    https://git.kernel.org/netdev/net-next/c/9974fd11f05a
  - [net-next,v3,2/2] net: stmmac: dwmac-socfpga: Add support for Agilex5 TSN GMAC with FPGA converter
    https://git.kernel.org/netdev/net-next/c/92c4366a7bc8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


