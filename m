Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253081;
	b=jNHRRzvIDeQWqq6GBLD+0/nxs69qm+LShwhhgemXbUtnD1gctwT4uRC+VAo4YVELKS2l
	 cnryvfMWaeRMgJN6gIwrYBISPqPmm3cfzw5bur+1h0OO33/lIExLk/2pWKb+84EzAK6O3
	 D0sjJzg4QRdOmhDLfmFBd47Ikyw5olmFawlBgBcuA3tvq47bFAkHf14yJXk2WS0YEX4WN
	 LerTFPhmszlK5x/hcnTaP25zYAtMsCgUutJEiYBUOLEUb9iNj1Zsw0ak3vIucIQlwWP0v
	 pkwTe3Z734ww+k2cvSh8UAGuPgsS3BTH2VMsL9ujnTCxk+Atl02KL/wc+L5Udkge40Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253081;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=GjcmYeJp9bNlUDnG8/ZekfFAf6ZDpU3TU4YV8o6GKK0=;
	b=M2H2QYNy/NN2x0efsQj97S89D242/atl0aWMamZ3ar3/5arIrnTlc06BYnpGuq85wLJp
	 sPtrxNiftIbE4Gh9VuUuUewXBqxze+7/PKqYVmi8yYjCaTYBSmugyT6/eSA0zCNedVxWs
	 qfznm/4dQ/KfXkMNd/WCEbR3tZRDq9ZBRDfWU6B373jjGHRA+icP2xOs9eGdGycy8Ix5A
	 ZVQhgn9Qy7HgmsYusOBpRmtu+v5nZTfoJH6f1qctC0PI6cBkjufA77vzlJePArgy/yxSG
	 ds1Scyrm0qketFv5rO4tymdOFDsoxKNWNWzCeOzFFmDmBkGF7i/npn+9L2k2T+87vww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdJ++u8H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BD7606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdJ++u8H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880141F01567;
	Mon, 14 Dec 2026 12:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253081;
	bh=GjcmYeJp9bNlUDnG8/ZekfFAf6ZDpU3TU4YV8o6GKK0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kdJ++u8HkuELN25b7hV7BPODx94gn2lX7ZYucUuiQH9r0F90qqjctcld196nI038u
	 8QLxeikow9InymAIu4VnoxvvEPGAvmb0C8fkxTHO76SWIX8yvseAO1FejfNusP1mQ+
	 7Tm7Oc5VjWUfKKWsN517FgnVFwUFWS4pcsCO1LcPHaoSnc2ZtKKENV2fjEnz6D5XEM
	 2WMP/fV581jfIIcFyjp/7cE40xi26nE2MAGUn4X+KP6Nbq7r0v0AdHi9hF9fNbzvCC
	 jpKS7qysAYeMk3X/S8u5r5KDmHV/Ede4kxr8+Tu+FsNs+99wVltKm0/5MBFs1Muw6I
	 FhOmEnHWH7SVw==
From: Michael Walle <mwalle@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>, 
 Naresh Solanki <naresh.solanki.2011@gmail.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210144816.2448310-1-naresh.solanki.2011@gmail.com>
References: <20261210144816.2448310-1-naresh.solanki.2011@gmail.com>
Subject: Re: [PATCH v2] mtd: spi-nor: spansion: remove the duplicate
 s25fl064k entry
Message-Id: <179725307927.416080.7722413009887930323.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:57:59 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Thu, 10 Dec 2026 20:18:15 +0530, Naresh Solanki wrote:
> The S25FL064K uses the Winbond manufacturer ID and has the same JEDEC
> ID as the W25Q64, ef4017. Its data sheet (Spansion S25FL064K_00,
> revision 03) also shows the same status registers: BP0-2, TB and SEC in
> SR1, CMP in bit 6 of SR2, and it supports Quad Page Program (32h).
> 
> The spansion table is searched before the winbond one, so ef4017 always
> matches s25fl064k, and the w25q64 entry, which has the locking
> information since commit 3b1fba74306b ("mtd: spi-nor: winbond:
> W25Q64JV-Q/N: Fill locking information"), is never used. As s25fl064k
> has no SPI_NOR_HAS_LOCK, the block protection is never cleared, so on a
> W25Q64 that ships fully protected, erases and writes silently fail.
> 
> [...]

Applied, thanks!

[1/1] mtd: spi-nor: spansion: remove the duplicate s25fl064k entry
      commit: 30ddb852ec652f6017a3a867b288dc1bf195b84c

Best regards,
-- 
Michael Walle <mwalle@kernel.org>

