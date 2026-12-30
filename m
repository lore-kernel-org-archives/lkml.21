Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598474;
	b=U/uCXrgsuocyqW6McSZvkIRk+bOakoGsllGxsqmpisFpqoSciHc5eG++qo8NXbdrhgno
	 iCV1vlQlG3+Ocyj2mWo5SYh34GXfsMeWchy2UqmP4hx7P69r4Ah9MuI+lL/fzgduUTKcw
	 mJdf87C14BOgSJl94Nc9CpyfzzL+cTzoc/DI6wUfBFRqcUgjDGxaBEy/BNlv1ZtU92Go2
	 ErI1d+hCu1wW5l++ly7M/W2tSVCKq3rzrP3fXB3TBZivqR3QdYqmzjJH1JkMqI0dsnB7E
	 EakASvQUZxpm32eNxGxxR6+VGvDQuDPW69ktyjGjw608rg+nkkWkd6Ztp4eqMAfHSBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598474;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=inbJbYV+9LPGz5NX8xiBSnN5AkoB6NN0M6I3i/5hFvA=;
	b=eg/z0WCxMyA8OseYIz4qc9hcs5ZeSmt7QMQ2iqSUAm9GdOQU93P/MJl/LXOu0jfrcUls
	 tvM9x5t+HGUxl2Q4wajxboTrTz5TZ+J+eKvyLPUDN9+UQzkUeEXbvRaGxeYleZIzeZQjk
	 k6dtvaukQ/Bq93+IG36FFPoeB+DyYJsgDk/xTPv8kAXR4ZFfsiSv1Abyqw/v+HiQTGwMp
	 z30I/GyeglgeK3/6el+FQ9KUNHAR1/dGsX9ZColITb5hgqGf80xXNTjVkMZKmHbucCukZ
	 ceJL+aTkytsK6vYcAtd+x+0jVtLk4rPCc4IdHFKPijiFIWa4/oNig4yMt5TppYqFO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIywL3YW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B72606A685;
	Wed, 30 Dec 2026 02:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIywL3YW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C014C1F000DD;
	Wed, 30 Dec 2026 02:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598473;
	bh=inbJbYV+9LPGz5NX8xiBSnN5AkoB6NN0M6I3i/5hFvA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iIywL3YWdO4LzXcNLOdvanst47fQHyk6jSDat3z5adlHezP5ZseQ3VRy/UbNQuV1d
	 D4/JydR3RJuG2RFR2Eq/FsqmLZFNQ7CsgnsnSt5Lsb3D/4OoGnMdb7/PlG8P2SiqzJ
	 crgbNxHsWeeF0514vdmTnjgs0bkfd8KWslXOPSKd84plmp6blpPlz0Xx/uDCxCaAXt
	 0mLX8INWy6BrPofbdU1sE4mpKKcaH61PdbFtSTA28D/AR6CjHSR7gzip571npRr650
	 C2C0Ueso30RdqugqFsPyLAU6RKR5bPK47Zh7uLcba9rRdBJms+DHREhMVNPKlOjZIu
	 ATzrfKn1xX4AQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D5F380820F;
	Wed, 30 Dec 2026 02:41:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2] ice: fix 200G ethtool speed to AQ link speed
 mapping
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859847229.3146947.9747849495052486216.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:12 +0000
References: <179800900787.3076131.17741693885420815262@gmail.com>
In-Reply-To: <179800900787.3076131.17741693885420815262@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 06:56:47 +0000 you wrote:
> ice_ksettings_find_adv_link_speed() walks ice_adv_lnk_speed_maps[],
> which contains a 200000 entry since 200G support was added, and
> translates each advertised speed with ice_speed_to_aq_link(). That
> function has no case for SPEED_200000, so 200G is translated to
> ICE_AQ_LINK_SPEED_UNKNOWN instead of ICE_AQ_LINK_SPEED_200GB.
> 
> When a user advertises a 200000base* link mode with "ethtool -s",
> ice_set_link_ksettings() then finds no matching 200G PHY type and
> fails with "The selected speed is not supported by the current media",
> and the bogus UNKNOWN bit is stored in req_speeds.
> 
> [...]

Here is the summary with links:
  - [net,v2] ice: fix 200G ethtool speed to AQ link speed mapping
    https://git.kernel.org/netdev/net/c/ad9622ecbfbc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


