Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123986;
	b=Mk1CRnHpYzpWi8HbhwdO9qVNs9yNxfgct6SqCIejSkno6g2SLYLIxpQphe6rM7rv5lQp
	 gvc+gAbpb8gn0XBUlmkqc+vbnQxWqSZiuY+YNpuOC6OHpLTZyciILeaEiB4UY3PDly1QA
	 70BFtURnyXR/NdLZfQirO8nxXAsEgksaaQ/dgy54dXbL7IhcUrAh/vqH/Nqv/CIZK+fm8
	 sKRcJYlOKhvC4EJ51GPQOv5dYpavCzZ/SvvL/OUCHucw6gYpO8KpVmDMRuXL5nX280mEo
	 Y+J8jLJumd314sL5ulOmvCZVZgGZUQZLNGMXp8FMmtn0IbM9zhxthO+cw2EafDEf7jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123986;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=c6Nhp3a8csHxk1CEeVzY7Ln1n+LaLkWYm3LdHdE1x9c=;
	b=dmiLrIfI/VHBVQIxi79B9lwEZCgg5VpBjVajMRaj1H/VgQz1+uQn1a8vGPF/fm4DwP4R
	 Yvud9aKzHUZtEQzn9s03jrk51UKyRMe7c2jwyXsAaL9CxtZIsvRHKglYE3X6uWSmiijOP
	 uS2ydUtoGgNmoH2y+k2vz/8GWl9SbBbvUDGox2wRnr7B1XIOTHE0BsNNHagOCkyHna7oR
	 bXAT1BSnzik6A41gY4/LNUQyTJSEg5T72Na/wQwfSOO4++z9gmjQIcYObFDDFoco9Lvfm
	 /jhqhw4m2g6FsRESMMC7+gtYc0KTZ8FOR3hef2vKp2hFqdh6ufiyr/HbSLLgBhxXzgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1sqogeG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03EF606A329;
	Tue,  1 Dec 2026 11:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1sqogeG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8BC31F000C1;
	Tue,  1 Dec 2026 11:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123985;
	bh=c6Nhp3a8csHxk1CEeVzY7Ln1n+LaLkWYm3LdHdE1x9c=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=T1sqogeGzpv8oQT5w9CfiUzK6LAM9VVk9orISNRH0FceT95qxvZHCFu+sspBds8YH
	 1E007mdfh2548jRzQDSTvsAoRUrjcw0MHIsjlZOT0FTpvF3saIf8EnOWUQRHpI9C4g
	 qADDQJv5Z9ZKNClAVLnzXfFTjNICffstBgMQXMOsQx87OsdsO2uHU3NqZRntNft28D
	 HDJ7ly5HrhLR0qQbz6hYPSU+v5Kc7vmkHYvR0XMsyAWo2XLO9chnfTOXkGIP7P0Il4
	 lnMumaPPDfPdc2Yt75wv7X9y9LcD4MBsnPrqt03wSUrnJJKicUxVyXiKRNiCjEkNXR
	 qTr7X8aZkX9nw==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, Pengpeng Hou <hppiscas@163.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261130131710.81970-1-hppiscas@163.com>
References: <20261130131710.81970-1-hppiscas@163.com>
Subject: Re: [PATCH] regulator: qcom-refgen: select the MMIO regmap backend
Message-Id: <179606487631.253439.11969167382263236426.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:54:36 +0000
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
 h=from:subject:message-id; bh=XHwty8A84Z1SStwd6z1V0iSTHv6PjKmREDF3PUvF1bA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL51vptiP2yZFmhy83i91OldPqatSzeWoenqU/blKoZU
 Sr04IFLRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACbys5mR4cJblYL4OXd5dLaH
 P9tnwXsqTe3CxAa/aqk0o/U8ab2HTBj+51z6ttbkxZ61fmqn57pzMrmuNHjOHWyYd2TFa+M3Yq+
 vcQIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 21:17:10 +0800, Pengpeng Hou wrote:
> regulator: qcom-refgen: select the MMIO regmap backend

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: qcom-refgen: select the MMIO regmap backend
      https://git.kernel.org/broonie/regulator/c/4d32d493d6fb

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

