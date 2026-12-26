Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327812;
	b=CMH08cng9djCWr3RJ+sIDqnyM1ori3oQldUZa017YkqMY/qxCF+gOEu8HPMP2Y4Ouquz
	 t6Gi5eIFyoSsh1NszYlZXmo5D9JuAJuViEFukJffc3hwdzxTDpUNUYn8iF01LG8/ZGSJI
	 qW8AF+X9Vc4tpvmnXu6DdKb4ISXBaZWvtD4qN0sStPR19xCEb8N7PZ+212E1brpcRHYy6
	 oNY40ES1a75PvldTxPsXSXEbush4LbhX+4g7svvNxcQwElAxYCAh4OikMPQ2LGQ6ZQb8+
	 Old5aa9le7MOuqbpJNMoRI5wLvRW7EyW2uCMLUiOpbivavDfSKfdjAs5MbgAA9zySYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=lgoGALOIOHzOrEDALieHW/58Jm+nJxxqJT/y6hlgQ3Y=;
	b=tiankWOeBE2vNH8X1latQ3oWrJXsr7c7pMfUd6WhMr+wf/iG00YqTujsR/p4D+daOZ2s
	 88HpFn0LPRYtEtZ6dgkjm58CqQLWzGSFsPXyE+UgTXqCO+za5l6PoexDoZeci0MzL4Xdp
	 tmV54VwbdOjjnyW56f8EbS58bZQ2P3z312FvdnP2e91G19ND4yWbbrT7soRI7Vl9J+eQ3
	 kOJZ45fxxGBakpAgpWx1w0VIeCU716493X/XuSB3vWLi6uqRo88Gx2BPCAL5ytOOVuGCW
	 6YDCH1QBsBVmSqgidXVWmPip9EKw6NM28G+7juKMsX5rfD+DA+E9A+gUHxA3b+1aBaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ki/WyHFC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6E5606A684;
	Sat, 26 Dec 2026 23:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki/WyHFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 820EF1F000DB;
	Sat, 26 Dec 2026 23:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327812;
	bh=lgoGALOIOHzOrEDALieHW/58Jm+nJxxqJT/y6hlgQ3Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ki/WyHFCGMcTcFcdZo2ibKXB7krzudaMiuh12XRPGW9sXIFSXWCI10Hkd/s1yF+mw
	 VJ7/YcnL5Ti6cjEUiGTw2JxEJ91jACnYfS/FQWVI6VxF1qjKeh4R7YyOlBMFWcynw8
	 3UmFxZKMT9NpgvMvd6E4C0TbA3TUuCOONViv7AArQ+RddENkBDvTdjR/lKw2r2T7be
	 iOMZB4dW1Q11G4B5CUfQZOnC7sW4iaGxayP0vSR2i4RT6FyDPHlZ6Y9B3O+y1PMDCx
	 Svk8W96/OVZgq6al6Gg8rt5uvynK1kw6l+O3V+zvESzLkmBaGQRNL8/k1wSCLraE1T
	 TB2ClbQr29uYA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79B8F392653D;
	Sat, 26 Dec 2026 23:30:12 +0000 (UTC)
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
Subject: Re: [PATCH net] octeontx2-pf: Fix unlock of unheld mbox lock in VF
 VLAN
 setting
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832781103.1075103.2529992445018111499.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:30:11 +0000
References: <20261220170006.3834318-1-bailuyao1997@gmail.com>
In-Reply-To: <20261220170006.3834318-1-bailuyao1997@gmail.com>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: sgoutham@marvell.com, gakula@marvell.com, rkannoth@marvell.com,
 sbhatta@marvell.com, bbhushan2@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 naveenm@marvell.com, hkelam@marvell.com, tduszynski@marvell.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 17:00:06 +0000 you wrote:
> When both the requested VLAN and the VF's current VLAN are 0,
> otx2_do_set_vf_vlan() jumps to the out label before it takes
> pf->mbox.lock. The out label then calls mutex_unlock() on the mailbox
> lock, which this task does not hold.
> 
> This path is reached from a plain "ip link set <pf> vf <n> vlan 0" on a
> VF that has no VLAN configured, which is also the default state. With
> mutex debugging this triggers a warning. Without it, the unlock can
> release the lock while another task holds it and break the
> serialization of mailbox messages to the AF.
> 
> [...]

Here is the summary with links:
  - [net] octeontx2-pf: Fix unlock of unheld mbox lock in VF VLAN setting
    https://git.kernel.org/netdev/net/c/d1073e098336

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


