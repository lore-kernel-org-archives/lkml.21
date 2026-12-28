Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497006;
	b=zrR9z/v1RMpLKlDij2QYQJhDLEhz0GHHJ2JQIEyyeEhr5MvYwn2/EIw+IIBeumXIMhSw
	 Z7NeEiuCQM1FQgZHCUFCZIob1ZoTFjP28t9H/KYp2MFAKsIixWzGRfPbQRP+3vtgHqzct
	 vgwr8ytCRtOM4pHQY3198fcwbTITo2dWkK+VEKnIqZi9hpflWsvJ4jiIO+/7fnFD3s7U1
	 gHFT8pJ7TZItF6W0KRkPeD64N62TYNEVp7JfVTfag/jRIyrsPcPfUJealZWll+SqG/DwI
	 0H4NZUYsXb6tHKatmfpOCQe4smljHpAIjZk+H25vBv166K2UEaq4Kuv1GFvCjqcq1vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=d38wnFwC+DtDOd7dd4aciUiir1G4fci/elIrjfhu3Ss=;
	b=KpW3IWiG7rffWVgcKW5TrudINWKC4tEA4Dphu/Mu5wdyqSk/j4v+c6wzDWNdVZkmWhUO
	 QDtuLdgFC2YO3WGyvbvWidfxTYo1E3nRhD65xRDONJL48Ti19rMHzbFtGtgwfBat+mOUd
	 Z76IceJ3bzdlwIQXanLLp+iR5eUND+1L1XOTb8PJONFGzP2lff0r+GNAgNbtXeulzKNrO
	 7twId1wpr243Lkye1DBQ6olR8M4LFvewI70Ksz6g5JktA3puhMmm1+4ZyII9ZnHRfN3u+
	 IWcY8DnpXyoYtxo+s4134avP1XGNCW5b3bfxAohxyltX8JmUStzKROLS3Ai3sVR4DgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnR90E2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DFE606A31F;
	Mon, 28 Dec 2026 22:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnR90E2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CC1B1F000D9;
	Mon, 28 Dec 2026 22:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497006;
	bh=d38wnFwC+DtDOd7dd4aciUiir1G4fci/elIrjfhu3Ss=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OnR90E2Vl4saQEWKndtLkxPevcSMGirSp7SjQSob4IAv50PZV1wx6+WBGz4Bojmk6
	 aOxns7BHxCe5cbaocP4mMiKggZbX4for793TGp0ARTg3wo7/6s5XsjHuF0XbQ7Ze0A
	 OTlDOzz8NQk86Q50o4WeQI23huhWiJrcimyGHvJtkqvz6+Ti73sodEdG1f1S2sVCug
	 eJ4poXcqGpjU3NoXE6Q2kA6wYhlQtj83/B9lmogp5iAUQvErFtIVd3+hLr74Ipt9W1
	 uR8t6aen6R1LSfVUiNVi6qgo16T8+N6MblgjTVuQth7Z0/y+9yxr6BhAxoJtXEmAf+
	 O886KNC2boQzQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D3D3931065;
	Mon, 28 Dec 2026 22:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net v3] bng_en: add the 800G CR8, SR8 and DR8 PHY types
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179849700454.2037868.17220928018465395947.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 22:30:04 +0000
References: <179800892337.3074526.7902873349824461875@gmail.com>
In-Reply-To: <179800892337.3074526.7902873349824461875@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: vikas.gupta@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 bhargava.marreddy@broadcom.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 06:55:23 +0000 you wrote:
> bnge_phy_types[] translates the PHY type reported by firmware into a media
> type, but it ends at 400G_BASEER4 (0x37), while the firmware interface
> defines PHY types up to 800G_BASEDR8 (0x3d). For the 800G types,
> bnge_get_media() returns BNGE_MEDIA_UNKNOWN unless the firmware reports
> DAC media.
> 
> On an 800G SR8 or DR8 port, bnge_get_link_mode() therefore returns
> BNGE_LINK_MODE_UNKNOWN and link ksettings fall back to the default speeds.
> The supported, advertised and link partner modes list all media types
> instead of the installed one, and the preference for the installed media
> in bnge_set_ethtool_speeds() never matches. In addition, no table entry
> produces 800000baseDR8, so it is never reported and a request to
> advertise it is ignored.
> 
> [...]

Here is the summary with links:
  - [net,v3] bng_en: add the 800G CR8, SR8 and DR8 PHY types
    https://git.kernel.org/netdev/net/c/a6f642db853c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


