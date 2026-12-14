Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355538;
	b=qGD2+7HGc6Ry0SAFv9QurTp3f3Y7Qf3eLdctLfJthvu4hyeP38rkKwdV5rgjBVjaqnhY
	 QQ8PcryJteY/B8uI+UyTipRSHEFQwYGpBZlNDFAIrE7yfGNkhzDf7/iofRwcEcI5e7r+D
	 m0ccGr7YvTxnZTxq3Ug2JuLvynzjCS2lBgi6uGOOjUUXFsQn/1IzCNZ2pXmJy4vDqLGDA
	 iwrMQuizzZDVGGO7rDCuR8tEQcta1gqGVpHIl7dGlsRUb4pXsFxM9iIoOam1KHFTp1FFG
	 Q9ZrIJgS3o4FaymTN0CVLL6i8Hhs2hObxSBB4sMUUY44/Te83WillizDfW6ABVziNPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355538;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9EX9Ycq+ho3y0C4xR/VUsuAgTerHkZedNpwVXpAvQtM=;
	b=0Qkln7LFhlXAXWDJ3SNS5irDTNFgoxfbgXgE21IwGXMr4YJcmA//xGj/Vuy4rRh179sw
	 EuzmKb4TKXrWHiklUmbIcxQ7aCuq9ajEJL/y8n7HtYA+qaW25q7gzkUQopmlfVclN4IaJ
	 pgCBRUwlxoo11THvI5kdixazxrN7gmsTaT+MlEGJ+1BBzr3tc0FTYG3Zo+VhhTphUiKVE
	 v2OCSuF+IPaiwyGvjMKIYf+ttJmSDgx8Vb2kpJ4RjseiNcr0kkmX0FIpkE23QIA2bNeI5
	 JjkEIQRZGiOGmT2uLSful4P9ESqeyTWPnrzSBrsvhG8ocQHouGEA1V4mD28ORVIjC8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgEOcVUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3F0606A31D;
	Tue, 15 Dec 2026 17:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgEOcVUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322E31F01564;
	Tue, 15 Dec 2026 17:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355538;
	bh=9EX9Ycq+ho3y0C4xR/VUsuAgTerHkZedNpwVXpAvQtM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QgEOcVUEJ5QKDTT4b3p4iDXSbxXi6cVIB1l0x6SKZ/xeIqS4Drl9nyQuZLy39lf5M
	 H44xFygU8R+OHtBvPbHWWKGHyOpDGgxEQ6vcxrhNSwfsvbJZYJVJ4JSe1qor0H5sx/
	 pqWkCUrr/jqny+BOfTNv5cQMb2Dr1qaLAwETnMPl5cs6aTObmjdJ3O1R7pYBmPBUOQ
	 LIdwCe38XTHILl1MVLCDXbcCFxOVAsaUs6+VQ+GFxX1ZL/PRE8Cki59yT90uTyn/vu
	 Pn0LNDEZ9uy7C/63tHiCKF5if0WD1oCXcAmkIUqNSaSW0jYNPCaeaME2mnuANdC62/
	 luvaCYFWdI8bw==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 matthias.bgg@gmail.com, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
In-Reply-To: <20261214133710.2161662-1-angelogioacchino.delregno@collabora.com>
References: <20261214133710.2161662-1-angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v14 0/2] Add support for MediaTek MT6373 SPMI PMIC
 regulators
Message-Id: <179727917087.34690.15857191310381609374.b4-ty@b4>
Date: Mon, 14 Dec 2026 20:12:50 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1873; i=broonie@kernel.org;
 h=from:subject:message-id; bh=j2SI/OHMGamlpPM7wfeTvVNXHKzV1rVx7Ep0yRrEp4w=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVK/jOFmZv/uOt9UO5vsRqh6uApNNHZ6YVjrE17xq65
 7f6b1zdUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgImsLmNkmDYhe6Hf7KVTEyUi
 N/xUPnf19QGDsLaJUYGvFa6o2jbMDmBkWOXxbWb7/jMv01KSBC7nm5ZcbFQ78Lfrfu5C+Y8cTjv
 z+AE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 14:37:08 +0100, AngeloGioacchino Del Regno wrote:
> Add support for MediaTek MT6373 SPMI PMIC regulators
> 
> Changes in v14:
>  - Removed unused variable leftover
>  - Fixed VMCH EINT polarity disguised as pulldown (after rechecking,
>    that was not controlling regulator pulldown, but only polarity of
>    the eint)
>  - Added missing MODULE_DEVICE_TABLE (oops..)
>  - Removed ULP mode support from both driver and binding (not enough
>    info to actually implement that, and it actually was a development
>    leftover)
>  - Added missing IRQ_DOMAIN selection in Kconfig for REGULATOR_MT6373
>  - Fixed set_ocp rejection error value, now using -EOPNOTSUPP
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/2] regulator: dt-bindings: Document MediaTek MT6373 PMIC Regulators
      https://git.kernel.org/broonie/regulator/c/98c27bee6c66
[2/2] regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators
      https://git.kernel.org/broonie/regulator/c/688326acd545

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

