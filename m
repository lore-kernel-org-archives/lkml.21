Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675007;
	b=XnB1E1u3MwaNB5wTg7ktkX4FKg6+nQ6M1S69lzOy9CUYZih6yhCLT/206AUbzN+Uz/cf
	 AglmFcF7+WRnL88bds+B/hx8LyY6adkNxfoPc0UB939+ThxdkjYRTj8Ss0AuSHT/ySIdj
	 ZE9pnCnhNOnyGRif6SfnBBlVTF5QX6traaRldH8HsCMEb5ztYVi4R966U+4VuGBdV6cLb
	 kFkkZe0R7AEQ6LjHo+iPyBGDoapv3IgIfFZ86pGKLPG1+hVTDwgJNn7gdr7eK9aXMacl5
	 3JAI0Sc+yKY16ys3QDDuVCs50045W7UaCrCoLibPXFRY3z1G+1fs3jUcAR2mXxsL17w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=S0Bkpc13/Vk0SdeAUdt53EId82E0weVJQMJ4dfzg7mc=;
	b=Ptf/86P2yCL6tzDn+UxVyKUKO9/+QotRgq9zF9+g0v3iOyuAe2FcEXhNpGGD7eFNNfTJ
	 MDT3UEWEvQDtD+9HYWPLV2dzC2pv9k1WEtS9Vu9Dg3/CUBzZulFETLLa/LzwaIcteHF3m
	 m8ONp7w40xyzuArHBmCi2R5X3mcgVrOg51DU93m+RWNjfrm1Ns4ADgWTGeSvW+b61Cr7o
	 Bk4CF9g+1z/Z3J4cQYjfm586Y+ote+OHxqCQgWRwjk1JVTBWevAO1VCC5syz49Y5sRp/9
	 kI3frPmWk6Aq8G4mfXI/5DQlU9CZFnSGtdSS2jRbayjxERfjU2/EBugZj48p1Bx/aHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oP2+Hiao;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD51606A32F;
	Sat, 19 Dec 2026 10:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oP2+Hiao
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE11E1F000D9;
	Sat, 19 Dec 2026 10:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797675007;
	bh=S0Bkpc13/Vk0SdeAUdt53EId82E0weVJQMJ4dfzg7mc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oP2+HiaoJU+iFQOxuPWiCiB5OEOHdbQ/3S7pkJx8dlmTp5fb5Z8NrjCfLhlcHr7jt
	 mBrJXRIFlIdEXWMr8sxVYAGLJLSMRkfzIs8YhMqY/KUm1BCrWqVTbDCey/DPWz4a/Q
	 3fP8FPY58XTJYXuaAxxu+2mSUxtu9ggr4kp1qPFzcF71IckZkhnv3CPzQLeN0eSZLn
	 n3q/e53NjJzfn/Xcv+s04k807y9fjy8L7wuhYjkhIPWLA3gNY+N5YQ08CtGCN9s9Hv
	 FNOfhDDjkG6nSO4uq/SAajqlfmbKab/n3afZ11PMr5n1+h3djLcak9cN2ebMxTNObN
	 CDvnZBRFWuQpQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E20D13930B20;
	Sat, 19 Dec 2026 10:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: phy: mediatek: add LED polarity support for
 MT7988
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179767500551.2248921.3858803677768247393.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 10:10:05 +0000
References: 
 <gf65re3MhJh6eIAiPTwnrURhbPOcakgfN3eBmqb6I6zzulF2Efjj8xQzbnjpy3HJhUfjCn_16eE5vI6Sp0S8x-L9JsvXACyQdm2F5d0oUjY=@proton.me>
In-Reply-To: 
 <gf65re3MhJh6eIAiPTwnrURhbPOcakgfN3eBmqb6I6zzulF2Efjj8xQzbnjpy3HJhUfjCn_16eE5vI6Sp0S8x-L9JsvXACyQdm2F5d0oUjY=@proton.me>
To: John <therealgraysky@proton.me>
Cc: netdev@vger.kernel.org, daniel@makrotopia.org, dqfext@gmail.com,
 SkyLake.Huang@mediatek.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat, 12 Dec 2026 16:07:42 +0000 you wrote:
> From: John Audia <therealgraysky@proton.me>
> The MT7988 built-in GbE PHY driver sets each LED's polarity at probe
> time: LED0 from the bootstrap value of its pin and LED1 from a fixed
> mask. Boards whose LED wiring doesn't match end up with LEDs lit while
> the link is down, e.g. when a strap level is set by a resistor rather
> than by the LED on that pin. The generic DT "active-low" and
> "active-high" properties can't correct this, because the driver has
> no .led_polarity_set and of_phy_led() then fails the PHY probe.
> 
> [...]

Here is the summary with links:
  - [net-next] net: phy: mediatek: add LED polarity support for MT7988
    https://git.kernel.org/netdev/net-next/c/2948500d2b3f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


