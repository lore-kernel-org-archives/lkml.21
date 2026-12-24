Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155436;
	b=kgKE1+1iF5Bbc57XG+SaKyb/eLAXinsc/TrE3C6NQ7jOEC+4dBo+Q1poK5znXkc5c+bN
	 qq+RZGEFV/2UhDep16jlhGfAqS+W5azBJUIVHeX6+VmQTrhx1TvzlhNb+iIvLDqwfW1RO
	 y/Iua1dxWWkT5msePFRnASZm8aNsvGWPlkflkm3TzwHpnL4JVjY40xSCqg/x7EFpOpml6
	 CT3u/tX9JcWyNxgnSXfe8YqEcEaMIay/CrrjMROnjBP03KVTwhHUWsKgW/AjC+bWJ/pK8
	 eZdaEZnSHi1yeLdkk2sjfiM0l1s2D+nIUVSlA2volcI2oBBzDNyoLUhk3XxAJnkVPXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155436;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=oSh5x/GEKrZ9n1S+rfIA75f7aAUQhWRjIuc8G9b65To=;
	b=oUW/CR+zrJs4orQFf6jMEdp//pDSgGZCXaKMxBRL5FlyZif3AqgH9UJmnaM2EhB3G0nr
	 32blzgx3DkDmFUW2K7iGZulvzaW6vycrRtB3nSqMVdrkNclz0pvk5/2qV0qkEypN7utzf
	 FV9fi93LPaS94eFp25sMk501BmqxUoIPeFK4+dTY1aYjbgUykhBTj7CQQOt/LlW4JgLtH
	 /cv6K1235OlpnBmWA/5kJE5+/zO+Mg4IT8KDOjAX3G5SAFymfpm7GsgrdNQmA7svdK90S
	 a7BvlCn1iJj8bMnTT5qCPgyvnsmZ89NYLCbFUIPuIIYFo6X5Ij5RM2KRK6wSEgGh2uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ku3Fc+WP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3461B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ku3Fc+WP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0FF01F000DA;
	Thu, 24 Dec 2026 23:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155435;
	bh=oSh5x/GEKrZ9n1S+rfIA75f7aAUQhWRjIuc8G9b65To=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ku3Fc+WPVe4r1aTpfumIt/6dAs+DrZ2AF47wafZA/d96K/gozmUQ77yWrnbHkPbiD
	 jkBnneRApjM3SEXkJ0JRAwuVDxWgZzrgdyHbyLCCSqN37erchGx3gCOOXepMquKhsV
	 /VNYdNKffdR6yKkcNfjafloZFLXuqR0vtKZzPzxrv5x8Ri0G67KyrIvw5OVfod3vys
	 7CAXMX9l5uj+VlxZP89ltVEjJyojPDaF4p4kElV+sQy4EVFcqK7VL1+N/JjeE08KH9
	 y0VYEcOBRJfEZ+cAXh07HkelYfJLsMWnvyP4g970ISyMeemo9kn9JFhI2Kpt/XtX93
	 QJvbm2SITUpyQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id CA2763E69286;
	Thu, 24 Dec 2026 23:37:13 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Bongjin Jeong <raum.jeong@ucgroup.io>
Cc: Liam Girdwood <lgirdwood@gmail.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261223141650.801-1-raum.jeong@ucgroup.io>
References: <20261223141650.801-1-raum.jeong@ucgroup.io>
Subject: Re: [PATCH] regulator: max20086: Fix double put of the enable GPIO
Message-Id: <179811591699.962067.1942442761035149508.b4-ty@b4>
Date: Thu, 24 Dec 2026 12:38:36 +0000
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

On Wed, 23 Dec 2026 23:16:50 +0900, Bongjin Jeong wrote:
> regulator: max20086: Fix double put of the enable GPIO

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: max20086: Fix double put of the enable GPIO
      https://git.kernel.org/broonie/regulator/c/a88cef7e29dc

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

