Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332489;
	b=0NsnWJe07Iobc5/75M31Fio3jE0bNFdVJWuHVN7Jac2CZDx7HiFnMJplB8qlcxX7SvA5
	 DhwxkWOOjqYgepzBgzZqF/t6kt/ybcrwzQdtKQVggJ7ieIgJx/TNQZwKNc9Bbb91V7lNm
	 iF1GM3OqxpkXC9ddEaeL/+LaM25qnNIKKQqxK5vMzfwPcD4zoPZEHkRlNnsv4Xbg8yVHu
	 Ou3f45BvWs4qMkkfmL8r1wW+JxlL9uNu/buZHShZV5V2TNpL3QEhl89Rw/THSs8H4nHCa
	 gkNqoOb6dl6kqLsJeDfnhQjnJrKN2Qnl+KBiE1ik+Qapu3SbRD7T9AfL2h8z7wmXZjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332489;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JkD+M52cAWJmFFiqYMAgmEyzY+zvXXA6GZaHdA5qB0o=;
	b=GQ5sI4Ld22dw+tPuv/YH2ewacKkGtw+JujfPwxWmfsvrw7r/bJyxxjEmqEzyx5swVZx6
	 nAUmBSpuBjqt+0A5ZY4+T+Q436i0eyjm0MrAw51ONnr9JlKIzO9reJXWnlDdggPD+Y3F4
	 X+A9/Tykx2QpcWwnJLH6Pla/6caJg/OQD8rWNRpgxooqNjxfsmSEWx+lUUDgGUUraV3YH
	 YOq50wTLSCf/VZAEMwrX1WRJgGR6wTVhHs6qTjXsvK8kI0IPMEWVfPwZ9rW7a29uxXJkJ
	 Ct3sZ1QwYG0lLC74H5UEdn//CJ1T6zHYmZBgcVZ69dxPsIShMkuHFgYqx+3ysf52NFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1GNMsjT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4178F606A32F;
	Tue, 15 Dec 2026 11:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1GNMsjT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CD4A1F01569;
	Tue, 15 Dec 2026 11:01:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332488;
	bh=JkD+M52cAWJmFFiqYMAgmEyzY+zvXXA6GZaHdA5qB0o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=U1GNMsjT8K/6ITW3NkTgePo3hpPdpn/tT7sBe+1yGxetehyCCFPB8dBKTzsyolJMi
	 Ic5iI1Fam0D6U0XF9JDSNVkIZTda8Vz7Ipc2BM/UoKKclk+N/UQrHWeMdgsqfc2dK+
	 CJyDIsg4NWJlhZNvrJ5jxdq93ZF6w1sA7vJfglHw8pIa+oVjNlyqIb48dr2X8gL9dg
	 eCXJKXAF+BB4Gb1NcbXH3YpXOaYBPH6mzMGEt5ZXEspAe8Fa085AYP1SEdhAJHiZxa
	 jUez4ZEljthN4GuhbeIY2RsXSi4Imd94JNh1gs6O4nM3hYl5VW45z8ivniYDotFmPe
	 5mdO6Typl+bUw==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Robert Ijtsma <robertijtsma@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207-qcom-rpmh-regulator-xob-v1-1-be75eba9b1ba@gmail.com>
References: <20261207-qcom-rpmh-regulator-xob-v1-1-be75eba9b1ba@gmail.com>
Subject: Re: [PATCH] regulator: qcom-rpmh: support XOB-configured LDO and
 SMPS rails via cmd-db
Message-Id: <179727521161.34690.4218231223291691019.b4-ty@b4>
Date: Mon, 14 Dec 2026 19:06:51 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1175; i=broonie@kernel.org;
 h=from:subject:message-id; bh=+1MGJrFKlLGgdHGKz0shnd9GyO0xvf10n3uaFgZCJJc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV5Vgn184RvO2+Xe6KjfxUqY4TR9sY0w18k/OP8QYvD
 v7d08TSUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIlMlGb4w9Uyh2FXBmtq8ZTp
 m+6Wzz+2/oMiF//8GzfjFyWxvH/v5M/IcMF7jaHW3PxFLK2Hfsov+bokSmLv2Zc/S1a9vWha9y5
 tKhsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 14:50:43 +0100, Robert Ijtsma wrote:
> regulator: qcom-rpmh: support XOB-configured LDO and SMPS rails via cmd-db

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: qcom-rpmh: support XOB-configured LDO and SMPS rails via cmd-db
      https://git.kernel.org/broonie/regulator/c/abbc1c46276c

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

