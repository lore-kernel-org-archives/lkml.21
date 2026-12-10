Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922126;
	b=IaXOAU+bXG8XIPrYOwB9TIkvARrI5F2E4rZkOW8bJIOXTelOhbK3XHjqwCWyP/Z71SQQ
	 g4FW9KL48l/6Z1/2TgU6prgF4nL+E3TedncwjfjOucMZEB/tYnG+5jzWtDSLUUP2LtMxm
	 VXvDvNUGNsB0f/xa4TONjishDE4bbaVk6fGPdy7noPfC6mObMSWYnh8ttKTsWTXRXNd4P
	 j9cWDdn0mI6Xt4R0SZSB52Rg9KQ+RkFkY5vPCmiO+5qSV6K3+5UUNjwZTxKrDRLhYYf70
	 odMM3OIfLUcgnnBjj9pFakjF69gCaehAcZQE/5c3a3aPP9shHVtkgiUkYCE3TBP120w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922126;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1A7aeM7ucSwTtu+xmMAIW882Fhs6LxqkWCkIYJr1l34=;
	b=uVRHFPMcbyHnF3lzmWpoSQfBSq4xfajl/ROwbPJh0Xmz0XogaccVrp946iKcUN9vGjhT
	 BjAZWYFQtZveg/ckUh+pe8Qg9KxzysuX5i7sIft5bGkLDE1+/ITCHVmi2o8gK4JX7Dcf2
	 IGkCVbfXlCAps1oHvYFM6rIMQ16sg8400oc4YAqI5312OhmaFrmvtaLdb4MZLJr520+kO
	 95HGRqTLY4JQPIxP+GA/SKwPSQhhJ7Ga5uLws5LCfyiHjCFhr52s/mzI3VzXGRDAU7uoX
	 kDXjcK0gjlc1JCgSzeAM9sPXqEFANtq+BmR6n3mqZt/1GD8p+ktBqSlRxBn3o1Uj+uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef1GNU9K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A237606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef1GNU9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D57F1F0092B;
	Thu, 10 Dec 2026 17:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922125;
	bh=1A7aeM7ucSwTtu+xmMAIW882Fhs6LxqkWCkIYJr1l34=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ef1GNU9KZUaxQNzyRlGjKqr3qMsRiNVcdANrkZW2T6WqR94t2iVHTO/vc5uXYSi1p
	 W/yRq1Tc+y8Agk8HmouK6pULIB2XSiIUjBRpniJ1ufV32Y4G5tOSPKkvVcEIdvLk+S
	 Gp6aVzue4Fp/DyOebhIhJqzKBIeFP7KI0qyx2CPV0CbnIc4lvKnIqXR1x+KOZbATMQ
	 lDyHPL3NPt5ilIQzscSQxR0hG3859Gtacq2OQ4zrAPeBMEC6juC6z3Dx8/zqbIsXo0
	 Ejfp9y4oOPfx+bcZoMTj1ZB6WOkqXjQ4VqDAAFxrkA2u6cmdevjxYOSNTdpI3kpdMM
	 CwO9bZLLn0H3Q==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, romain.perier@gmail.com, 
 Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: linux-kernel@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
In-Reply-To: <20261210035742.4125107-1-202300460064@mail.sdu.edu.cn>
References: <20261210035742.4125107-1-202300460064@mail.sdu.edu.cn>
Subject: Re: [PATCH v2] regulator: act8865: Tie the power-off handler to
 the PMIC
Message-Id: <179691063145.176092.9480394272965065502.b4-ty@b4>
Date: Thu, 10 Dec 2026 13:50:31 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140; i=broonie@kernel.org;
 h=from:subject:message-id; bh=OB4C22mpC0hxGV5yk3+m1ujCQuoExxk5gJb09Fxzhzs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlbnOxrjkoX/jl794fKuyVWq6JL/0KwyPlDq5ZXX16x
 dnH6WoPOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRml0M/32/731RnPKS//qh
 nQuca5afCPisVtwSntR48feKzt1fErgZGc7MW7lA3yTKTrZWbeKK2Tw6PnfL2ph+Wapt2VDkcpx
 5ExcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 11:57:42 +0800, Tian Xuechen wrote:
> regulator: act8865: Tie the power-off handler to the PMIC

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: act8865: Tie the power-off handler to the PMIC
      https://git.kernel.org/broonie/regulator/c/71550a676524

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

