Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253084;
	b=gMIXBWaRol+QOj2GcqzJRnRK2BqKUokY0/YyOLjcWUbt+9AlVVq2QPkBy/FlVfJhMfXn
	 V33Q6Bsq9v5fOy44w8MKxXmZWdeW++Z6noASWL4J7urYjFI3zIGKSvon423gFugH2ES8h
	 kd7pGlJt6vzsPSLHDKQ7gARR/7b/RL+05HO1K3JXVVBoL5HTbsJG1sClpP9x6g5ORqBJk
	 /6KEpGCfznepe2dynMZndiW/G5m8JmxhTGuFLIlCi3Luw0E0dbUmSD8shwC20TgvGvFxv
	 0coTWj9I7j6fCDp9D2Lh6Vq3ac8B8NW9hFXXOY+pnC3Z2VmEAXQfgJSLhBZD8mwHY0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253084;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Ndgh+nwc72O8/nZupiPmLP3V3cGQDH2o73Dgj+yDs1w=;
	b=JmPjs9oeWQ2/2B9WyDx+l9GhG1wYrRcoHP0zfR2k/gPEDCw0nvLhOo76FFQV4a4JcvNp
	 oO8cfCXIM6tEPLYbpRdGH4GUBmE19exY4jRU9NyILM0L0KiLNT45j9diwyEp/a4lY4f2L
	 +xqDQ0CpBN6cDjMZnvJl1wtjsphHNNa9Bkh4cQMXZad5xJrgUB73TCZgxhhB/P82VNo45
	 zVkRRsolMtX3mttEONvj/EwSzNqQhRIVJDRNkg+BM1jBvDKZw+l8JQcxNnDbiLKBAc9nm
	 YvSgESRTodQe6MupIh/W6UjvsrBEHF2GIKewZ+4jccLnBpASXPzlrpZXZqq2gHFze1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZTO4/Pd6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F54E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTO4/Pd6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A875D1F01567;
	Mon, 14 Dec 2026 12:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253083;
	bh=Ndgh+nwc72O8/nZupiPmLP3V3cGQDH2o73Dgj+yDs1w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZTO4/Pd6YOhCq1MJ0OQNxPyPFeQEogH23C758gvQNHkW+GxRTcSLw35hRpisHytdf
	 B6Ra3bJsHYGqb5LiVGcmPlM/yd8nEC722yDXSF0qXOt9VPD17ScEQ1nSgysGtJjPLn
	 5cau6ofjPdphy/rfkNTNZCazNXpUcgCP9z17jO68xU8c4Sw8rmDl7i+2kYzYRbt+t6
	 2hgPW8ImP4r0N/hcVqAbps8PIveGAk+m8sVRx5TCvPxTwnmXgOlil1pUv4Ks44MfNj
	 sBJ+bh/87ktmvzHcGP4WbwXgLAYuVhVrslnwIqC4oZH452Q/oTN7dl1XqQcGJS+mHj
	 GbxoQYtzK4ixA==
From: Michael Walle <mwalle@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Cheng Ming Lin <linchengming884@gmail.com>, 
 Cheng Ming Lin <chengminglin@mxic.com.tw>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261119-macronix-upstreaming-spi-nor-rww-guard-v1-0-da72ad9c2d4e@bootlin.com>
References: <20261119-macronix-upstreaming-spi-nor-rww-guard-v1-0-da72ad9c2d4e@bootlin.com>
Subject: Re: [PATCH 0/4] mtd: spi-nor: Fix RWW locking scheme
Message-Id: <179725308140.416080.9009078747719244232.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:58:01 +0100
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


On Thu, 19 Nov 2026 23:13:50 +0100, Miquel Raynal wrote:
> The RWW feature allows to read while a write is in flight, but its wait
> logic was built on wait_event conditions that acquire a mutex. That is
> not allowed, and breaks the wait semantics. The series reworks the
> locking so the wait conditions only observe the bank state and the lock
> is taken afterwards.
> 
> Link: https://sashiko.dev/#/patchset/20260811083111.403453-1-runyu.xiao%40seu.edu.cn
> 
> [...]

Applied, thanks!

[1/4] mtd: spi-nor: Return early in the non-RWW lock paths
      commit: bccfd0157ca243d8fc92413869a35ba517f83e3d
[2/4] mtd: spi-nor: Factorize out the bank mask derivation
      commit: 0200fbcb46516ec5a434fb0bc9e19575a4d7d0c1
[3/4] mtd: spi-nor: Keep RWW wait conditions lockless
      commit: eb31f9ec69436a2eb3c53a57f2104fa1c7994357
[4/4] mtd: spi-nor: Prevent KCSAN warnings in the RWW path
      commit: ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a

Best regards,
-- 
Michael Walle <mwalle@kernel.org>

