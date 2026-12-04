Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360416;
	b=ILC2qFhXeABqruMSLqsJxw6vVUn6klclb1iQuj3RrQwzWsBwHF5SoZqamVTQ9dxuedFn
	 y/DMYiGenQ0hGm0NWqfmuEetkqToaoaVi1z+NI3GCJr3R2ENmwF4BRO8CmT4sVC2AGgsZ
	 e4ooeSiLW+JimVJRvapCEzTMry8TIkfKFvD8vGV+hFZWGj+CBWM2UnGtVA11x/NucPGHh
	 /whxPcdWvg0HCoTf0ZaweEWWfMRWuCOwib7Qo9z43VVMQUrIANHK/Kq0ANFaEZw+RnqWo
	 zBgFMnn7qgQ3F+98GC1k0DlfL9dIJx5SckeyJf9lE447HSSX3f02mKjeOpPosS/G/Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360416;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=uzYDSCTngagMgAC3nLiX4PpnXwKzUZh7rslQEnwNxAI=;
	b=AcTGhWWySjfgX44wqRqrE9gptRjVJx/mVlpfzff+nhH2mCehePae8TC8szVNIHHnn51g
	 2Q2+TdyAmyuClMysEn0HqXHXTj6+p0P3/M7QbMYupdHFTIW3ufVwtbQO1D02xZ/lnCTmS
	 8s8Dt1un5M68ZgpW6Ss/1OO8vysNn/6DGdHKgAaBVHJzc1L2OwKyF1nVgg2cb0bCM0P8G
	 pH8pMJCZJGpTz912Hq1qOGgY7PODSaxFaaz1mTIOPy8x0f3aPlRbBryPyr4HO6OoFnvF4
	 Un4BhX1sGiD83c2JQmfuGtjoBuX/TEim329VvtuK/UpxgXXdo35NmBh1QOaL2I8n0TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIn+LUab;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A18B606A68A;
	Fri,  4 Dec 2026 05:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIn+LUab
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A1F1F0092C;
	Fri,  4 Dec 2026 05:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360415;
	bh=uzYDSCTngagMgAC3nLiX4PpnXwKzUZh7rslQEnwNxAI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LIn+LUabl6evkqIltnJkr+BiTZZkVHGAiizebt6IugzWP6wG3vROfgpfws9wFfBnj
	 N/IRinUryD9DjRKeSSyFt0uEvCC3HINn3Y+54G6zD2lv1wbPM1MKlcllVpDyBOtANM
	 7n522J2iZoIPdy+4nb8W4G5BbkDCGzob1OBorzvI2/2WPMGXMkxQCel4WlogLO84CZ
	 93Jnv6fo+E8JkkAB4Od+mrjB6YE/EQAqcQlFwdQXxqqHkUn1MmSK+219e1m3ncxnSa
	 nOmYqsVZlYUBVFfoDEwLG7hb06fcrtsNyoxwLJ07LgLKb1ICMkDmYWwQHPYFOJJX9P
	 wwXqZFihPPXEQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BF63924A7A;
	Fri,  4 Dec 2026 05:00:15 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/5] net: dsa: lan9645x: add VLAN and bridge
 offload
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636041414.834438.17341319736561423274.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:14 +0000
References: 
 <20261127-dsa-lan9645x-add-vlan-and-bridge-offload-v2-0-84adcd919dac@microchip.com>
In-Reply-To: 
 <20261127-dsa-lan9645x-add-vlan-and-bridge-offload-v2-0-84adcd919dac@microchip.com>
To: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard_=3Cjensemil=2Eschulzostergaard=40?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?microchip=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: UNGLinuxDriver@microchip.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, linux-kernel@vger.kernel.org, netdev@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 10:24:48 +0100 you wrote:
> This series adds bridge offload to the LAN9645x DSA driver.
> 
> The MAC table is keyed on (MAC, VID), so at most one VLAN-aware bridge
> can be offloaded. VLAN-unaware bridges are kept apart by classifying
> their ports to a reserved VID per bridge, so up to 8 bridges can be
> offloaded in total, at most one of them VLAN-aware.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/5] net: dsa: lan9645x: add the analyzer event register
    https://git.kernel.org/netdev/net-next/c/55647af3375d
  - [net-next,v2,2/5] net: dsa: lan9645x: add vlan support
    https://git.kernel.org/netdev/net-next/c/54d9547d8c71
  - [net-next,v2,3/5] net: dsa: lan9645x: add mac table integration
    https://git.kernel.org/netdev/net-next/c/03f8db414f60
  - [net-next,v2,4/5] net: dsa: lan9645x: add mdb management
    https://git.kernel.org/netdev/net-next/c/03e7596844ef
  - [net-next,v2,5/5] net: dsa: lan9645x: add bridge support
    https://git.kernel.org/netdev/net-next/c/0f52bdbec7c5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


