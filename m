Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120626;
	b=ePfz5JaHPpaMgyyW8XYJOPyTh5kpAnIK3mrafTFx2u4b0mDxOVjnwG0xq48NFGwoj7wk
	 kCUWSjKDBZ7kFZExNICfsi+VAsLgSNJXDvkp7VGp80oZbiJ/T9uNqd63iQIYBT3Oe9M2/
	 3csEW3fL6Al4IqElXyYQN+vs3X7qWSpESDQEGGZZKwxgEodTzLpTcsTIJ/tOA3ArNkhGO
	 D80OaGk83t9rdS88z4Z7aEkF5HNtku+wqRkog5336BsjOqYySgTPgdcq3feYmTlsMhvgE
	 QoSRdHQFzqNKHOk25syJ5z0eBqMcfgNqhs6XBLXspIKdYYw4fbiyVe9HCpG4Nadvshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120626;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=J/64ydrVQbJ2/XZX7izjxvw/wFSQmzAo5Z1ZiI18BRA=;
	b=psdCGhWbbGcMvP7h5JC2siP4cOewWG6gCqQjWL6DaMYzLG2XtxQHj3olWkvnTcyvcnYR
	 PeA6ls6iynWibk8fUtcxEGDr58phgqgV9/D8RjWxle63v6VQq0GgaZBOa7lswrzWcnVFy
	 4+hVn3iPLAFvmVvHdAIks1xNoe50uPIcG1GljnT4KX+bbCXIrdLHWb+nzoWnCuCN4BBGX
	 ICe8P6+ErtqMUFQK2wzTpP8drs+ivuiVHY3spwAhgCVzBPiHrrLEUOBw11ChOv8ozkOyL
	 5jNZk4NUwd3nhgBl1geehcm6BiP79l1Qo3j6kSwStI5FzN6fWohRgRiNAScnpAVAiHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJc5F32q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F44606A320;
	Tue,  1 Dec 2026 10:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJc5F32q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99561F000C1;
	Tue,  1 Dec 2026 10:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120626;
	bh=J/64ydrVQbJ2/XZX7izjxvw/wFSQmzAo5Z1ZiI18BRA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bJc5F32q8X6zDTUipra7eKrInBqdmfHcUxcAOVzbCysDeRDJuysiPM+Wllg/eH8fv
	 hgsqHCd3fvpCz3UOpxaZfhvlcM6xESapkeLQhVyoT1BH0PUu/FGQVQdduEeMCfNqqr
	 7h9gSukcKkrSUZSgO1cm0m0y0lN2yR7Gtqs1MxtyI68kRHR/2GiBKWtRjfaVGAOuNw
	 i0Nm0E/Jw0jFwgCetQzwk3tiPL5D0KvHZgf1w1OVxwv0CmzD7I72RyERpxKDdNFqpZ
	 8Mh0KxYSCyPO8PInOhGbdOHXWKJgZLV/tSH1aR0YEg2K3SDhZvJJ+RiZV8xks1srjS
	 R/U9VDnVSeSHg==
Date: Tue, 1 Dec 2026 10:23:40 +0000
From: Simon Horman <horms@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: f.fainelli@gmail.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
	shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
	hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
	sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
	manuel.lauss@gmail.com
Subject: Re: [PATCH net v4 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
Message-ID: <20261201102340.GN804035@horms.kernel.org>
References: <20261121004809.1690280-10-f.fainelli@gmail.com>
 <179557011468.3135.5568658065903608607@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179557011468.3135.5568658065903608607@kernel.org>

On Wed, Nov 25, 2026 at 01:28:34AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] net: au1000: unattached PHYs on aup->mii_bus lack mac_managed_pm
> - [Medium] Setting `phydev->mac_managed_pm = true` in au1000_mii_probe()
>   turns off phylib's MDIO-bus system-sleep handling.
> - [Medium] When au1000_resume() fails, the interface is left in a state
>   it cannot leave once it is closed.

Hi Florian,

I understand that v4 included some design changes in response to the
Sashiko review of v3. However, this Sashiko review of v4 does seem to raise
some correctness questions. I'd appreciate it if you could respond to them.

Thanks!


