Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719183;
	b=HT4Yt0LeIj0sTBiBOlplsJoI4oJ+Pg9kgRy3bN/i1Ler/MtJzWKrSl6kaK2VdqHr/QNo
	 720sSlAPNB8wmYJy/HlGXXnOfbye9t+jV9zL+omRjg/dtHf/Hni/H1i3yjsvWCysUvlxm
	 t15fRfnreDavt28+uALgtOMobWT7C/ZOm4bbCnohXGnouleT/TdSpl1+xFOq0ZkXGVGOz
	 cAZR6nZWcSF8ooDRxDmTOw/Xed3SDSJw1gTQVMeQd7YEN0Rsr1//CXowe8t26L1KMhjH4
	 Jef3uiipAxbhM9fUJHN2EJyz8UjijrXdr2xIZhM+23dEXGHZUbBN+bb82f9mV2QKjew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719183;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iWttfVSsxWmCZsoifLwCWo87rm4NnTr0WKRKEQ/risg=;
	b=bN2/rWOuqNa96GufyQubnFj67VELz/uin9pOPr9dzwzXt96+NvbaEAPSh9EY6nzOHTJc
	 xYAmhnjoN1SeLHMBwDuZplMSbdRfUaCaxlRXaoF226WnfpVPxjX2PhdzK+A0laHJu6dxC
	 C3Nno8oiefz/Q3+k0469agHhwvtv7GJaBx8l/ZsqH80tOOcE/lQeogmEnfd489ypqNgOw
	 JUnUWJ6AddFXfEAKAiA/DjG0ImtHradiiyHfr5Cl4wtvhPs3C5h2a5w/+Qg9kxXExFh1L
	 0He2260sThJlkZPRsKKJGpaty6fedfl+J58CBcUo9eTwjSkrLsbJHoSIoqnuie10aiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVtGR6cL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5D2606A32F;
	Sat, 19 Dec 2026 22:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVtGR6cL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72F4D1F000D9;
	Sat, 19 Dec 2026 22:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797719183;
	bh=iWttfVSsxWmCZsoifLwCWo87rm4NnTr0WKRKEQ/risg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MVtGR6cLYW7qXD6X0NtQotq8ngTKrilwbIyxtPSkkMlYz9vK6WAlwRBBIxOcsqIPj
	 ocn9gdwFxsQT4nuowUZd6afEknyM1gPzdQahP9mufBUt2UlRSjT0o2hNc9reZ/6QXJ
	 4UXz0jdJPUXWWs7r9y5E3V9Ch7oCmvg8yqhINHfm/vOVN5bufgtbgvp4STqY6Zzfqv
	 YmTy8vXABZQwJLtd4kx8/Zra1bsNy1lk88IjjgA7Ia0y728YAF45NwuBi2sVEXb7yu
	 r6oN/VfV6RJxkNIxlc/oI1Uct8N1rg23+JhfCl0rnv8GxRXTaNjSEi8m9K5eC7I5Zz
	 FUZE5abseYPdw==
Date: Sat, 19 Dec 2026 14:26:21 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Luo Jie <jie.luo@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andrew Lunn
 <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
 quic_linchen@quicinc.com
Subject: Re: [PATCH net-next v2 0/2] net: mdio: Add AHB MDIO support for
 IPQ5210 SoC
Message-ID: <20261219142621.37f6c251@kernel.org>
In-Reply-To: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 02:15:07 -0800 Luo Jie wrote:
> The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
> reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
> register window. Each 16-bit register occupies one 32-bit word, and
> bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
> MMD31 and two debug ports) while bits [17:2] carry the register
> address.
> 
> This series adds a small MDIO bus driver that translates Clause 45
> MMD/register accesses into offsets within that window, so the PHY can
> be described as a normal child of a standard MDIO bus. The PHY address
> is not part of the window, so the bus serves a single Clause 45 PHY at
> address 0.
> 
> The controller takes the AHB clock and AHB reset for register access,
> plus the system clock and system reset, which must be enabled and
> deasserted before the window can be accessed.

Please repost this after the merge window. We seems to be missing some
acks, and it's late to add drivers / kconfigs in this release anyway
-- 
pw-bot: defer
