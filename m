Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123943;
	b=MrL8MHpWJrvHHgkdBm+OstHjvwFFvNr/wENBUj3QVVzHrK0VMO4vwByQsZuL54JoBGg0
	 uBa6PfZGmxyA5pTsdRhhCwkZZdiAHklIN1d44tNoLuWqZ6x/Sy5kEKhShdh30YW1PQd1u
	 tSVs8eWH8eLV6EKhcQIRkF2kwnWeg3rye+d836ptVUZovjGUZoIZUMjcknMsed4x8GaAt
	 2fNxz86ADkcQMklfAwyUo7YNMIAQ1qDy3DufVgNE7tHUOZq6CjRnn3wkhvdvURwVXxB9Q
	 a7Um/ETJXAPRPiQsMy+vVnbj3e/rmfSyPlOPZ1QBAFCczo6Ke9OswJxjjDcy+9tH0dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123943;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZSnrNAcP7KHw0lRBdsHym5fjNje/lfYRC0zM9lrTrEQ=;
	b=UtwJGMeHgQS0ByhZVKH1R1qK/WfJ7CfVi0LBBdhJ3vKQV8MUzWHY1Fd38UzRMD1U1Tpb
	 kHExe3tN1suIe++RadvqCq2PD6WTif9WoQcJ4OR+qtjn5mLMQJdZ8PDX/yfvpLCJ1nhOO
	 gdROK6JeybNXLwSUVBdckrDkWs3PnfGvD4VFufqPqfy4IncqEIMQORd0cizqIJ2AADqRb
	 MXxj1GqwT4HLCVKvE3GUnHlziqRzhqjR1d7L8HXXmKgXuJl3+TMNjyJ7aB1Age6mTZXih
	 PNyxaSTHcMBBp01YbzIpyp9u9B2rFy+KkiW5d45xsyQCbLUksM/gMknFVuSEhgVWg2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgBO1n1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98655606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgBO1n1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 829B81F0089A;
	Tue,  1 Dec 2026 11:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123943;
	bh=ZSnrNAcP7KHw0lRBdsHym5fjNje/lfYRC0zM9lrTrEQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZgBO1n1Ku8BtSrjWf+/qq2FA3St+obzS8Xj3Z07yclb4NzovEmL35glGVZVLh1sOm
	 EzvJSfU6qEalnLgzHemhYbBiHOdKE6dFr+HVy+eA6wA/c2drXvgiNtYmr/eAawXYaN
	 O1iKNgVsejEh+ziKuAfUVivz/QvKk/WRYaQSXThW6bs74UKSyCVUzdj9XSQN1MFXk+
	 ThgxqI0rTBsk+IGQbLFyDqaW4iGFYqJCze/dz+eQQ/Vl5od9N4pYEdgoPCPWpEzuYu
	 tyQmrioqUQV3rQ2E1hBXxYjRpGguHgchbweSkAIZHRs7rFk/CKnXyXm1RKMwrywqvy
	 1Qpra2njZIMGA==
From: Mark Brown <broonie@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128-regmap-fix-wvisibility-v1-1-9b53e2e85e47@kernel.org>
References: <20261128-regmap-fix-wvisibility-v1-1-9b53e2e85e47@kernel.org>
Subject: Re: [PATCH] regmap: Make reg_field's definition always visible
Message-Id: <179606527514.253439.6275194668315933607.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:01:15 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Whoplsb5tkYPf0lnKGN8K911+ovXA/yBXm/AKq44U/w=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL51qocTd+wPazRM/+r0/7IySUJq/y2WW7dcMF8/evcv
 h/tD/YpdpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAieS0Mfzg7VTr01v720U3k
 WPJ+6uWjm1+rOczMFGH20KnQWF24zoyR4fLO8keLpX/oBkQvSFnErHBe2/PskolbGtdpuiZJnr0
 6lQcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 28 Nov 2026 15:21:48 -0700, Nathan Chancellor wrote:
> regmap: Make reg_field's definition always visible

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git for-7.5

Thanks!

[1/1] regmap: Make reg_field's definition always visible
      https://git.kernel.org/broonie/regmap/c/b56386b4c09a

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

