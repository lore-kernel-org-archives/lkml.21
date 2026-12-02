Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227987;
	b=q7WMZyRTDIQpzfz6QVholZnxuppdggAFyk1vxIRVZ7KUH+IGQnNiyVnWOQlY3zsYI4tF
	 1w950OpxSeAEhv0osWUlBCEne2Wg8r1ykd5eEERnLg9M7UoGxolIjN01swBVxPVX+Xiop
	 Et8x2DdVplKoHTW+H16mQNok3I4rYoCPOMkrQd/ijYhJBXMF+Id8NXuCe1EVD4x+3QhAv
	 eZqPrgB+JhLczUrwyffdbQpvl5Bgt6jgayKJcU2F1abs3aY7R+zeioRukbYYY02d0K2V3
	 VRtHwGVK/JgNK3lFCFGje/5NBRvLIxzTXK5tZ26KEVxtYPQJ0bo8x8u9xh7fQU0b0DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227987;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=veQMTe+4uVMh2XYa9mUo9+ToGvLPo78J+6FJFkA9Ah0=;
	b=4Y2U+Bw5MVpNIBnuxu7CbIpK3dZ/BnoWU+pHhpaKPGERi370yHFJmEroROnmtVpc/aMO
	 pn4iUJfklQd0pY2UsfsKNvpbBQ2itrkys1d5g/YvlLuy8n2Ycd8n5WKMW59KxCTwZgwjM
	 +zhric5fG+VkoKL1R8WrR0QgyXbQUZC+QmYrGawQxswL5nfQ4pMnXnWInu5USNHhxKgN4
	 biM7by/vAza1PN6rNASTghqrG+9LHcC8AJp8REefCFkuT6NSffSnzFbu1zFFfn08Kc8LW
	 O6id75qXJPsiYH1nLq4Lcbr5sH/fLjiWnYfwOINiYvSEiYpPxE3bvFWc4KcXf99W0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvP0EYvl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B07606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvP0EYvl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4B031F000C1;
	Wed,  2 Dec 2026 16:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227986;
	bh=veQMTe+4uVMh2XYa9mUo9+ToGvLPo78J+6FJFkA9Ah0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FvP0EYvlZ+5Y77NqIv3rbFJGB1M380M/lOF5NB75un+Z9cIaI2O0IPEvnevG1I2MJ
	 GTQkQq8jGh6E+xNVwlvrIjKkwMEkHvuDSaFFSAZV0TUmNHui8pur2JH1LnDzZdbwNP
	 DV2VP7mNk8XyW5qdTdOZQXgJlCKv+qPw9x46WvfEX/pijR6L+iGDHBZRaEXfFLgzrd
	 lwEG8+ztIx1cFR4o3/cGeWn0tbm6oX9aKamx7o09jyAOwJkYEKbZWnBe+tKOKwtNld
	 7VAi6lRCiyqpGYX2DO6ZZCcq0buqtG4or52QFembb3yifUiQPI/ubNwS7JkjClOBzP
	 cxc0HEqveVzJw==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261130-regulator-devm-gpiod-fix-v1-1-24f25d1486f3@gmail.com>
References: <20261130-regulator-devm-gpiod-fix-v1-1-24f25d1486f3@gmail.com>
Subject: Re: [PATCH] regulator: devres: release enable GPIO on
 devres_alloc() failure
Message-Id: <179621950904.5852.15134363281183834246.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:51:49 +0000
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
 h=from:subject:message-id; bh=gJkhT9GZFuGbvkyjstGETFkskP0pGYvOOFkiOZpHC3A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFnPtPinK0bVz90Chs0tk5Sxze6s/OXGmhdHHnrEdsb
 xx43zHM6ihlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEDGczMhw49+1RkqC8zITv
 wY6MFe/LwjLZ33YmXfta3F8ZdddiUhEjQ4P45+bz3l81v32sEr/12KB7cbvQrrmGUzek9RQIXf8
 qzwUA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 21:52:11 -0800, Dmitry Torokhov wrote:
> regulator: devres: release enable GPIO on devres_alloc() failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: devres: release enable GPIO on devres_alloc() failure
      https://git.kernel.org/broonie/regulator/c/edf6960179ba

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

