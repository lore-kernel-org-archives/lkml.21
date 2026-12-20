Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782291;
	b=KyLRQiOaF+AIMQfsMoP4JndhBQVzUVaO5xKKFHXiZmVID/Tw8lmlfsNUiJ+wfTQ7Kiwf
	 4QDzCNcLWLeD/eU0yr9xifz1wfJHk1ziXTojAQnRhro/QyVSgVX+//lL8hmHiX95wxUPX
	 qCHpAhjsCR5tElqHcxDJFHzZhsdvqP24hcgkJTU0COMosc9tKpzmtTvsx7n+nQIxVp5Nc
	 egFIKgnhNKZ8pkf2M8XNBYYFwM0uE6eAbxk5UJEJgLPpU5pZxx97SSGTHn9HlPqMuJXtW
	 XkLO2wqqgr3rMzGY1jfGNSt7h4rg46aQ2Hl6EQU31eg21ra4vfVEgmDKQBW8brv6h3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782291;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CRodYml3hPeC94kXj3reP3qSfo5Af5GJSs5R6+H/BXM=;
	b=zWdj3XIZh8dVXEE6r8Z+PJ3m6QWJiPxc1UkyVrsttfTrz6p9T85rc19Xq9Z9cHMBWPsf
	 0+JmsuwT+sYgBCcYBWZmlw5S3bSeNoqL5w3DcuaRJZFR0FDfqOVDcAH8tmXyN9CM0Qr4/
	 lWtyS7jaN/g1fsc48rRFcekMe4HC4IQkia+7nUiQCufzPbBLuW+Che5a0NF+UsTVL2Eh6
	 SWv6s3jemuZaZuMyCJBAVHLfPeNl/ILIz0SiXy8ss5NG3jLhiFHotEleIEHL9ILe8fTuU
	 ZsE3lKkaMAoElhcnLTITUmrQtciQpP/eQFDLgbZeIVVifZfRYepatTUQ4Sx2sKrlPtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQvJ8EF2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A475F606A337;
	Sun, 20 Dec 2026 15:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQvJ8EF2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086C61F000D9;
	Sun, 20 Dec 2026 15:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782291;
	bh=CRodYml3hPeC94kXj3reP3qSfo5Af5GJSs5R6+H/BXM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OQvJ8EF2ZFTN2g9hcQGqF4omOfO/kMav9pcf6ACLRbuS88HF8XwYcZChHhrx9F/Y8
	 NlZN6px9HLC+Xt9Scs7hzQMW0I8VwHrehXgkS+BFjGscD/UqxOpKqH03yClL0C8nqz
	 4ygQiIfPoq7uRgbo7ABr0XHRKDiS5JUnuUEjRMjvhfrWHe1z/du+9+O4rr0VAx6ohA
	 ofSicogcGuSqyxrLgGWjQakSjaLzyQyqdovdoY9o+pZBo4+eSB2Ytm6uLzVO+6ScNV
	 yNNL9MMn5cnBcT84SzWybtIyOrYKats/cf06ymPnYVF1dC8zktFrmG+Bcib3hevuhO
	 tgFNOs0as8KgA==
Date: Sun, 20 Dec 2026 07:58:10 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Cc: dormancygrace@gmail.com, Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit
 <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Joris Vaisvila <joey@tinyisr.com>, Felix Fietkau <nbd@nbd.name>, Daniel
 Golle <daniel@makrotopia.org>, Ahmed Naseef <naseefkm@gmail.com>
Subject: Re: [PATCH net-next v7] net: phy: mediatek: support the MT7620
 embedded PHYs
Message-ID: <20261220075810.6a44138b@kernel.org>
In-Reply-To: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com>
References: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com>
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

On Fri, 18 Dec 2026 16:21:26 +0000 Gleb Pesin via B4 Relay wrote:
> The five Fast Ethernet PHYs in MT7620 share analog registers at
> PHY address 1. Several tuning values differ between the MT7620A
> and MT7620N packages. Select them using the Ralink SoC bus ID.

The sashiko review comment looks new, don't have time to investigate
so please repost in 2 weeks (after net-next reopens again)
-- 
pw-bot: cr
