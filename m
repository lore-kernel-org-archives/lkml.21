Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737806;
	b=FXwAUO1O+DQ5t8Uk3TN0/cfv/bYoxDMBbOc2b/qgWgm9kDXXnbZqIDAu+vaiaDdBL02s
	 g8CVFfjjKZeV0IN/SMDiS0JlMP4j9mXBpYyRayD2HCvD7hNVxP+Jbg5gaV6J4lQ9ETpAH
	 qAZO3kpjIDwyqDTyaVi3XdziQxMACpd9uiHaYJXdjkGLtBmmnLffVdemfpXbnNmzZcEoo
	 yYUpgBsQxn+VLBSyliQ6SyzIF7tzlzAx3H1aHrkFutiY7uRTGJpEAD3ww+0W8RmYgfTm2
	 96reCbwQ++TgZv80YwG7YSR8ecCC2uxGkiydOZ57jw3VDClj48f838AJo8+6PdkJD6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=kC4liOGvBr1/R223JX9HxSnyxAZ3b2JzHPmlL12z4/w=;
	b=n7m/bR7hMlr2ECSzmeuokdVogrGDnudrH1Lu5czKop01HfWdTxSFaWiY5MI2I4ApLnR7
	 J4w77RCMv+xFF0OBI9iiIoOG7nYqIXDKcSpgL+XFjPQBUT6o6KqQVupgDxVe5UZJLZQ4J
	 5tn1HTDFbxZDc51Dee+18BjsFRf2j6B6A1T4mtra0jOTXE7zebMo4JUGgTSU5fgXhndU2
	 5RkFzoJEkcE7/LONIdQqIlrtDHX+RwMSP6+MpzJ6VHv4YhCYLZWXDdk9GvLGXc0UPDoSo
	 fQvyr6JJqqgjAia2eI89tulamfPJhbqabebSFzwOYZidS6e5ehEXlC+O8aLqrBj6edA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgxX1mEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9794260A2619;
	Tue,  8 Dec 2026 13:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgxX1mEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2668F1F00A1C;
	Tue,  8 Dec 2026 13:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737806;
	bh=kC4liOGvBr1/R223JX9HxSnyxAZ3b2JzHPmlL12z4/w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lgxX1mEqcm1+HTjmH1drz0+JHKPzPXp//qE+H3qymMUQeew7n4gi8WDFbKrAvDbjd
	 kc/FoVBLV1iVIb9LilWbrrhkbtO5Vz1uiaH2OtqTSEqueUEWbIUUgVmR3PTXDUK2Qz
	 E8Oqt2Rw0iSFmlkEr9GuYpnGvfoHvmuN/zNV9pQVEMclDhhPLcVXgOr8Ioj0eWNcGB
	 Dv2GHrS0+62MrDwttBGF9X6mL9O2ssly9SHw2B6y8ZTznpsAYDSJy7/xkWBnheaLlm
	 gzHGgZ6eLLqPQSQxl5ijJcBqxcsQC5gDB2EzVBvZyUv2IFV8JwvY6BSckhF4gBpFFr
	 NSy5Ostmf8brw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA9D3808236;
	Tue,  8 Dec 2026 13:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] net: bcm4908_enet: RX buffer fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179673780490.722930.5268031942696716062.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 13:50:04 +0000
References: <20261202095611.156840-1-kudzo51@gmail.com>
In-Reply-To: <20261202095611.156840-1-kudzo51@gmail.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: netdev@vger.kernel.org, f.fainelli@gmail.com,
 florian.fainelli@broadcom.com, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 10:56:09 +0100 you wrote:
> Two follow-ups to the TX ring series that is now in net [1]. Both are
> about RX buffers, and Sashiko's reviews of that series pointed out both.
> 
> Patch 1 keeps the old buffer in its slot when the RX refill fails, so
> that a failed allocation drops one frame instead of leaving the slot
> without a buffer.
> 
> [...]

Here is the summary with links:
  - [net,1/2] net: bcm4908_enet: keep the RX buffer when the refill fails
    https://git.kernel.org/netdev/net-next/c/a0167d0952cf
  - [net,2/2] net: bcm4908_enet: keep the RX buffers when the RX channel does not stop
    https://git.kernel.org/netdev/net-next/c/23891d33e915

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


