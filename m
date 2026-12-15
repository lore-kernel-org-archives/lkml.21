Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417302;
	b=VeqUiLyg3+zebnyiTky7PZ50j4ZwZgpYP8wEpSTkArgfxW2qvXuvk4CPK/r3TZJ8hYng
	 Od8hX15/i8DrH7WudXAhAtA9YerFZIPr9TQezVySgkMRvdASQMJBV4/VAoowT7EyBg2T4
	 SDHFyQQCAZ3xcqwJr0+O+FxSk78weqNHK3beP7KL+YnEG5773ZwitTUXx2iJNDt7GvHrr
	 DLsDuqnIqaBhZAOzJxR26GrUtEznbpD4euZGHnRPA7jiiDTedex6kL0vRH9PcOlUwQ7ru
	 oD82k7Y5v4W8xVzNNz8+IEQycW/dAPJx3JNYrjtkZuotGtsBqKghPnm0eG03OljP1ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417302;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EhRmlf9frxFJVTSw3QBr7IquwapnTzRnrd0VaRPam6w=;
	b=TE5XydhumUpSZdM1gMadL36cEfQzUhFVj+KIkrgqLlIuxYox9sGDjiF6XEyE2Nc7NVW2
	 FojbJfZJVf4u/Oq75Y75yBDIZWJtV0YisEbmXadOCFwKV0LvFpm7WTKiXXOh+xGRZh8J2
	 I7uqHrf8u5TY5xx17u/95c1j1rFZOuPfcVYUpUzQROVrGuvG+YEJyh89pQZX8Gv+s3bJ2
	 Lmms3KkZA8hmiB/PsztsRlunTtj8zTxVZNPGMIZ5UEAx4Tj5UIuv2Yxv4RZ3DKHn45I0L
	 dD/666y8ImRvxNNI7cVbhBJUGfhKhY7x+K19TSFHymn9s33hsJ0Wu59lkvbLnk+XOEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKUiHzBP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9044A606A31F;
	Wed, 16 Dec 2026 10:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKUiHzBP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458E91F01565;
	Wed, 16 Dec 2026 10:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417302;
	bh=EhRmlf9frxFJVTSw3QBr7IquwapnTzRnrd0VaRPam6w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OKUiHzBPGYxaTh01J0nKnuiAK+0S74QnaOts+ZoB+CxXIhSTCNBtUTsfK30Amdjj0
	 5h15hynnaH7A4C1wU8b/UZ4VP4Gwjp64F7wutkTCVBYXYkEgUpyqXwJjmaCaYZtGPS
	 rw6sbJ8aN7Qc5DHaR8ld6Vw/3nNsLIQX6OMLiXY1JEJaMRJb8A3GfDDAUfafBT3vcM
	 giRXJTAq9ymISrmQ2QNCgnLVf7nf8uBrgJv/PS6croKeeqE3aY/79LmZSPzKDtHdJQ
	 gjxBN8vN4J8ea8BLX0KNilzQasesHOViSO4SpP8hUGrshMxUgwg3JWrak5WNbOnpU9
	 50Wk3kW1+SDNQ==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: SignKirigami <prcups@krgm.moe>, Krzysztof Kozlowski <krzk@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
References: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] RPMH regulator support for PM6450
Message-Id: <179733688456.5619.7773040202731433733.b4-ty@b4>
Date: Tue, 15 Dec 2026 12:14:44 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1278; i=broonie@kernel.org;
 h=from:subject:message-id; bh=XRTxU3UQ060Tp57rq8KdB56b0sYc/YCm6FDtZaLuoVg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMoOynbLY37UqpgkG5yV5RnhOF+RaoxvS/DC68j3zL
 t+dUjYdpSwMYlwMsmKKLHFZ3C/rS16v4Tu4sA1mDisTyBAGLk4BmIi1NyPDM92J/94+vvuKSXXL
 W9UdEuZiyTdVtzC8WTL12J8/G45472L4py+5Oae6KujG19t57751rFNKdmFzOczNmXK/sfmrpec
 SZgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 11 Dec 2026 11:25:39 +0100, Konrad Dybcio wrote:
> RPMH regulator support for PM6450
> 
> Compile-tested only, validated against the datasheets.

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/2] regulator: dt-bindings: qcom,rpmh: Add PM6450
      https://git.kernel.org/broonie/regulator/c/0a240e622c5c
[2/2] regulator: qcom-rpmh: Add PM6450 support
      https://git.kernel.org/broonie/regulator/c/5016e11342b3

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

