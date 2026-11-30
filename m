Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010641;
	b=j1NMRmzR0LMrO7hzboEBbPc7K8408XliH8lLWDsbD657zn+2VOC5520I7fKPOrVNhym+
	 Gu5H1klHiNA4Dy9HN0V3+lWalx1cvTN4A3PTUaAigcd67/sAt0YBGdZtGWG8lZ5k3qJU5
	 gRzIxQ004yNY58Y4Qtp2GZ5JGQZlhikMOpT4vEkdhi9PvJqClRyJyEkeZgrL2SXyU2iAe
	 7I0A5I+6//lkZGEtPurl8jl9UWGsVeRBwGZTWd1PSsNyRk8g2lB6Fx1b6sf5ffYOciVli
	 efgNXbZmm6LewbmDPfFXCXYzJZvrVFD63Qux0pGTy/ZPGbc5QzZ8BLa/sjaFV2qT7nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010641;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eukuLsdFjfJYDCtS2GXKAXiHi1dvoa5qIBsesPcCOZg=;
	b=ejBBsCmbAqwdhYIQ3Bndy6P8GAftn8h0hIxpIQuKZzUAQw0X0Fu49lRIeFnN+lnCHpnJ
	 4sWTybnjY3PzZDFo+/t+3k7qGc5Z/gfvczwPeTxJVUuVbdT4PF9z+at8FzQwS5T7nUujt
	 12E95Uh5xF5SthOddM6wkZx3c+ihCka3WVtVl6BHqVo2UXZrlkjdjS87KVtjW7752q2rk
	 QIq/AXrL4HkqF/v5UGDw9zSQYbl61QuEA9YJ5jEBe3ggNoR7evpDXw21FDlnQI3huPhkb
	 S7eB8nevIUu6Uj//c0+7+tqAcOPxdvuKWqOLC9bEYQP8dlHixya9GVEoX+VBhQ0kXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBfHnSb7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75221606A68B;
	Mon, 30 Nov 2026 03:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBfHnSb7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41D0C1F00919;
	Mon, 30 Nov 2026 03:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010641;
	bh=eukuLsdFjfJYDCtS2GXKAXiHi1dvoa5qIBsesPcCOZg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CBfHnSb7Bniibp44IemJBwO7UrO3vkIkTYuG8BbTo4exapuTPaEZ8BiaLfDuXN5X3
	 m0rYf5hNYk6dzlexR+UuCJrnG0zNaXghKqXc6JxBWvNorfgRJjIw31Mtso/ZQ0hcsp
	 8J/A8aGO3pUWxvMTszeNVoM2vKIUvkAr8chw5H1u5TZgMI4rBd2JCEdzBcC4/MzNqj
	 4kaU/n/lcQHRLQguaD4vw38ZWuApPC/F9uj9dppduiTzQG9BHROZYUF3eee8HcKGdo
	 EEA+O/DcqWO851MgBwaZ4EwYJvKUg0w+XW8dGrlnyUMC28GyIQo4JB+sv0O26vR4Ek
	 PH33/DLkZ161g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 34667392EA7F;
	Mon, 30 Nov 2026 03:50:41 +0000 (UTC)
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
Subject: Re: [PATCH net-next v4 0/1] bonding: keep non-Ethernet slaves out of
 802.3ad bonds
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601063974.3033121.11029098632520014208.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:39 +0000
References: <179549697473.218888.8044828119056769556@gmail.com>
In-Reply-To: <179549697473.218888.8044828119056769556@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: netdev@vger.kernel.org, jv@jvosburgh.net, hangbin.liu@linux.dev,
 razor@blackwall.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 14:13:02 +0900 you wrote:
> bond_open() adds the 8-byte lacpdu_mcast_addr to every slave of an
> 802.3ad bond, so a slave whose addr_len is 16, such as an ip6tnl device,
> makes dev_mc_add() read past it. The patch rejects such a slave at
> enslave time in every case and stops a slave of an 802.3ad bond from
> changing its type afterwards.
> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> [...]

Here is the summary with links:
  - [net-next,v4,1/1] bonding: keep non-Ethernet slaves out of 802.3ad bonds
    https://git.kernel.org/netdev/net-next/c/c1e33e4b3afa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


