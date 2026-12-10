Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863811;
	b=YNDSzoG1ISzuKDysXKPVjGFXIk49dDrUiXrNUguOvuVzjgqDpxR6177hpn2PE5xfdACN
	 OML30PMmYPex2PGm38kur7xaQaM88Jr6whTYtlBYjsCvvY1p5u6jYbNwC4UtCMC7CSy79
	 Ry6zRakV1LhWuDQ3aSxIslpiG0QruvnH0dW4/tZ9AHsGqdlV9qFYErp2ZvGTd75zjLPSy
	 +49a+Bb4NN+guScgFmHRjInnUyqmSERK7Q/Y1HmWczBrhip4G9IuSoX9BfJ0A8FXHTAOu
	 xdi1e9M9c18EK9ewd6EKtp0P8sz6LBeBkik6/9CzETeVWA0nrq6ZL9grzCOhkhoK0cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=fcOp8x+Ohz+B8DSrglojzj4As8zrBbivJ+xqPuslS1Y=;
	b=LTiiW5/mWem2bsg6gMFejNdaX8xLFgEH+Hsa2az8AJxwGOnPAkSMR7uf0+7gkdyW1htj
	 Y1RTT+2v8pNFlGuxxS6Fgp+jAuiPttlKXrK8tF0WHGLPEg3djtOS4mOwWA4x7kDrtaavO
	 3s8pWG2AJGqrTfdEU6wIOeoHmYqyLvqCwK+oXNpe4EeWerMDonSNitrIU73GOdct+a07e
	 xWHe23qTTvNMKvlnIopN2zm9m6VPbUO0rnaNrGiCHU2n1goL5DeoaZTR//zIknpCjNMjf
	 7uHua35czyM+y+wx/QzeBkHGz/Q2jeGqIhZ2yaKoMYryQq/IPDsqB7HGCF8nTKXR4PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYflhv4v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C907606A325;
	Thu, 10 Dec 2026 00:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYflhv4v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E15151F00A04;
	Thu, 10 Dec 2026 00:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863810;
	bh=fcOp8x+Ohz+B8DSrglojzj4As8zrBbivJ+xqPuslS1Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YYflhv4v4EbOIq4ViCfGjblYs6YuniK8hqOjPipg3JsDGBWi1mfgg8RmGs6tA0VGu
	 22z52p33ypoYOWNqyWAts5+70c97g4GrNKgFI2o4yUbYS86EpzUQfzegVFKeABLfkS
	 mHoHv6B6xb97+btaqsppviGvhulhmgLgzMxzBuvf3QntYtCd9X01rs/u/3YifQ+Gt7
	 YF+X980xoNhfOUUkASiU7dMP2pW68dIJEOwWjL1aVN5UZBJLNicOuYmRPYXB+v9cDh
	 rH+M8+PIjPagKFdENlhQBEFCTukacOE+HWxfKc+0RxC+3CmMu68e7ZztpIdPRKPvsA
	 k9Pbqhkkx9neg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D0D380AA52;
	Thu, 10 Dec 2026 00:50:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] net: phy: air_en8811h: check PBUS register
 read
 errors
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686380939.2730711.13986326982176990560.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 00:50:09 +0000
References: <20261203103740.6548-1-enderaoelyther@gmail.com>
In-Reply-To: <20261203103740.6548-1-enderaoelyther@gmail.com>
To: Zhao Li <enderaoelyther@gmail.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ericwouds@gmail.com, bjorn@mork.no, lucienzx159@gmail.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 18:37:40 +0800 you wrote:
> an8811hb_check_crc() ignores the return value of its PBUS reads. When
> the status read fails, the loop tests a stale or uninitialized
> pbus_value and can stop waiting before the check has finished. When the
> result read fails, the PASS or FAIL message tests the status value.
> 
> en8811h_print_fw_version() also ignores a failed read, which leaves
> priv->firmware_version at 0 on the first firmware load, or when the
> bootloader's running firmware is kept. en8811h_read_status() then
> handles it as firmware older than 24011202 and guesses the link
> partner's 2.5GBASE-T ability from the link speed.
> 
> [...]

Here is the summary with links:
  - [net-next,v3] net: phy: air_en8811h: check PBUS register read errors
    https://git.kernel.org/netdev/net-next/c/3e6c7bd6817e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


