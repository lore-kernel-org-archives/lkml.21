Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779423;
	b=usTGl6A5TsK4iXnvpjvlly3S+Rv3xRQ40qFYc86rrsV7u+YH3ZaeROrfDleFkzspCZP+
	 kPKxkuDvykkpm889+ibQO0TDTs91VYXoHFcep8kc1mKI7UEZOlg+7VxN6RUf/jMZZnfXd
	 6NpjfWxlub4nCuVRjdZ2kkpNVfA+VOEH0a45D77tQLiqdAqSGMhcEEP0WaFLeWlKaYVUh
	 MCMHCxu3zIRoUmg2X0mNsdgzDt5aHprNhuRpzedYF62MF3wQynJ/tO/9Iv9f3KaKJXkYL
	 hHJ0uluK2ClCjF0VAS5ibJ7oDTCJCfs/5UqRZOkY1pLnM5YTSqeHaca/LU8eqgTa53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779423;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZSRVh2xTaCbNcUnqz6y6nCeCdWcpdHwhw9ZW4jNb9r0=;
	b=q6cZX9ReuHKlGoaioXn6A6IQta6J/gFtt2VWQIUNzQIbl9cqcIvQQq3Jaaipq/c8aifd
	 42D1hXl588gkp+HG9pryGX8TRHxhhNz6JpuhmK7cjlwhY9Yxr3gaPYGmwCii+jfbCfckD
	 nhnDqzEhA9HhffE0eMBUqjFz4EEizaxXWbWrXBgQ78yQsWxvVdA7jXPQ8e+sHBDl5L9Nr
	 Z7npAqr4fpS9nYKrBETOt7QyEmsrQQJ1pOMTzv8F9X7S0u04qlaVcmrm4CkUKsaLoaKMC
	 6i390us7tjnMlE0E/Zz0uszNYmXw68Fl5id1rCRm5M8J4LUPyphmLGBnsH/YxPuZixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7FX5xJa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6409E606A333;
	Sun, 20 Dec 2026 15:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7FX5xJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF911F000DA;
	Sun, 20 Dec 2026 15:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779423;
	bh=ZSRVh2xTaCbNcUnqz6y6nCeCdWcpdHwhw9ZW4jNb9r0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=S7FX5xJa84Z/HRFt2ggkSdWVnw0x3X7G7UX74vWmc8RqUo4S1PBKF5ehwfnOyiT3I
	 /n7xyr81Kixbr6l9SLBxFGoosQKuvx0BG2nEMK21MdTcdu0EwTd0xA88KtEC1lhNc/
	 +7fptwvmGnEPBdhsgs5/3RAvGXMqpgDoUlT3rPzhFnXiQvwOmt8iDNfSn+LH/UY4G4
	 euJY2oV7xiDtbMQ3ilbUKrkhr1di1mZ5dmv0YwUSvuSy/VpNEPvQ/jhUfrCx1+crKf
	 EE81nlyxKbjLJ+lxNPJhUtGSraEG3hHVNBkox2zm1FclKDizCZujEopwrELV29L0p6
	 BplL5FKTHlR2A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32D473809A18;
	Sun, 20 Dec 2026 15:10:23 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] net: ethernet: mtk_eth_soc: fix the PPE's
 flow accounting setup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179777942174.2821431.6437568195617781584.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 15:10:21 +0000
References: <20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com>
In-Reply-To: <20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com>
To: coderbri coderbri <coderbri@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 12:05:52 -0500 you wrote:
> Two fixes to how mtk_eth_soc sets up the PPE's per-flow counters (MIB),
> both dating from the commit that added them, 3fbe4d8c0e53 ("net:
> ethernet: mtk_eth_soc: ppe: add support for flow accounting").
> 
> Patch 1 turns on the MIB counter cache, which mtk_ppe_start() means to
> enable but leaves off, and turns it off again in mtk_ppe_stop(). On
> MT7986 that takes about 150 ns off each packet the PPE forwards.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] net: ethernet: mtk_eth_soc: enable the PPE MIB cache
    https://git.kernel.org/netdev/net-next/c/161d2c41746b
  - [net-next,v2,2/2] net: ethernet: mtk_eth_soc: set MIB counting before a PPE entry binds
    https://git.kernel.org/netdev/net-next/c/6ed628e598a2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


