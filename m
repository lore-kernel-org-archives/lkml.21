Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868015;
	b=CciTdamKz0H9pqy/T9s11M9ybUFTEhO0AEwNJeoXXHa+9YyByMcvmBpnGvKsNz97bNix
	 Q1imEZuqYsOqOlKxu4pp5eoeLs7kUur3+lqQ/h6RXjYLtMt73j54B2rNHET++8lt55smg
	 JVqQOmB4jqhqOl/i2OU+ppU/cCoN+YyxcnAMma0cbtZYjaploVYW0UHIE4jrGUOTsAXYH
	 t+oxIxhQoKcqzv9NcN2llQlFY80axKXfaTBpOluDcOnfdVto5nu5Fr7YQOULuet4uSvpj
	 pfr0rHb0jarsuiJdkAzTrws+ufw4+tRSzOIBMYUe1DzOmFlmjWR42i2WIupyfaoBeMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Pu2evsOf9uyS6qE3z3js9xIPlPMFSOLeNbqrWLIQI0s=;
	b=g7ifRtMGI+mGc0v9w9xtiFd6BYSZ/sVyDCMcJRCQo27uyu1sCto73lO0ejCP1t2IUXZa
	 MluPOuO8ipMsbCV6jBUD87LI+lMd6tKSZvfyGBS4kxPwl1r05UPvjFRkQ0dp4jEueE/Sq
	 6x8LXFil8BE1woJKL8kFNBJv0MBjutbmPpcfemIXVICcDYcyqbkBTYto6wZIQDAYrb3Se
	 vP8a8vitSOFEiJTVoZJFRAdo12V02jUljqFibBXyst2CP9xC0JH2pB8T7+8/XMJWkrzod
	 FsqIsn5sq1kwbUXwplTQ17D/jgAVfrZ5ZbI5D+eCiLczIYEjSV9+h03Rsgf6P3QYyvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGff4NDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80B0606A329;
	Thu, 10 Dec 2026 02:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGff4NDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669061F0092B;
	Thu, 10 Dec 2026 02:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868015;
	bh=Pu2evsOf9uyS6qE3z3js9xIPlPMFSOLeNbqrWLIQI0s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZGff4NDgG+7sASpWedu5p19tuIeTEdQRvsglGMeFNMwWQie+iHnJw1UdUvElO71oG
	 KphASNztkBMzwbjzeCr51j1hiiZ1JrDoELzflYr5uxjI4vucJTDIqiSAVaVJT2qfjK
	 zYzbJKPtwOyjmrS5DR1uGGzHCOYtV0hxT9NXPyTVd8N72LFXcdujG4VQpZqzWYGbCX
	 CkascFMOfXyKO+zJivpKJiAAsD/NXP6Wc0bWDPMYK4e6CgISpB49k7a+oEMVfSJ46I
	 GPJhc68uN92F6a5C8IwRV632OulsnTe1JIfmVnQn7JsEqTD47D3VR1mb66lZTh7K6u
	 PQF+JjKWdKNOg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BC9380AA52;
	Thu, 10 Dec 2026 02:00:15 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686801389.2759726.8445099299365615030.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:00:13 +0000
References: <20261202211046.3007751-1-poros@redhat.com>
In-Reply-To: <20261202211046.3007751-1-poros@redhat.com>
To: Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 arkadiusz.kubalewski@intel.com, alexander.nowlin@intel.com,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 22:10:43 +0100 you wrote:
> Two fixes for E810-C timing boards the driver's static pin tables were
> not written for, seen on a board whose netlist has no PCA9575 clock mux
> and whose CGU reports more pins than the tables describe. The first
> layout is a reference design of its own, Intel ships it as the
> E810_C827_SyncE_SFP_SEC NVM configuration.
> 
> Patch 1 keeps the DPLL registration alive when the PCA9575 clock mux is
> missing. Today the lookup fails and the driver gives up on the whole
> DPLL, so userspace loses both devices and every pin.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] ice: fix DPLL registration on boards without the SMA clock mux
    https://git.kernel.org/netdev/net/c/dae571a943d6
  - [net,v2,2/2] ice: skip the SW pin description on boards with generic DPLL pins
    https://git.kernel.org/netdev/net/c/5173a63cb747

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


