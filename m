Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965211;
	b=r3RuexAs2FPfJXaMx6L13JMKodINvPT5WXNzOvj6XS64ZcBwi6ApcyHDew4gadV+bavL
	 i9d1LuQ2AIinSqc/so+O7n183r0CEyIlzAMNVaMNgeG7Tl+5dTemkXBR4Xoeu3A1PEtJo
	 5u3tz41IHV0de0+ZVLG0TYLN3EEvhjkDXle2bglUwKOUyf6G3R1GRpSO/3DhUiYqtguVI
	 e9qiqypZ6o41yTyxlxuxJhgBFXKNZw1qhVTRQqHoTf6MBsTh0Lr7kif7Oqgu38sekJ6pR
	 BuQm7Yalhhvfjo2+A29/nI/vxPQRDayZ1bKaw/SaBkMCy1ubwR/Ta9dvs0aHf6aq2ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=DOeeKABKwo0QsAMPHyOSJoO26/EuBWjgsIdXTsWBgHM=;
	b=tGo6eyWoVA6iRIc1Ywop8Lcb9JcUMMPWlqgIk8VQ1Sl4HVjO6Fvio2qLP/9KKpuMxnqH
	 n6t//lU+9oABJopXT5xvloEuiJnocVPhA1LdrQ4xlhVy6B0fFzuu7c+Ov2l/D34/ZIiFs
	 jTrkCjWMZWsMTem9oHBkGwS06pn83EaQFfAOkDytVGt0vVk8qKkobrWy2Ka4f9+p0ziyM
	 t9v+r2vT1olXG5NOKSxtFAH/bFh4wERE909hojevP6FUCnYYmcFlYV5PwSY1qzYroqKL2
	 oaIv3zc7xVH9XqoTiikoTAzXK9ZXv8bMLnaYnCr9mkptQ3K9mtUwhzbhJ9MARLa5HLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6Ie+1Wo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F62B606A32F;
	Fri, 11 Dec 2026 05:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6Ie+1Wo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF001F0093B;
	Fri, 11 Dec 2026 05:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965210;
	bh=DOeeKABKwo0QsAMPHyOSJoO26/EuBWjgsIdXTsWBgHM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=I6Ie+1WoP7coT64VyzbcC8vThF+xQBw6ZCP6XSUwy83E5Ok9bc+AFLVxhWhvaxefI
	 tw8ySlaYuVrsfjzhczq4U5Mf4jMA5MqQk3dXag/uPeqlaFvZN7WC9cuDKaUp9i2ASz
	 cjQjMqyWCtOWF5RMdYCGk87VAc1U90g1kAMhfTLlRw5vLjzAur9Cv1PYEQIA83RLvO
	 7Tm+WRdC40+Ts96avK9k0k6Ie8dhdW7tvVu/Cwc8nW+POd2yixeMMDcLjhl2zuMro0
	 AUuTFwDrgH86pgvT6ycr3Yph6SiZUE9cW/IMq3p3OvG10ct67Rup2kv7U38T2fMMzE
	 wrosN/pZDPirQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C6B3800449;
	Fri, 11 Dec 2026 05:00:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] net: phy: realtek: add the mass
 production
 RTL8251B
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696520939.4077431.9535835484366868356.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:09 +0000
References: <20261206-rtl8251b-v2-0-754bb4264ad0@gmail.com>
In-Reply-To: <20261206-rtl8251b-v2-0-754bb4264ad0@gmail.com>
To: John-Michael Mulesa <jmulesa@gmail.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 daniel@makrotopia.org, markus.stockhausen@gmx.de, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 06 Dec 2026 15:14:51 -0500 you wrote:
> The driver matches the PHY ID 0x001cc862 as the RTL8251B. Realtek's SDK
> driver names that ID RTL8251BE, an engineering sample, and gives the
> mass production RTL8251B the ID 0x001cc86a. Patch 1 renames the
> existing driver to RTL8251BE, patch 2 adds the production RTL8251B as a
> Clause 45 PHY.
> 
> Tested on a Sirivision SR-S5G3008 (RTL9303 switch with eight RTL8251B)
> running OpenWrt's 6.18 kernel with both patches backported. All eight
> PHYs report 0x001cc86a in MMD 1 and bind to the new driver. On the
> connected port the link came up at 5 Gbit/s, and at 2.5 and 1 Gbit/s
> with the advertisement limited through ethtool, and passed ping traffic
> at each speed. I have no hardware reporting 0x001cc862, so the rename
> itself is only build-tested (W=1).
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] net: phy: realtek: rename the 0x001cc862 PHY to RTL8251BE
    https://git.kernel.org/netdev/net-next/c/b2902351d87e
  - [net-next,v2,2/2] net: phy: realtek: add support for the RTL8251B 5Gbps PHY
    https://git.kernel.org/netdev/net-next/c/8e5415da2354

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


