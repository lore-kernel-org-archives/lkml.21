Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382005;
	b=F7I2+CdcnogN8eCTfv7fwwXGV9c9bPzo5BG7viV1lBBWZ6okwOplGgXIY4bJFI9k35uo
	 b93+51Z4Pg7wUtvwjQQfLdIItIEQbsYdDtAwOVSWyEU1+DmiG7x1JUnx7a3C3VudLzbqC
	 kX2URhA/zq0wI2CKktr6yY/QBMosRgkV3e3Qbe3zWFQbYl92h1J27iwm5etQ/Yi21Nm7i
	 FAnutmaEhaHy3iKzRigUvXp6qiTp0V79ntwmhRNdXvGVdph9c7UWG+yqu4b1VGCRSeJjf
	 eSu7GmCWrK77h2i3xlZltw7l1xkDGOiZ9EfukEgUcnOKnUl9Q7DHnQNRrwjFLsahcMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382005;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vw6+xAkvc8tOUonW2uqZBtQ7JgiSOyWAsVsJ5RZPkwE=;
	b=kWDcF1xcK2/do6oYYEGPm1i7kwFRiuU7PfKfqioqIq5GUxMNLjqgyTukfvIOVm1AOhbV
	 01B9KLv2j+F4diC1Qg7XTcaZB+Dy8fOKSCeI/WAyGvGjZcBcp5dqk07+Fji7xf+XPMPLQ
	 OQnO5zIIEQU+0hX2nCS6zxsLSm/JyQPaT8gjxjFDpw/W7h39q1JPO2AqPMtes2HuiM9NK
	 dk0uyKIYbaf/GoZg2DtHR8JOuM4b4FkAA731IC8tSjIdi0rpa/ce/u2VwM2ipR0BhJuoe
	 lF7IWiK8r3cs9yxDIcDnGc5D8l/lSAFmvu7AJihW3VfGZbmUwZ1BbtiqJx8asI+jpng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VB0cMUjw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC57E606A32D;
	Fri,  4 Dec 2026 11:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VB0cMUjw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4B891F000C2;
	Fri,  4 Dec 2026 11:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382005;
	bh=vw6+xAkvc8tOUonW2uqZBtQ7JgiSOyWAsVsJ5RZPkwE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VB0cMUjwpPk1HxUHeYNQB6vlmPGwtOXKBoX85FgDxaKcTHf/Hh8Gr6mRnPTMeDu7y
	 pZZgaq4UJmM1hZjGnr12pjvVNmlchb7xn7oKConulOexjVCxtlXU5iNWcaWaAj9moM
	 7MEsmCFw1gaksfSC2MGro5XZs0xhbViwTMPkSZv3wyexL766ze45zIaUvMqBr1a5l3
	 OPuzhheybQfgnok95P8Bc13cvFLk+78Vl2SsKOJsLuGtkZxPrcPPPZLkyJeD7wNzsd
	 rByToww3sv9NO2I2k6co9TyfMonBMX+Z2kn8/8MFu6j4FMNJgy6+ItebvHQmB53AiP
	 h7Z3HOGKUBDrQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AB03808236;
	Fri,  4 Dec 2026 11:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net v3 0/2] net: keep txq->trans_start on repeated
 netif_tx_stop_queue()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179638200415.1015449.14152959766958439901.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 11:00:04 +0000
References: <20261126160117.652865-1-cmcburney@telcobridges.com>
In-Reply-To: <20261126160117.652865-1-cmcburney@telcobridges.com>
To: Curtis McBurney <cmcburney@telcobridges.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, toke@redhat.com, daniel@iogearbox.net,
 almasrymina@google.com, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 26 Nov 2026 11:01:12 -0500 you wrote:
> Since commit 95ecba62e2fd ("net: fix races in
> netdev_tx_sent_queue()/dev_watchdog()"), every netif_tx_stop_queue()
> call writes txq->trans_start, also on a queue that is already stopped.
> Drivers whose Tx hang check stops the queue again on each run (e1000,
> e1000e, igb, igc) keep moving trans_start forward, dev_watchdog() never
> times out, and the hung adapter is never reset.
> 
> [...]

Here is the summary with links:
  - [net,v3,1/2] net: keep txq->trans_start on repeated netif_tx_stop_queue()
    https://git.kernel.org/netdev/net/c/593142f8baa5
  - [net,v3,2/2] net: net_test: add tests for netif_tx_stop_queue() trans_start
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


