Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588209;
	b=yXp6ucWvvb4QU76W9zEN41xxEMu/nv+Ca24+8Yqef2L7ekLScKtpPIs2MCtHZDVTvtyi
	 Oc/8R15NX8eWPa8QIQgsC2L0PfH2FbODTSlzFmZ1hfnWayoPz0Caa2yt1R9h5D+xY8sDZ
	 ZqY1IltG411ixCVaF7RWnHegj8uOhr8TazZhxyz4POwtXwdfQcr4EJSw2bq828KeGhen3
	 MeBAplPx1q26xcRATtqis3i4QOthqDGgmYVhm6HxBxb38kZJWfwzY5t5G44C82cHEMFmo
	 /l8LTNQXAWarhLiFMveeJhPUODIcx/PIcaLS4lQl2Q6A9VmTZLS1dqsJ+/q+R2UGcRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Y6ebdf8t2kU0C6qvxA/W4zM/PX4vPoul0juV1ozI220=;
	b=qH0PrjTiwMnD2LSn7FY4StFG+FBHix+QNVwCiN+4HiAYSeIktN6gbn+LIaW6f8emveYJ
	 NQWxJr3MZC/ovs6WrhashB3ExSnPUb6gCWKzVJY3FqtADD2hFx0Ux2DxKn76QAjKoZ/wH
	 asWPAv5Br8DPCiJw1vuhHM1F/afikY/kqyBLPWe3V0B+ATFunvjnoNmHEC34O4wkigHHK
	 Gd2AprL2rn1Qba+FToA2lO7BIzREEf3rdTbd5eW8vFZXVkPiz2FzxtvZINlCTe4jmHVjz
	 CuFPVRog5M796/IPPxQOLpyo/dUsww2kbOgH/YzhQMJ5sfC/yIdVb1U6lbvW4HO8g1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3SCBaO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D412606A683;
	Tue, 29 Dec 2026 23:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3SCBaO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D501F000DA;
	Tue, 29 Dec 2026 23:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588209;
	bh=Y6ebdf8t2kU0C6qvxA/W4zM/PX4vPoul0juV1ozI220=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=a3SCBaO9Ytn3mO48mfp83eWkYrC9ABjfCZEWBd275ssbtT+p2Qtatlv1WqIzPyqL0
	 KS00gqsx2/DXBD2/MHLOeJCdRi1mMzZ4XKMGGwYzMg+JjI0K8t4OxNaiy8h663S2/a
	 0kIFKmtAsXPi70YncFWsUccR7zCLyX/EeEpAfnMblNFA2uDYZS7fC1SpmSw/uv8hHm
	 qTQkkhSJmLRIr5HPMA5ALYIGgr9yNrYaMZoJdYwjbPAv6+HDX8opLuGIbYmNv98+tt
	 tgzWBtpNhXcYcsmAOv4S1MYyaL3Wv3xhlKoxV08vJvtCuDQGRI8mpDuhnkblJBo5w2
	 //9btpSsIpUzA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D877380820F;
	Tue, 29 Dec 2026 23:50:09 +0000 (UTC)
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
Subject: Re: [PATCH net v3 00/11] net: ftgmac100: Fix TX SG, NC-SI pause,
 and Aspeed probe/reset bugs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858820804.3116484.9959457226485651308.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 23:50:08 +0000
References: <20261220083800.1-1-william@wkennington.com>
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
To: William A. Kennington III <william@wkennington.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 08:37:51 +0000 you wrote:
> To keep this series focused for the merge window, v3 splits out the
> larger reset/locking restructure into a separate net-next series and
> keeps only the 11 small, self-contained bug fixes for net.
> 
> We have been running similar fixes in production across large fleets of
> Aspeed AST2600 and AST2700 systems as these issues surfaced under real
> workloads, verified against the Faraday FTGMAC100 and Aspeed
> AST2400/AST2500/AST2600/AST2700 datasheets.
> 
> [...]

Here is the summary with links:
  - [net,v3,01/11] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
    https://git.kernel.org/netdev/net/c/98e5a86f1415
  - [net,v3,02/11] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
    https://git.kernel.org/netdev/net/c/5c653852d2b5
  - [net,v3,03/11] net: ftgmac100: Free TX buffers in ring order and reset pointers on ring init
    https://git.kernel.org/netdev/net/c/5054f1ee4272
  - [net,v3,04/11] net: ftgmac100: Reload nr_frags after TX checksum preparation
    https://git.kernel.org/netdev/net/c/42030623f4c6
  - [net,v3,05/11] net: ftgmac100: Validate IP header before reading protocol in TX csum
    https://git.kernel.org/netdev/net/c/cafe65093321
  - [net,v3,06/11] net: ftgmac100: Count TX stats once per multi-fragment packet
    https://git.kernel.org/netdev/net/c/540530088b9b
  - [net,v3,07/11] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
    https://git.kernel.org/netdev/net/c/26d06f8db372
  - [net,v3,08/11] net: ftgmac100: Remove obsolete ndo_poll_controller
    https://git.kernel.org/netdev/net/c/5c1e37d05fba
  - [net,v3,09/11] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
    https://git.kernel.org/netdev/net/c/c69ce234438b
  - [net,v3,10/11] net: ftgmac100: Guard optional reset control and phydev dereference
    (no matching commit)
  - [net,v3,11/11] net: ftgmac100: Restore MAC address after probe clock enable
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


