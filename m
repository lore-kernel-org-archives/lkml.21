Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648106;
	b=ePaQybGjcZu0aSQV4ySQIulKdzt2hUyeIK4jLUatiGa9Q5JWgvzr5Kw8hKxKqiCUBiJ7
	 B+Iah5QYD/EFh2YnrHsd/wIUWH6u91zf641ZHLLjlBD1IC/tWkJwUs+mg8BhOH2svISSx
	 qHCNdRtft1NSbBSCiJWxE427yluJJrSRsYcora/wZGCBSXUHSEtctb2Ecqvw93tF6y0bg
	 WX7LuStctSojVTu3/LOcacMnRn+yfebFF6JWlgRnVG4xCDTXjtonC5FqGTAhHYcIESTzQ
	 ZaQKRZ/+uWDNreCrvl2HZkAUxj/pJ6IIwv1to9FG7Prsdwx5yRehdR8sAd+1tmNz8FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648106;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jjh7yovnKpxBHIWzKoBqYckiWwaAx02ckjcRJJmTbhA=;
	b=yQllxtJruFt6yXbw0sE7AU5HjDdqLuZ4yX7125F0RJX0IrhSuLVV37DHIuu03QVrosRd
	 cI2Zl1HWJdSo0pYzbEKwLTKufG0Hm0jLXlm1i3JxrQ7P2PC2NgloQgXJ4zJF+bTl5Igvp
	 YC9Z65ub+g030mv96xWOfdoMxbcoh4gbHo4cdtxJqigdkghfleleKXQrmbxh183gc9hfP
	 neHMRqpVodENmp3Up0B0/KGceRujxIF5PE+cwCc/jXs8EbgjqidcZrQnLMUlR6/jADl3V
	 DlPZ7TH1crE/O2El7q8DMg1se+hkKJP9izf488JAvSOkH0dmS2ygYHy0RKOi8a22rzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJhiSA+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B80D606A692;
	Mon,  7 Dec 2026 12:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJhiSA+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5100F1F00936;
	Mon,  7 Dec 2026 12:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648106;
	bh=jjh7yovnKpxBHIWzKoBqYckiWwaAx02ckjcRJJmTbhA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SJhiSA+Ssn/nRb5utXGK9roEeXo0xxPfPzEtTUdMiiGu+r97eGF7HvoxPtFsfJIik
	 CWhIQc9gyN+G4Wk8DeYBZsuwJLFcaPVc4YCT3luREAmEiaPLwGgWASPRA8AtpJsDTn
	 3GxUPgBvAwuNZ2mmOK+5uoNAznR2dcmQU/UNk8o8tmJArmOmwRvdqNZuWkKpqMaDSZ
	 +8yzKwGsASAwZC/J4NKTlyQE3pCeLQcvOmWn4pzA005mVx5SRSe7OCJB3BG5efGgJJ
	 Q+GvU0IcS3aYHSgsagC6bGpJYDlsn7cWjTkxfkgmMMCo/T1Nj1y9wx23oZm19EC7d8
	 ByEWv4ceAvcgA==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
In-Reply-To: <20261127163612.280186-1-clamor95@gmail.com>
References: <20261127163612.280186-1-clamor95@gmail.com>
Subject: Re: [PATCH v1 0/3] regulator: dt-bindings: maxim,max8907: for Mark
Message-Id: <179641017610.164407.17906550045442501693.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:49:36 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1783; i=broonie@kernel.org;
 h=from:subject:message-id; bh=1KdlpjgZ3vorfIol3QRkNtmL0WH0MGRmBptThj6Haq8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1ixf9XTuipSTr71W3FglcHvVrr8vBJfHmVR1Jl79X
 Xp9uuD11I5SFgYxLgZZMUWWuCzul/Ulr9fwHVzYBjOHlQlkCAMXpwBMREWJkWH/w03nlf5qRvTn
 50au4MuWVD8xx2+6jK/ZdP4Z0WFNZ3oYGZYxLNrNmn/yuGhc5d4Mx457foa6XVXlRwRO7q7461x
 ZywUA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 27 Nov 2026 18:36:09 +0200, Svyatoslav Ryhel wrote:
> regulator: dt-bindings: maxim,max8907: for Mark
> 
> All changes which should be picked into regulator subsystem collected across
> all my patches for MAX8907.
> 
> Svyatoslav Ryhel (3):
>   regulator: dt-bindings: maxim,max8907: Convert to DT schema
>   regulator: dt-bindings: maxim,max8907: Document LED support
>   regulator: dt-bindings: maxim,max8907: Document io-channel-cells
>     property
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/3] regulator: dt-bindings: maxim,max8907: Convert to DT schema
      https://git.kernel.org/broonie/regulator/c/00dc88c282d7
[2/3] regulator: dt-bindings: maxim,max8907: Document LED support
      https://git.kernel.org/broonie/regulator/c/9792b04afefb
[3/3] regulator: dt-bindings: maxim,max8907: Document io-channel-cells property
      https://git.kernel.org/broonie/regulator/c/f1460f64d3f2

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

