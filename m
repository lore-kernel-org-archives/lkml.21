Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780503;
	b=Mw205eon+VbV/mZ6PaW8ffogBgBqq1fGv8wyO+MFY7A5PZrnW91R9Bq7vOTiwNC50hym
	 2zcmWJRcuWnHO+diWHkh+l9Pm+K/gC2mmyASTmfBNk5tQjpxmWK/pcVU3xiGAsxR4UBMA
	 IVyftEybaLE7fTd3jlI5lJUuZxAyzOAzPbRK09CE1ixeoi6MzRagfC8KsGOEgvgxSTXlA
	 neMwN/cyYgpQAJAWnmQIrwlrVNfX80aHiaUmTbdkMuo34eLfeJj7tC3il+5E+jrg6tKHJ
	 rAFCUgSQB6ogBY2nBdXnol+45ByMbbK3cNSB/GfnJBqAv5Cc8yO2t3hELB46N2nDPJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780503;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=T4rax96c4q+upiBbkNVm7YUP9eGm8J0xVGeJZApEM2A=;
	b=LCq2b+Ghzi+izBqGonoGW+AqKvtOC6SqWWdpabvjdXboDvKSl0pHWikPOS349dPpdIHq
	 HC3yZTdLV7zN46oy4as3kKBBVGaK7zGU9gQ0vNAIiVfvkqaKyiTAaxULcg++jqJ1/Ot8J
	 vo8s6z2oByO+GyLslOa5bfOryxwGsgwu62Y9C2i+j6uLg2Bn2gFb0qE2qdkMiUO5BpnD/
	 81Vw2LUS0bSGmknE/UkRWNYe3p4RXmE+du98q4Fu6wvSGMdOYEzOTQUJL1YgPNTOBOvbR
	 jV28IKjHqLmNyzWJKXtQ9Xhpj+Up4Ho1y+8AkEPOjcpgAhe/EhIO26/0zNQ203l45Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pk4/utah";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2A0606A31A;
	Sun, 20 Dec 2026 15:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk4/utah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0E71F000D9;
	Sun, 20 Dec 2026 15:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780502;
	bh=T4rax96c4q+upiBbkNVm7YUP9eGm8J0xVGeJZApEM2A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Pk4/utahwFlnEJJSG5cZH+d8r6M9sU6K2JMbUjPM77jzXRK7QyLL+F98YzatqfY9y
	 ou8WZhIbaBcENhvPQheqB/trY/0/mHQ7L4B5VW/qu9bf7hBt2XwtrHUcYOrP7wPL0Z
	 RlcPCkLjY413Pk4yh+0RZHXODcPZz/ZmJnHKbVErv6Nr1+Btgr9mY9545JSClove6P
	 vEYxSv8tE3u48ribGssXEOiv6bdoUKJYQxQxrbFLPEtjfek4iDfOnVAhRZwzFKdwAZ
	 FrFnya0jovI9EcuNiIiEoy3ffRQsp1TFk74FoWVCudt4Gw70X70DZutbTpklZ2Fq73
	 ovI51Db1jBNXA==
Date: Sun, 20 Dec 2026 07:28:21 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Sandeep Haemoon <sandeeph@loljews.com>
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Russell King <linux@armlinux.org.uk>, Daniel Golle <daniel@makrotopia.org>,
 Mason Chang <mason-cw.chang@mediatek.com>, Frank Wunderlich
 <frank-w@public-files.de>, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v10 2/2] net: ethernet: mtk_eth_soc: add 9K
 jumbo
Message-ID: <20261220072821.01e8b873@kernel.org>
In-Reply-To: <patch-0192168308dc1a48f369ac6930336118@loljews.com>
References: <patch-c389a2c7359fa031d97b153db89af4c8@loljews.com>
	<patch-0192168308dc1a48f369ac6930336118@loljews.com>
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

On Fri, 18 Dec 2026 04:52:25 +0200 Sandeep Haemoon wrote:
> The driver caps max_mtu at 2030 bytes and programs the MAC max-rx
> field for at most 2048-byte frames, so an MTU above 2030 is rejected
> and 9K jumbo frames are not usable on the 10G XGMII MACs.

the commit message needs to be trimmed down for human consumption.
Please find the appropriate guidance in the process docs (not 
just ask your AI to make it shorter)
-- 
pw-bot: cr
