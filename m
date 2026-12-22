Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967437;
	b=ExhyjBSVtx/F5NdV1ljNT6wx3Q1M1BEZqRgRgbDQ8X0g16E7dDNo6y/XqpR2pDH96bFd
	 8g3YB0ENRLwPRQiMSB4OSKmOvpHA4oMuB9njxm81kpTQ7CnA+6Yt2Y5F4Yv+13f/t83aX
	 3Q9oUzLThsXM+s25/9cAFi0pOS1qzDd1DT5tttdvkJa8ycJgN48kWifJDaVXqfCoar5Jr
	 S3dCBHGyx40hdNfu+HphnYnksqLiqqUNJYQ6LziXh/jz3pypFFbUtcfK3C2DyYBdszJdK
	 rUokvE9fMSfAtxY+WAOPgJYzF7kLb0opthyAsqBg/gnvuwPh4RmKJEDbrLOiv+IrvkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967437;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y0sZc7dk9Cr2pg41U8wtGihTpex2YW1RWIUah6nVmGs=;
	b=rnThTOLRvdmFmzhgW/Ns8JY5MubpEifNOIm1tbZ4EVU405KBIfkUPFQhI9SZ1DCwDJrR
	 8JcvrfBpejiIVCVD/fEMznWacEB0ylB0sPxmzbbHyTtaWS9OF48LWzopYriCR3NLBhzkS
	 gWv/5wfVJ96eQ5kzX7QmwOM4lrVcx6wHSCxdo8MhVaAkOW8nFUHLQC9z5ETI5ETarskFM
	 4grzyrT300ZpkqZw3B508iRri1qXa7t4btzm6FI6FVDdQdrjwbkN3DT8oF34DwgqR5bgH
	 3RbfXWW2R5Ikkgn7Vh+4Si++pdEgEaBnKalFoa51TAmyzu03PQsi7aW7XfV5PkZXGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mr/7eWHs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DA5606A31A;
	Tue, 22 Dec 2026 19:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mr/7eWHs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68AF31F000DB;
	Tue, 22 Dec 2026 19:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967436;
	bh=y0sZc7dk9Cr2pg41U8wtGihTpex2YW1RWIUah6nVmGs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Mr/7eWHs7zP4LjLvAML1olcCHPJiDS2xCpew4HUnNlUh0DZGmaahmxu3QZPMlatAZ
	 ACRIUpUzeSUBB8R+esSTpj2qjiSplaQv/HY8qEH/+pupLfqBhyLVIbnnWxBGYq1Anh
	 LMFVgD4wk7nh0EJR11Br5WaHh1GCtpdIEPeR2dP0oQRRREeUq3oIDSFHq0KJc1GOAC
	 74/gBodj2/0udcHAag18csFjh/oouOPax1s6+AF6tigXcacPPq5Jy+cpKmvLbEEdN9
	 bkGfWB2bldHrJY6fxh09/AOTVxd2CSwCAHYZIa2krtGpR2Wm/1DxL6C6Sv/L6gtifU
	 LITYPBR1xIf5w==
Date: Tue, 22 Dec 2026 11:23:55 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Abinash Ray <a-ray2@ti.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Nishanth Menon <nm@ti.com>, Santosh Shilimkar
 <ssantosh@kernel.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <s-vadapalli@ti.com>, <u-kumar1@ti.com>, <srk@ti.com>, <danishanwar@ti.com>
Subject: Re: [PATCH net-next 0/2] net: ethernet: ti: am65-cpsw: make ring
 sizes configurable
Message-ID: <20261222112355.5ec016fb@kernel.org>
In-Reply-To: <20261221083115.2203565-1-a-ray2@ti.com>
References: <20261221083115.2203565-1-a-ray2@ti.com>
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

On Mon, 21 Dec 2026 14:01:13 +0530 Abinash Ray wrote:
> The am65-cpsw driver uses a fixed number of descriptors for its TX and
> RX rings, and users have no way to change it. This series adds support
> for setting the ring sizes with "ethtool -G". The default sizes are
> unchanged.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed

