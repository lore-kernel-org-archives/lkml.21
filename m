Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045994;
	b=bHru/tGXzUvg1z1+4vjtKAI0GumqSOyUKmD8Der1jhDlfsI/AqQEsKLcOrd0BIVwUr+r
	 4Jm9vTKmFuiSgUbue8mX2OPBNbGBV9rhZ6Rzn6a3MYNMPH6kkACUevo65cIpu8rcZp4n1
	 WB+V+9TLbgt0rcdsvawuIw8RKOianydeEou4x2mUfvnjevGXKIMyYxR6kAY9WJIRQjwn0
	 d8fiz2dIborrtjP/Ad+vi2YP3tzHbdySPynvNwy9F6EHGtW2EWyCf6VbGPD48wIgKQkCI
	 qnEr/9FCe+yKvNp8XL+uA3rjGX+sdHuMgG9ySsMpoybt5oyYxPrmIqAV4kVizko5QbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045994;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DesZPgi91RqVXZMZvCpKPDYq5SzgeFRKmZ8c3eNhyx8=;
	b=LF/wt2zhufox9f97mL0vZNr+zHNnWJCdjH1/DZYezzZ3uQeyMFrJowqnJwQkb0TNOy3q
	 99fWsGEL+GEFkSYWqAi3nEAMzk+04dgGvNhL1FrxjmqBiwfOz8wImPChFH61Hi0ndvl/U
	 xjCHPSSAZYpwcv+4QnHvfc1aOUJPjQIZgyPNrWD0dECw8bHrySRWOwfEkmGu1ojnzQUZG
	 zaolWaHRhLPX0Zk6n6IwKM7Y7PkDr+qpCUbyGChn5ciZRBH9XTQQH166JWfGpGp3qx7Mx
	 Zw/4N+KoKqKJzObsa5lRuQooxSgHPIQGjt1t94fT5zOCsgjvFrIQ8VCLAtQYaJHf7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiKgNFlp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8F4606A320;
	Mon, 30 Nov 2026 13:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiKgNFlp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8970F1F0089C;
	Mon, 30 Nov 2026 13:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796045994;
	bh=DesZPgi91RqVXZMZvCpKPDYq5SzgeFRKmZ8c3eNhyx8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DiKgNFlpJMG1avmn4erAYMKooYRdrYCyGFwE8zKV8ITPVJEHgvcmNdhbqGxzfWCXz
	 BJ9F7SRuy29Q5lSn6zbAgpLp0+iYPy6G+UxM1OlGA7WiHa7W40ZTVTes/9ArMENTCM
	 HqdRuq+FbsRSaB5pOgPN/cJnt7WtOndqM6P30XdTH5fXNyzj0gcuxamibWjNt2Jh/Q
	 XL0F3CC3qslX7QiP+BItffy+ZxnVfyrveTvzV+40LkP4/Lk3ZxjRWV+DbsEeKRu0G6
	 RcgHS2kTfW2D4OObqjLlkoMrbOc6YZTEonbbfJAYzSmpqCJb7Et3cy4g4pBt5knxmJ
	 8V7jrLd1MZpuQ==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Cong Nguyen <congnt264@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261128164047.1831945-1-congnt264@gmail.com>
References: <20261128164047.1831945-1-congnt264@gmail.com>
Subject: Re: [PATCH] regulator: qcom-labibb: print the real error when
 registration fails
Message-Id: <179604279928.253439.7915248472116679576.b4-ty@b4>
Date: Mon, 30 Nov 2026 12:46:39 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1161; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2LzzfNZUFuP4j5/x14gpxvWJBXe+R2JMNK9oSrRMaMY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5a5aXVUyQWLvu9yzHP2JXDfZp2ScvWn0l+Osvffm5z
 HcXPCk91VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJtLxjZDgRzPRRUWhdd8af
 k4JzhDueLNeYL2kSPOdcx6EFRztmXN7F8D/b7ufjZT+Ebr+9Mql51wy2yWxTesNX81559ZlXtvG
 k7SI+AA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 28 Nov 2026 23:40:47 +0700, Cong Nguyen wrote:
> regulator: qcom-labibb: print the real error when registration fails

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: qcom-labibb: print the real error when registration fails
      https://git.kernel.org/broonie/regulator/c/0303508f9c1f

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

