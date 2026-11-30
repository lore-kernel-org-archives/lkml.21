Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010614;
	b=ZY9LTchkTNJBmlw15eG6bw7Ec/b0BxaO/BFaxzT/cLMwt6MIu1mijtu9xV+aP1Dv1qtT
	 aNju4RL/6pEdWMWfCCU0cDIJu+ftCrbsFzCxDUw1CEC7XWDsB+DRsiRmV5Nw4DqKna6Mp
	 TeX0zJyjxzaVt5t9VMuqGZEKPHI7QitbW8fOBbfSd02WQuXQR6UQclKUTAVFXCXGHCk+y
	 b9QIDG3pDfZ9UJhO7J8n0cZEWOYqVWunI0hp0RlFdDQPceh2iJjtAN/IxO8T2hFsJ8p81
	 qA+M1da0vS5n3N73sqD0pxN1IDgnc2Ih5mJiDWLrCkbhStFb3wn1jWacGWIQiSCIhWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010614;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1kK5uc4SvADfMbCdm/dFEy+G59PfzrQa6H1v3nNw/KQ=;
	b=NVm0d4+FU4EAc8nO3Lcq882KaNXuw5Vp5AA/XPJQAN3Ax3oJis6E20Ch8T3TTDul4Ubc
	 fwztED06OO6rzpp/o8qu7H8KtlUf5aa15qvo2SNCwQPhBkoRtfeZ7F8kLe7p+Z/8K5dFD
	 oNNaDt6JiBZtvvYtiK5iRuer69JvTgpXXUxqCV9fc6GnmN+mLGD7SgXqQZuzHYSpTFPIo
	 KVa8SPD1wm2ZuF1L17V86NKiLBIuNJ2HQQzRLVc+SI0lAxRaM7UAPM4ANQwfIrm0ammGC
	 nGS/YcbvfHbIhvyxDx6vuqHyemkPx+5gnYxDg757ApGRbtkccLk33CWqOK9s4Vl///A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJsLSz7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57184606A682;
	Mon, 30 Nov 2026 03:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJsLSz7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65041F00898;
	Mon, 30 Nov 2026 03:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010613;
	bh=1kK5uc4SvADfMbCdm/dFEy+G59PfzrQa6H1v3nNw/KQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KJsLSz7qgh0MGbeEpvGL/GZzUg3zkDKa9lnvxXnc2VXa4k5F9O2bEuISmGx7kB0Df
	 I0G2/reSnZEo4gbv1XMKzTAoQNm0SUORViP8HHBDoP0z9Wgmyx3ymSnUF5BgyEJzy2
	 zkeACewLNEahAf+skWt2ISb9YPqN249D9BNssZ0Ai207cng/qOke1PU9MbU1d4JaoV
	 7CjtVu6o/8+lkBlrpDTxBUJ6OSX2i1n1u6QRqjNjULxiHCc/tO+AkNgL2zL9jbmN5u
	 npzYrfiGrLiFMIJnNpHyTpr3DAbkL2/LQpUA3S14Q9w0huyRmuFydmKKA0CmInHAi6
	 OngYw+7P0Tzuw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE756392EA7F;
	Mon, 30 Nov 2026 03:50:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: pse-pd: tps23881: Fix reported power class
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601061224.3033121.12642207634131929954.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:12 +0000
References: <20261123133420.708557-1-kory.maincent@bootlin.com>
In-Reply-To: <20261123133420.708557-1-kory.maincent@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: pabeni@redhat.com, o.rempel@pengutronix.de, kuba@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 thomas.petazzoni@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 14:34:16 +0100 you wrote:
> The driver reports an incorrect class for values above 4.
> 
> The power class read from the classification register is not 1:1
> aligned with the IEEE 802.3 class value. Add a lookup table to report
> the correct class.
> 
> Fixes: 7f076ce3f1733 ("net: pse-pd: tps23881: Add support for power limit and measurement features")
> Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
> 
> [...]

Here is the summary with links:
  - [net,v2] net: pse-pd: tps23881: Fix reported power class
    https://git.kernel.org/netdev/net/c/239610a7f309

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


