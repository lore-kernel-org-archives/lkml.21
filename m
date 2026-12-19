Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711606;
	b=rtjM4MMBhUbRwzaxdbXVKN0/CJhOumB7Va8iNi5GH6WrJTc1CCSMAFlV24Sk2Sgym2wl
	 88oqdtpgo3zXaeiyRhap9mBWujvWH4ViKXqJef96p4dU4demYpoheQTHY4DnrL6kdK0Rc
	 ZQ1aJujTzs5tlQh/PTHvIA1DGw/FYWKZYgeBpDYFHvwapaLLEx7UGDZXfU/pM5AIVv72S
	 EYJ9Xmc1pUPQHWiHU5iY4lN4Y2URBKuXxV076xLovkqCezCILAOnoNRhmDInDFow4KQAl
	 soZSnYQZZLXezQQTeW42QRqAK3tBHf1xyfdLYt8PCtoGrwX/AvKgAlxdVZMaAb2BFCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=EKHVA16KoiCJ7FLmq9066R4Yy/gEXMHivjQsWIqbW6s=;
	b=SzvQZ7Dd9WBdI/z5LE7c+iSoTL71yst69/lv88UWRO/7ojib33yBPtqD3uXZ3NsEEEXv
	 6vGkHiHX0DHkCBLsq0OHhKkAlfwpPftEsFu/oN2t6A9LFTLTRABJOW/CVYHpIOwg1bFwq
	 eEFOf1tHDro3xxIl+i5vV+pMoFfbYba8Yq206cWuoxI74AWsDrHDsklwmh0p91qIuEnzj
	 RnAWNPu1/0nMpvEo/hN0bas0BHXAlRjrnv1zKQV6s6XHUNgaKupkxa5M5ho/QTFyRzPP+
	 4oDo6ZaTXNb0/Y+KlFNeFAuzAzEY/sSCMitrHqnlDzyUyPuUapcI5zLD42aDj1O37ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BclvsXK2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA8B606A332;
	Sat, 19 Dec 2026 20:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BclvsXK2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01F7A1F000D9;
	Sat, 19 Dec 2026 20:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711606;
	bh=EKHVA16KoiCJ7FLmq9066R4Yy/gEXMHivjQsWIqbW6s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BclvsXK2ccXuE3iTopB+C2NE5bU/Ru/6WgxViNaq6u1LPdVeP8KkAtiaHh4mzrDU5
	 TOXZCfmeEtfGicgyY+EpwuYoElQqkzztszV/nY0uw3Slbl0xW/VllN1Du0WdSzBNcA
	 Rh932qvLg479d5pWW8nGY4ky7Zgzkw1e8fvX7in7/yiB4uBytC8dMeooPjKYQibbl3
	 hqMh0tmj9HZwLRbKaax10ArJlD7fQSVk8tMrLWlUtYVoj74H39Z5ptfjqeGQz79hs1
	 YCztIpuJqRJ+J1N3Aak5Wgi3pP+9asrUzXEu+M/ZG4bFJcDS5buNSgbk3myYEYIcI4
	 V+hm2oq574biA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D2039D0C9C;
	Sat, 19 Dec 2026 20:20:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next v10 0/7] net: macb: implement ethtool set
 channels
 count operation
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179771160475.2462438.6459459948826899417.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 20:20:04 +0000
References: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
In-Reply-To: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
To: =?utf-8?q?Th=C3=A9o_Lebrun_=3Ctheo=2Elebrun=40bootlin=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: conor.dooley@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, horms@kernel.org, haokexin@gmail.com,
 richardcochran@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, nb@tipi-net.de, pvalerio@redhat.com,
 vladimir.kondratiev@mobileye.com, gregory.clement@bootlin.com,
 benoit.monin@bootlin.com, tawfik.bayouk@mobileye.com,
 thomas.petazzoni@bootlin.com, vineeth.karumanchi@amd.com,
 stable+noautosel@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 11 Dec 2026 18:12:26 +0100 you wrote:
> Add support for changing the active number of queues.
> Tested on Mobileye EyeQ5.
> 
> If the interface is running, use context swapping to realloc rings on
> the fly. To avoid introducing bugs with stale ENST config, we first fix
> how ENST config gets applied.
> 
> [...]

Here is the summary with links:
  - [net-next,v10,1/7] net: macb: move macb_tx_complete() ahead
    https://git.kernel.org/netdev/net-next/c/a9e24bbf309b
  - [net-next,v10,2/7] net: macb: reclaim Tx frames before shuffles
    (no matching commit)
  - [net-next,v10,3/7] net: macb: shuffle empty Tx rings
    (no matching commit)
  - [net-next,v10,4/7] net: macb: trigger transmit at link-up
    (no matching commit)
  - [net-next,v10,5/7] net: macb: cache ENST config across link down/up
    (no matching commit)
  - [net-next,v10,6/7] net: macb: implement ethtool_ops.get|set_channels()
    (no matching commit)
  - [net-next,v10,7/7] net: macb: distribute evenly Tx SRAM segments
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


