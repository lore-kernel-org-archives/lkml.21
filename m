Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371809;
	b=lNTpfXm7Xhv36bfm8qVabGR96tyM+xm8PKJvW3iDtBJw7hT/NA6wsXDg61dJCZPvFIES
	 n+nV5fnb34HW9U38s5mpB+1r4DVpyWJcvE06TAu5+5aVd7wHqDBY+Ual61gjg8+khAiG4
	 H1BMrVW82hyuKu3MZw6Up3psxnqffKkulYI9h4mlxohO/UjTj7z+IIDtoXGh6bQRMlSt1
	 5xfTVC7iuZx9gonuVerSzLdeLWkZ+w9Ig8SZr/ZZMgOUJ8zS9b/eJbSaQJhuk05mMerth
	 u6Hs/R2J3B/55aO5639DfQLbAxb3S42tE8QMxAY4u2ZpQLuNUwuyFiJaruJtgpFZp7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371809;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UNUDeksXGCOoHF9j9ou071R7OCHJdlPqmTgYSlA2PkU=;
	b=tOz0UTib2twmt/ELkqG1sbfgs4EwYn3pR6PqNu91nvFhlc9UrugtfPV0fwE9aC19VM+7
	 //TtsK14Aj+2foFdxZ8F6hoevvVDIlNcECzLgnpjrc7QXmZj4qzTvjXrP4Xf9cMf2mTvk
	 DWsedvIDBH1XpSFiNO+Sweemc4gs/wxG1fy80er0tDiEsSWh7fv2mawK78r3y/fgsx5SJ
	 WLhs12wiAib6G+J4U65J38m6266M6mowzePcINTE5GmJs+T04z2Or2a/BerQ/sEKbwhrZ
	 apPEo1roFebbYVzytiuZDmZCCd+liXCLa4hBjkzHZhTWORly1f9HodgLBLi6FzUyzcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SODNzi9G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23B6606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SODNzi9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56AE21F00936;
	Tue, 15 Dec 2026 21:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797371808;
	bh=UNUDeksXGCOoHF9j9ou071R7OCHJdlPqmTgYSlA2PkU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SODNzi9Gqy3k0qIE2hTxaSB03dKed936IFk8F+fypMZEa1Mdn/HTzp6Ej6HNYrTkL
	 JJXja8wHD1j/irPHD1cvcjtAG4VwhzdKCJbwisirI6GON5rTlTk589ZEfu2Mn869v7
	 8B7SSCLQa5eTko621KfVO5R4B6fpbOgbu4lTFay2NBQZ/EJdOTmTC8g5HkQEUl3las
	 ViYBncU6qTaz6rkvbq5uRkE+XAUiSBa+h5GYeXYx7SvXv1E3uUFa0JyHnWROxtltqj
	 eqyqZTndKb5jB4kUZ+waIW+Y/e8Vh6EnWfbuW7Xv+2LVTQvA8p+dla2KNrMeVul5ql
	 Dg2cItuGNArow==
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, Esteban Blanc <eblanc@baylibre.com>, 
 Jerome Neanne <jneanne@baylibre.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mal Nadar <m.nirmaladevi@ltts.com>
In-Reply-To: <20261213173630.3569645-1-lee@kernel.org>
References: <20261213173630.3569645-1-lee@kernel.org>
Subject: Re: [PATCH v3 0/2] regulator: tps6594-regulator: Fix external IRQ
 handler and devres binding
Message-Id: <179733589657.5619.17326323757772805152.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:58:16 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1615; i=broonie@kernel.org;
 h=from:subject:message-id; bh=NA9mXsqBiefwN+yyooj3/P0ZANBZGLAn6I50hqRep4w=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVt89lq1q02ZGh9W3HpTkWzPv1WCq5bxla6F4/frT33
 9u0eLldHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZgIxxKGv2LpP1rUFy3cdauy
 Yl17y32ZhOrjR5lsw3rXJk0s0WJrnsTwz25tjof6n0KRm5fDmd4xzjT/uO6Tx3dXlvTbTSYsDhk
 rWQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 13 Dec 2026 17:36:17 +0000, Lee Jones wrote:
> regulator: tps6594-regulator: Fix external IRQ handler and devres binding
> 
> These issues were reported by Sashiko.
> 
> This 2-patch series fixes external regulator IRQ handler type confusion
> and child platform device devres lifetime in tps6594-regulator, split
> out from the earlier batch 2 series into a per-driver submission as
> requested.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/2] regulator: tps6594-regulator: Use dedicated handler for external regulator IRQs
      https://git.kernel.org/broonie/regulator/c/b2314f28c84e
[2/2] regulator: tps6594-regulator: Bind IRQ resources to child platform device
      https://git.kernel.org/broonie/regulator/c/20875918b9e1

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

