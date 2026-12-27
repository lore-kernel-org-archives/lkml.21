Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798330207;
	b=1cqMRhiFAJFuYSu7+hjgaRXVug6+SwBFN5hluD7wiiubNJH+Cl2EEes0bg9weFE7vRdz
	 k/VROrJSjJv7vVXgoTl/MjLTDL7CF2qD1G5KgOARO9TaPL26ZV1y+Pol+G9QMsQLzG3Ra
	 y5cZmpkkQODsJuLO632OoufkWtOgGaLu+0La+g/d6e5UasnRJ+x9qt54ldAoz5Xf7x6L1
	 FGhW8yaoj5dFZZMWykzrDpOluEsydiWSye0XR7ELHPkJeYaeb0gMYKXLvC4YHhvlzhzC3
	 HrmOzNSndTswNBBjOSWl7QVGN5g2Vw8G4hUob8kjSkQv1MfhgA1QKcdS5ssHGzlKboQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798330207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=frck+maGFXnMsE0tMS7vL56xWpFhBEHDDmPDkMQXsvc=;
	b=ON72tk9MEpyvWrvjDjqykGqGzlUYe34ikm9rnIue1QzVxMSHlSQvic+PcQfNbaGacTTZ
	 hVoeF0Cw5r60L1voynfhH2HKtXVhmeXOvzGwH4SwKfosBCEUaa7UwfF2noKB0eyG+hFG9
	 atSXiU50MLsG4ZDGuRZQ6dVKJu02L8bm9PPY6RtzerUydo7KMeCFqbhIl99MMbeEvDgM3
	 UQ7eUiphJsvjKoTkjE9xFLLkPJcJIRADADYOhpfJzKZ5Kmz9qN4fYDq3IfVw41XdJU3zw
	 wz7hFIUW8Dw8jsLlml6L8Ep6hgfpCpa5blFkSBPfe30J8QUdQMNPAIdcKB1Xom+z6Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5Da9971;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACB7606A31A;
	Sun, 27 Dec 2026 00:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5Da9971
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09CD71F000D9;
	Sun, 27 Dec 2026 00:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798330207;
	bh=frck+maGFXnMsE0tMS7vL56xWpFhBEHDDmPDkMQXsvc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=I5Da9971xhC0vxfAk9v4NABxELq8frQAQCOHRxrhSv4w43tXyj3BjLAVQCrLwdzwh
	 lIt9l6tzAM6AV6dqG4W9/91nTVUQkC7iEC9ZPnI6Vk2XZsPyPCV9LzSq0lTBNvDU35
	 GuI2ttsBfTpSNu9aOfqC2SjBdWBaDcx9oeK7NRuqZZDfBcsLtvW0r3DXnuUaMD3Ni+
	 VnGeh/hlEK/3brYvmdyLoGWUy+XAwvZrQ/zdiGkCZWgcmDoaQDgbs/BP6nj39u67Sk
	 O7bLjzszCZKjKiSzPykg7cAL2b8kU20SfZfwcUTutfU2lVT80J3A3gzQ80Tvj42Tk/
	 SpRtZh8NAbtDA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3DC9392653D;
	Sun, 27 Dec 2026 00:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2] i40e: use 5000baseT in the 5G entry of
 i40e_speed_lut
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179833020554.1086393.14484717420549928094.git-patchwork-notify@kernel.org>
Date: Sun, 27 Dec 2026 00:10:05 +0000
References: <179800904977.3077066.6525293371320369516@gmail.com>
In-Reply-To: <179800904977.3077066.6525293371320369516@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 06:57:29 +0000 you wrote:
> In i40e_speed_to_link_speed(), the SPEED_5000 row of i40e_speed_lut checks
> for ETHTOOL_LINK_MODE_2500baseT_Full_BIT, a copy-paste slip from the
> SPEED_2500 row. When a user forces 5000 Mb/s with autonegotiation off, a
> port that supports 5000baseT_Full but not 2500baseT_Full gets
> I40E_LINK_SPEED_UNKNOWN, i40e_set_link_ksettings() logs 'Given speed is
> not supported' and returns -EOPNOTSUPP. Conversely, a port that only
> supports 2500baseT would wrongly pass the 5G check.
> 
> [...]

Here is the summary with links:
  - [net,v2] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
    https://git.kernel.org/netdev/net/c/38541e187605

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


