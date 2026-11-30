Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127100;
	b=gO8PfKGXa1JlUn62ncYD2ixo8JfQSoOVCFDtTzBCP3uwKycszH+uFmXjUNCzN4Zh8ynN
	 zOWWOiX6kGwWir1HjkNgPmtzy7IJN2bEgd3L6ZHqzoVCw0cCbpnBVBgvObXgKdwU7w+Ow
	 1OKQYLOGDA2jZqGidXnrA4Wf4rUfwqzNl/U/2McDhiOpA+mqpo2pX2oXIdqx8mBVBZQo0
	 VisLpaFjHQ7UevlouhRU+UYdub1Hoibv8B++zbAIo12x2r8afJ+uSZSSt/GWdYSrHqSgP
	 x3Mb+F6wpkevbR5N7I5trb2Mv9WruvxlynCLO3awcQ39z2KRhcfqsYWujK70rMKphyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127100;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vNsARH86IyPGNLNT7CVd0w+zN2xIVFWhQSAuIUM2D2w=;
	b=euRRP73sCHPrjARbedUlx/A3y8RokeFMDaZUNL58H7h0SmnuCMcqRt1zUWXfzMj05tbO
	 A8YOVPQ/pWmXeb/4xAA9bJ6xBykQzCFiS7eVTJNefV9NyUs33ueUAeZd1M4siBgrfxFXr
	 kd2U74Nj4ihmDcJ60AHO5afjNqO08VGgs5h5Bc20scbxikNhBaxoIOg06B/zR8g/njc3h
	 93VM1ZirUDBkwBOSejk+nyp0EbOSVEYaNcdkl00mKS1LjYPYjBkv1NeEYTvIN3EoSuk3H
	 bwJPrXCSTiG4nNCa4nB9+YrKZFkhCFh7nUp8UEOrxMlfEV4canpBmXH435l46RYYiYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3xCC7kG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC21606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3xCC7kG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980571F000C1;
	Tue,  1 Dec 2026 12:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127099;
	bh=vNsARH86IyPGNLNT7CVd0w+zN2xIVFWhQSAuIUM2D2w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=d3xCC7kGqVhdrI2cKGut0+3Ll5dGe5ACMyZ7uGw4jFW/zT/KX8sXJyeB3MTgw8rGi
	 b34aU/KNvcS82WDanAPPLJPd+iSGhn0kxcfLNrim8qnN9DtgrC3M2Y5fhxv5J1RdBg
	 VrKIhxYoANZlHOKb2KNouXX3i7++wKT/hGSm2Z4pIsPShKieOCRON/SD9e9cVPEsVv
	 3ato5fsTzIFUMLcAkzwtt1QqJLG6mbmZ0AbuHoQRPDK0ScDx5/M9cf8r+tWifGhEsw
	 1PnbMieHHja1Lxx0FCL/opEBFvoFexjfCsn6qxccvl6wlca2MIIDJ8YZGxRqrWSKLV
	 SIV/kVya2bemg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jiawen Liu <1298662399@qq.com>
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <tencent_EB75439D96001D7F832A95EA118AF6214709@qq.com>
References: <tencent_EB75439D96001D7F832A95EA118AF6214709@qq.com>
Subject: Re: [PATCH] regulator: fp9931: fail probe if runtime PM setup
 fails
Message-Id: <179606771191.2325516.8133551773060061266.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:41:51 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1134; i=broonie@kernel.org;
 h=from:subject:message-id; bh=SrXG2Bwac0C1LkpflBDzsX5lUcSCedc+k9GXzkWFOpM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dlY4TJT/PGOv3FMv3YtHJ5T4VqlJsC49qHFd/8qvb
 Rb/PSsOdpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAii4UZGa4FK2XdnBCs1LZx
 nYra6bWKdxNCU0sK6oXfTLbdyDftVgcjwyPppdYiCVl7MjmS+zRdPEX3qvwJkntl1PYrql5qr0o
 gJwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 17:44:31 +0400, Jiawen Liu wrote:
> regulator: fp9931: fail probe if runtime PM setup fails

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: fp9931: fail probe if runtime PM setup fails
      https://git.kernel.org/broonie/regulator/c/4ab469e86ed8

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

