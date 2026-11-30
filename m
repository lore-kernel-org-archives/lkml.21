Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049053;
	b=qcLWs2nyWTVHlW9bWdx6U5jPRLFy68nZNVcYNVfTKkkJT4ZgOaR1j4Up5pM4TAxDc4NC
	 FL0uggbGt8oUIW9XUHGEI4JfjzHE1kKMNNbkoqVgL99iZWZU4Zwubw5LMgh4q/YDz6Pot
	 Z8OsNbODI86aULP3IK2AGJKGoNy3E+ECk3owMoBISqvRfiPm7DBuyWGldwgklannCGwYs
	 q4ELUAcJHgXVByNRVvN2/5/m/4PSY0Rd2ciYI7mrH0lteZN1cwP/TUj9UNNsyki1fY9pN
	 QMIzZ5X31TsvbtEENEvbHdJ+RIY327HtF57nkDlLK/Sura1EP5uk8PXdYTp16b2IQ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049053;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jMCVu4DU6cKVA3+HhdpOlk/bG3HkufIEPptSCT8Fetg=;
	b=H6cZSEt6Q02bq6DICeLLKAzUkYGk2+2G5tngcE7AJu7h71AMw1h1pyJBNcUcwmROpi57
	 QEsMMY6RHHMn7B+3zT8EgEiTCJCxc4iqySbHPUBhmypPfu2+pBXgFWRssWSMny7vMuh5c
	 ctYz5emb55ad+xOAEfs5l1vuUsvH3j/8ow69vF0TgEDbU9wMi5zPLrn80lfEZeHf8cYaK
	 eI6WpeXhszEg/XY3UKa/5E+DCIp2i2PrTG3lDphidcgPpd/kWuvVLPMM25FvyQiEkYPZq
	 z8JXMJLoWhnLTOy58mVT0j7yprWkf/SSBwWL27LQ0u7OsnM+jzMF40MI9GSv92/UgxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en7ax5gl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2487A606A325;
	Mon, 30 Nov 2026 14:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en7ax5gl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 869461F00896;
	Mon, 30 Nov 2026 14:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796049052;
	bh=jMCVu4DU6cKVA3+HhdpOlk/bG3HkufIEPptSCT8Fetg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=en7ax5glWSUnmuyJ7N2HA5tgnKNRDkgbVPRvfM0AiahS7SwMucuMc+oY4kLVgf8OB
	 KSqLxGbI3jnlVko5bnnkr04/Kj2NDKT85FChZFxqca6yt0e+H2M4rL0KlR0xU0BTCM
	 eV1N6g2Vj2JIZkhmc3wL45pdMvzCMKf66Xg/ChOC4ZJrNriPHwV0VzRmiSsOgtfx9j
	 ubJ3kDrmriEYDmXZ6MDefo8F2yggsVL3rteF4hwd/PZmTJbZJGU1XwDhTT8lSOpIfO
	 WLvzYcErWqxVnJEjiaZCq3gAhU8X3DFdN1c26uOfp2o4/WxQcGI95/z/uN/QP8ngSp
	 hFT7J16DVDVrA==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Cong Nguyen <congnt264@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261128164039.1831620-1-congnt264@gmail.com>
References: <20261128164039.1831620-1-congnt264@gmail.com>
Subject: Re: [PATCH] regulator: qcom-labibb: use the platform device in
 dev_err_probe()
Message-Id: <179604303634.253439.6911609186261922134.b4-ty@b4>
Date: Mon, 30 Nov 2026 12:50:36 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1157; i=broonie@kernel.org;
 h=from:subject:message-id; bh=JZsP5eyrihyYrO+rL23vOnocfirDnzV2+su4LgmCkcM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5O2YqTvo2W/GU8KGA/tyrgrMW8bBwazYdaQvanDQ5q
 +3bwkelHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIzFqGf0Y1jx3W/YwJCU3u
 bDvgpzz7+TdtPoZkK+fbb7TOSt2W3crwh/O56zQd/YPP34c5bMi1DWHpPlm+dtXmhW9/feeNTph
 1nR8A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 28 Nov 2026 23:40:39 +0700, Cong Nguyen wrote:
> regulator: qcom-labibb: use the platform device in dev_err_probe()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: qcom-labibb: use the platform device in dev_err_probe()
      https://git.kernel.org/broonie/regulator/c/21cff6dd85cb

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

