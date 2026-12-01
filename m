Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122709;
	b=nj3rM2/Jsg560GKFTr/6hac7ng46cPGyH2+Kts1MKAimwbPiScobn4/g8Zy3S9lx2PDB
	 Vvir9DzfG9UtUtr8siegdO/D0DhJZlhxf5y6fHXZk1fAeSjzwsSU0Lxh29A/k14a0ASGr
	 6jlbrvr7Ph/FnBpjhLKaVU8ZUuA0tPM0xvwdrN6C++RB+hSebuIYs5HCDpmrWKe+E21Eg
	 j2jULEODSyAc46cGBNha98WC9ZH2zT2MaQAO312QP663vvaXZIFaTZ1sMx14YU0rIAcqT
	 uRHQVymtucrA70yMyfY0y4I03uJTaaLEYHsTuF5C3kjLUAXANdvDyt4Z8Tj47GzpJkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122709;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rI/lnyT1UOJVc4p2i/w+kTtjE28fADV3uDL+n7DYOvo=;
	b=p/cVXnj6hrsxa8dyiQAkFwoXuVxY8tSMzDnAsEKBbWd4t/WIvoC/dUzF3EXGsUsLxysP
	 HHr1MoYEwithXFeGgxzkXysumhwyhIfFg6aVl2l7x+TDsaj7+HS1DDQTzIEKu0BIVhwg9
	 ojgiJHgXjHeJubxMbnDE6m9DspvOoqwsAhCkaGIfBYctA8mP+6Pa05TdB0CmzLph89t2x
	 dxHRPBxNbhgrIf+Tsk5APimoNzI7oVTLMKOKPO5dirauiY8nDWfUXgJOVSj1vYnxSaxCP
	 5tOVUpRMah0sTawdOn6CORQgyn+gTwv1qv+LmNrzXzLR8SULMyz9pcr4pdbIkdtwRXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3WB9AhC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C7A606A327;
	Tue,  1 Dec 2026 10:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3WB9AhC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413851F000C1;
	Tue,  1 Dec 2026 10:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122708;
	bh=rI/lnyT1UOJVc4p2i/w+kTtjE28fADV3uDL+n7DYOvo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W3WB9AhCbrwCwsgaUr4q9MHPH33Od+ru6hByxR1RUAywrMthJKX4MDo3EZ2HRULi5
	 7HYFMWWthnB2nMfLKqin3Mn00yo6O8NxatcVuPIB4LkR/RP7VZXjuqsWSGdFuKR/Xl
	 x7YPfWCxWV3E4pt0dflTAYHK1wPbuNWt1gSNqF9lE/0qhThIfceCKz+/qsaxmEUdco
	 83TZVa8SVrmgQyfD3X6NZMRRMEAOxPGoJUgZL249Ns3ymv5bWjxjxNlVNa9Gn4GlA8
	 8kwuM0+isLq3C6KJ/q2iVDRac3QZ+wRK8phBwFWZKpSznULfGLDntUMSM6mwj1yGyO
	 ELpymIhFtgiYA==
Date: Tue, 1 Dec 2026 10:58:22 +0000
From: Simon Horman <horms@kernel.org>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>, David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	open list <linux-kernel@vger.kernel.org>,
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: Re: [PATCH net v4 01/10] net: au1000: recycle RX descriptors on
 allocation failure
Message-ID: <20261201105822.GO804035@horms.kernel.org>
References: <20261121004809.1690280-1-f.fainelli@gmail.com>
 <20261121004809.1690280-2-f.fainelli@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121004809.1690280-2-f.fainelli@gmail.com>

On Fri, Nov 20, 2026 at 04:48:00PM -0800, Florian Fainelli wrote:
> An skb allocation failure retries the same completed descriptor forever
> in hard IRQ context. Return the buffer to DMA and advance the ring even
> when the packet must be dropped.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

