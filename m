Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642009;
	b=GZcmrd+Zvq06fJC64GbuA/dIxfHtj02WA0tZ1xry/qCgoSEqB/kgovhYCog7rlGwqSEl
	 Tj/U4UOahKh32xkEe1Qy5ZSKPlsllaCaxCylcy9rI5qAGwRl06qYeBdnkEUVeVH37wJoQ
	 XivpQL6DcuigeLwf5bFMqWmNGoC/rqu5gxSjSjYjjbVeLVK0rb1CwPpyorAOwhnMlvgcY
	 j59zSP9OoShzHIhhgUCVVTd0Rfd/uSvP6OOq11YCbS/olVLVRggooZHx8gyC9F6ncSxj7
	 kE7ThFlFgtT71ZX9CnD1GYVbiTKm+xE1R8GlvcDvmQwR+Od+xU+RlUWoRPorjXl3Jog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642009;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3FwYDFuwtuMIR8tq1mKQyZ7ixSn/oFMCPreKZbaT5fE=;
	b=1KA5v5b3jGeeDyMOp+Ep2RhQQX7B4yWhL0gLdMSQOlHKXn+X3korfE4FFbR/UmJku13h
	 6h5z4RWkerF5Dgk+epzS1eerHk3doqGsHxN3Pi+Yh+dUdIB4RhyJpUjeDJNsRXjb8/B+P
	 meYgeI79FWSDV4GHAr0qJ3oAeWYeSgjA6k+ymTgW2VPS7ThsFVbJI2vxRiLyHVdLEYrFQ
	 V6Wi/54zjsNbWASDTi2Pif7ITvH27ux6V9mqZVndRywqqAfPgDJbjcXg8GMt0b1CJfYe2
	 rJQ4x24Ug9h9Mene6cj8MCbaU1sQ2MoISKTW/ZA+/LnRTnDUQF1Az7F8fxal+RHjSsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OP4JvZys;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9020606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OP4JvZys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62C51F00936;
	Mon,  7 Dec 2026 11:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642008;
	bh=3FwYDFuwtuMIR8tq1mKQyZ7ixSn/oFMCPreKZbaT5fE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OP4JvZysakyyRaK+XW3xTXQyrpBUyBP4V+r1+5a0GOiYvVrNm/5WZMtvQQ3aBDpWQ
	 uOBTwKLBrsMMQB/KbfEVNcWjd6enb4/pRtiXTAAMbgE0XfLXur828hRA5iH1gj1Tcb
	 ZJA935kFt4vwb4bPryMWCL/ZYf4OxwKVeV4QXoD8DoVJjc7x2gD1XWE/lRP1CyhLwa
	 LysfwyPgd9zt4XxNFTfO2UceCJN3bjcJ8PI+73XpMci+HDPcfRaiV+Sg7lIgwYXVMK
	 hXQF8ErjVv8V94FQA3yxuJOQMXd9MIjg9QetsMa7PnwD34Vx1T3LDeCBc75pqMMkp8
	 4RDfqgQ8WcnbQ==
From: Mark Brown <broonie@kernel.org>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Lee Jones <lee@kernel.org>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261203100555.384232-1-fourier.thomas@gmail.com>
References: <20261203100555.384232-1-fourier.thomas@gmail.com>
Subject: Re: [PATCH] regulator: dbx500: Prevent double free in
 ux500_regulator_debug_init()
Message-Id: <179640010921.164407.14980344982882575342.b4-ty@b4>
Date: Fri, 04 Dec 2026 16:01:49 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1168; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ZjNu1+57IYEoKH5Na7RqBqk0IZys4oJFvqLB0vDHnIU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFplxrfqbM+GHexwzp195dav7v1n7xclnZ6bE6rW7Dj
 6rwLhuJjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExEp5Lhv3OidIRl5NbCctnG
 RkVR7pypmfNd3907W8rLca/zjp8zHyPDJrMd95l5vKZ8+6x2QcR0QkIsm/vd2orpbLPYmo/b6b5
 mBQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 03 Dec 2026 11:05:52 +0100, Thomas Fourier wrote:
> regulator: dbx500: Prevent double free in ux500_regulator_debug_init()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: dbx500: Prevent double free in ux500_regulator_debug_init()
      https://git.kernel.org/broonie/regulator/c/89fbbb6f1089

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

