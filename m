Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598484;
	b=ZKlD3jPSPjneZsc52HqVPPLbxnKEjfPOlDY993U+2LR9RNIrmbD8Lr09gJym6OUS8WO1
	 tPeYLclT0wMgm63aJW27tn8eHpw7Z9l5vqPUbjMjpSmc8NnAd6UXxm3NFHlcmdolOVJhO
	 uXDTSWyLK5mkuhVVNelFoC4MTgYyjBO7iICCAxHL1oNamOSs0/y24nWkm0+gkRjBy8Tbz
	 juB2IXBMGoJ8TiP8juhynOMZH93u6EY7mV2R4/xUCUEaXCuGg6Qb+/MaFeqDpjDHH5cr3
	 IoPGtVQeEHSzbmo1rd1mZc7hAOzkUQ80NrtdKpN0EJTkiC6uwe/+7jf89g+X3NS3eQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598484;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BoP1Hx82mdH3QhPOCYGMG8LecdLiS8M5T5glKEyNwME=;
	b=UA81+pU9lzfopRugNyqkYJENhkM8TX9/SHV4137FHcr15sF/gUJRJAxSfPrOXk4ydf1R
	 u7CX4nC4bW0Jbb2ANws8uU72ngpQntb5+1cZYzOHrdjW+93F58CKuLfzek7DgkJJ1Boac
	 GIGCRtSNLygne4u1+6f8yYPzmtq4u1HLy56CbeQ/oQiKRlAg+p+/gaNLznLBNWmcpcrGk
	 JERynYmpUm2Hmn5LF6kvqiKVj8wZiwa08neDfFe2Ez6YmyVcAmdIUUJ1DbFVxdgwD3ZA+
	 8nuXtFb8szhIPdLT6PwHUCUTOx0/LPUE/tz388g99Y+HWrS8WFa/iwdVDo5SlNnR1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IF9e8iae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6968E606A6AD;
	Wed, 30 Dec 2026 02:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IF9e8iae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C2B1F000DB;
	Wed, 30 Dec 2026 02:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598484;
	bh=BoP1Hx82mdH3QhPOCYGMG8LecdLiS8M5T5glKEyNwME=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IF9e8iaeEAWwXNXnaAJbbjDzqWA2Ig+k1sApQNHzUfr3hNanRUonRONz1hPscrQhK
	 I3rN/PE22utwn9o+vg69zmqlqOfuzDDkV2NwpmqibV8ELh/hheOeX+ERuwJCfrwpOc
	 hrTBXtESXPPug1lVx9OiTQZZCOC7stz9vqhgwTRLpYqNcBoQFEUodpIVRbK0o80Gy6
	 aM8BYIRxKgob8QOpyyFLmTNYpK7cjjKk8owFOSJXA4EQJ9icD1FMASwQq9YZLXwAec
	 ax38VB6bRgSXsl/dinai1AdN5Fo4tQHn1f8fV4eEt9qe/q6xKF8K9p2InhKqrxZbLJ
	 OqE+HEbjTiUcg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CD6B380820F;
	Wed, 30 Dec 2026 02:41:24 +0000 (UTC)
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
Subject: Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY
 type
 dump
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859848279.3146947.13617102338373522189.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:22 +0000
References: <179800897210.3075337.13439309658448023989@gmail.com>
In-Reply-To: <179800897210.3075337.13439309658448023989@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, aleksandr.loktionov@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 06:56:12 +0000 you wrote:
> ice_get_media_type() translates the PHY type reported by firmware into
> pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
> use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
> did not add them to the phy_type_high switch here, so every 200G PHY
> type falls through to ICE_MEDIA_UNKNOWN.
> 
> On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
> holds one of the 200G bits, so the media type becomes unknown. As a
> result ice_get_link_ksettings() reports PORT_OTHER without a media link
> mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
> up, so the speed and advertised modes cannot be changed.
> 
> [...]

Here is the summary with links:
  - [net,v3] ice: handle 200G PHY types in media type and PHY type dump
    https://git.kernel.org/netdev/net/c/212a89a9c88a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


