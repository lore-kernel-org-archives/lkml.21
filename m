Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.228.1.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025599;
	b=IOini+b9+NaXahcl3b9uqlP3EaJ2QTUSSWD7u3EbS08VA1Exj/X6C2EA35pz89q042qn
	 yp1XkQpIduJ4TXAKApFu46Oldmg4j11Y5dlPTftm+1zHT5QO+fmRYfV4Jq0Hai8JlRUZY
	 oAtq+Clbe8TatZSXnyD4reVFUJqgU828s44BMUtePh2LZmSUbKSSv0UyMFceU+Vhps45T
	 +YkpLmeysFBrpEDsQLv10u48oKulJFLPYxkfODrW6CHR3NOjz2g6oGPdJR8ZwWwnWzU/W
	 OLqA6m2RXHlXP/79+NUky5MYy3pMgeR/7XAC+wM6YF1ObVr+ouQAe4U7kXNZ1S1rOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025599;
	h=DMARC-Filter:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=gBu5fUcxd6+XyBml2aCMp/ZwaS1MLuO9XJWUBjHaw8M=;
	b=UbzrsKG6uhvIr5xaCJ/hZHVfjWSIN4chYc+oE68ZX5zEknkV1wb/Iw3WujD1S21xhaAE
	 2wIV67HGjF+bQEpN1owICVYg7cM83Eq/FtoGiCV8pnGWCVap8gogf8t4Exl6Z57c0ES7G
	 6JZUaHDc1yLu/8SfH42Q54pbznJu+rSzyJ6jt97UVEop5kCSn5ny6V5Ra6q3hokpI/QAa
	 4PcQx78c2LNHsLsqW7JPwdO4uV70CJh7MN1RqxE/tgFC9xJw022wWaJRD/DnYo4n/fTz9
	 /i9Vsgq+gs7hUMzY/sv52jxJwAN/KyzEIiU9/mrP6x0UFJ4/yF/L+risyjRbUczhHSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kernel.crashing.org;
	spf=pass smtp.mailfrom=kernel.crashing.org;
	arc=none smtp.remote-ip=63.228.1.57
Received: from gate.crashing.org (gate.crashing.org [63.228.1.57])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95CFE606A31A;
	Wed, 23 Dec 2026 11:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kernel.crashing.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.crashing.org
Received: from [IPv6:::1] (localhost [127.0.0.1])
	by gate.crashing.org (8.18.1/8.18.1/Debian-2) with ESMTP id 6BNBWF6C2214543;
	Wed, 23 Dec 2026 05:32:16 -0600
Message-ID: <541894156fd191b81df59ed6d4ceb6ea55c4f795.camel@kernel.crashing.org>
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and
 serialize reset paths
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Andrew Lunn <andrew@lunn.ch>,
        "William A. Kennington III"
	 <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski
 <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        Joel Stanley <joel@jms.id.au>,
        Andrew Jeffery	
 <andrew@codeconstruct.com.au>,
        Ryan Chen <ryan_chen@aspeedtech.com>,
        Billy
 Tsai	 <billy_tsai@aspeedtech.com>,
        Jacky Chou <jacky_chou@aspeedtech.com>, linux-aspeed@lists.ozlabs.org,
        linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 22:32:15 +1100
In-Reply-To: <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
	 <20261218085656.3904602-11-william@wkennington.com>
	 <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.0-0ubuntu1~ppa1~26.04 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-18 at 14:00 +0100, Andrew Lunn wrote:
> I don't know this driver too well.
>=20
> Why are we in this mess in the first place? Is the driver structured
> wrongly? Rather than adding more locks, would it be better to fix the
> structure of the driver?

Hahaha, I pretty much wrote the current driver so possibly :-) From
memory (it was a long time ago), the driver used rtnl_lock to
synchronize itself with the reset task (and synchronize various netdev
ops with the reset task).

That said I think the issue was mostly that we should keep the xmit
queue blocked until the reset is done instead of synchronously calling
reset. Wouldn't that work ?

Cheers,
Ben.
