Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648124;
	b=SxTx4jo585Vk6/MtO3dw/cA3sxuKbbzMTD/u3B9/KbU0XyCRIT8+kKCEiaoPa2YwEiJu
	 OPLUgcTot3hr6VKFIjCtvzyoM9lrxyQDaEDcMSh8eANcXrYhCLVx47Oi1coVY//Ifv3CO
	 ah+Zj5o2ruQaTXNuegXxMUMyVX2lamoYlkyhgWmG/9sefjljRLIJLWc8hX6IspER6mNAi
	 QlzCKL+szKYNZROarh8pROHOqDo7DVK0gMpZ4mKZMmIQJrp/yFVCqw5bEEWSazFNfpKuo
	 5+pyOH2XVmwY/Ty9r7MfppdzlFyeG6aSAfpZ7XUzZRW5Be/hpXozJmuAcTa/aPX2J3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648124;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=m18x4H1d5I6VrNOJ2mbfmmLKooV14UVjGYlWxjrwhO8=;
	b=UmqW7WjOvdUvYFgSPL5jQqLEWYiIiolbEbb9KCKL/oio78sIzXQpBSG1QhpXBcln+7xb
	 cjwnjzno0E+z2b5lU/6tznOA26EDgSF5SWznGjagb+oBzl0qIfjhMIaESHWRhGbxXh2i9
	 7SO48F2AM9N850xnyUueJBJrtjEUwunEN134oxDJ1/SF7iYTwIJuWEr8ROCRw4UQiZ76K
	 AoNAisCVtgxquW6YqKbMfUqNhOTed4t0xpKF4y2zCTVqh9JWS4U6DizonZ4EZAgJ9CIxi
	 yBsm4pYawdkGxNfnlPwNcedXFQlcBd57OKz+KCWwgs2Tdk6lAw6I80ChughRmgMz5Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAwXChwz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE093606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAwXChwz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8891F00A11;
	Mon,  7 Dec 2026 12:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648123;
	bh=m18x4H1d5I6VrNOJ2mbfmmLKooV14UVjGYlWxjrwhO8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bAwXChwzN9j5lFE7E+M0xH238nQh+ZcMifYoHK8zbcidV/U6Q/+7LWIhvRjIRlcZ/
	 JWFAszxsb/0MOrkFaHcqHJFhi5IIE+kqP5y633NT/tciL8GFCBKU+KK2aZnKpu7xTt
	 Tk/mq5Hgr7VHTEFWmcIFbWNiQWgOnzetCX61DaEwHVDc6G5RfvFTeFHQkL6/ZE6Bri
	 B7+gSQQ617skLcsDagytSchBW5YjI9hnt0DES4Jse3xhG0bOGnNcKejaccNk9xu6jf
	 dK8Gsx6BDeJFAG9h7mvWQRQrPVhA19SwME/hEpc42t0KdVP0f9ALEvMUqvs9Gg/p8H
	 DpO2660Ya0dtA==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
In-Reply-To: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
Subject: Re: [PATCH 0/5] regulator: arizona: clean up Device Tree and
 platform data handling
Message-Id: <179640848136.164407.17122080435743007826.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:21:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2541; i=broonie@kernel.org;
 h=from:subject:message-id; bh=eS/co2kcNhsrWPuGxsVqsw7zx20DebBzhhB0h8nu2sk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1uz8m3isJOvjiQ7/yMwM24btidM+8hpcaAj4Fanxx
 ylOP+NPRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACbybSrDP/U/e371zBHxO+tm
 ceBF5f6tUnxWNwI5TkeqTrVfKFqRPoeR4WJ0ruEiffv14u6S81/UKb+eKXJVhqdVavM7Nsn6d1l
 buAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 21:58:34 -0800, Dmitry Torokhov wrote:
> regulator: arizona: clean up Device Tree and platform data handling
> 
> This series fixes a Device Tree node reference leak, cleans up Device
> Tree parsing and external DCVDD detection, and removes internal platform
> data usage from the Arizona LDO1 and MICVDD regulator drivers.
> 
> An earlier change left the child ldo1 Device Tree node reference leaked
> when acquiring the enable GPIO failed in arizona-ldo1. Fix that error
> path, then allow Device Tree parsing to run regardless of parent
> platform data while short-circuiting early when no Device Tree node is
> present. Next, assign default init_data directly in regulator_config
> instead of staging it through platform data and drop the unreachable
> empty consumer supply check in arizona-ldo1. Finally, consolidate
> external DCVDD detection and flatten Device Tree property parsing in
> both drivers, and tidy up minor coding style issues in arizona-ldo1.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/5] regulator: arizona-ldo1: fix OF node leak on enable GPIO error
      https://git.kernel.org/broonie/regulator/c/4281158c1841
[2/5] regulator: arizona: always parse device tree properties
      https://git.kernel.org/broonie/regulator/c/b3a3205d520a
[3/5] regulator: arizona: stop using platform data for init_data
      https://git.kernel.org/broonie/regulator/c/5f2a0269d514
[4/5] regulator: arizona: simplify Device Tree property parsing
      https://git.kernel.org/broonie/regulator/c/374f4565c2a2
[5/5] regulator: arizona-ldo1: clean up coding style
      https://git.kernel.org/broonie/regulator/c/56142fd10a21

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

