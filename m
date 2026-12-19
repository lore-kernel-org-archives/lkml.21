Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724216;
	b=CbfzLZeYmyDvasWoPDfn2UgMNy+JJOfAeGRGlN2RDaYANIYfrD4X2ZN3SdhajAFPKruE
	 UdtuJuYDEGahzSOsDI7dSvQvYHUPpvHiDd/Pe80WFHqJRVMFW8LOIrKExgnSSOganu+K0
	 rljKeJW/t+uL6ZZXs03J9GKyuuLh7MQMTwYcaJusCuipKI4vOLJZV03j49lPesZkJ0zap
	 qHftR0UIggDAZ4TaBIKTNFCPmJHJL4EHrbouUuIrzg6esxnhqvbJp07xhcjrw/ZrEMbbz
	 HIGVouq+eG7AjG78ASE1y1GZ41kVwf8FhMPC0p8wO+LgStjsLYQVZlLMY/uR40OmwQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724216;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hIUjCZyENhkA+wcqqi3ytfre8NYodgJsLBNdRqFH++k=;
	b=jfL9HpE94URjSx/cfg+ypUaUhaqmvm/5wVsmZRQ1ofkaLZ+yvCGFfclc42FtCAcgfj8p
	 ZZxNlOoY584uWx1LW/+0Y/JoKN7rTHw78n1HUIGN8WIBKngwepmaTgxBnVg+/7g9krBpD
	 I/sOIQaSvoJEvULjUcsd+0l/1uEzZjLToPInQWJn7hQdEXLUMY6afy2yitmOPhzq55k5u
	 4Jz+nVDUHBnQHODt8ZgYIan2B/Rfu8vrVOQ7Aa2FzSyy7u/BdqrIssUpYTOVXXly92Ga/
	 j39JHEC7QY+7oiglsWiwtWA1pi4lTllE2f++dzSQnDWcz2qdUykA/PhSCfJwaQelJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fB05KCv2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4D5606A332;
	Sat, 19 Dec 2026 23:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fB05KCv2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027571F000D9;
	Sat, 19 Dec 2026 23:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724216;
	bh=hIUjCZyENhkA+wcqqi3ytfre8NYodgJsLBNdRqFH++k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fB05KCv2Ed5hQPdHW43awIDxhuUiHN+otO7UjijkXsyZUTRdFKwzBUbe2kEYKuSGU
	 lW2+0GUK1K6nr9ltY6ZNVOsJU7R7kIuvw4kjmGPHRl0VjsEg4Up/+32OF3IiezH44+
	 4HgqSfZqX3wyE41fgIjLliEh8irRISjepNxY0kfROQQgVtx6rZEHTHch/o1h3l1g53
	 hLqhsWy3SFYiXNTmjUti2q6TIWUP8wj/RpLgz2ihjDo1dP8eNnRiZkqivZAEor62CM
	 24In70UeK+Wq1SW6zElFL22etvPcCnj5GRdWiJ+JHfzrhkMuK2Jg5edzYvZt0MbMZY
	 Q7ji82kzEf/nw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E7839D5FD8;
	Sat, 19 Dec 2026 23:50:15 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] net: xilinx: axienet: Derive RX frame length
 from
 residue in dmaengine path
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179772421459.2525140.14341074062215189788.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 23:50:14 +0000
References: <20261214144754.501532-1-srinivas.neeli@amd.com>
In-Reply-To: <20261214144754.501532-1-srinivas.neeli@amd.com>
To: Srinivas Neeli <srinivas.neeli@amd.com>
Cc: radhey.shyam.pandey@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 michal.simek@amd.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 git@amd.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 20:17:54 +0530 you wrote:
> The dmaengine RX path derived the received frame length from the descriptor
> APP metadata. That only works when the optional AXI4-Stream status/control
> interface is present, because the hardware populates the APP fields solely
> when that interface is enabled. On designs without it the length read back
> is invalid.
> 
> The AXI DMA engine already reports how many bytes it wrote into the buffer
> through the standard dmaengine residue mechanism. Compute the RX frame
> length as the posted buffer length minus result->residue, which is
> independent of the status/control interface.
> 
> [...]

Here is the summary with links:
  - [net-next,v3] net: xilinx: axienet: Derive RX frame length from residue in dmaengine path
    https://git.kernel.org/netdev/net-next/c/22d9893974cc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


