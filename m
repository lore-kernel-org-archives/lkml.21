Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969376;
	b=PKWl6vGZR2XgjF0CjtJBjyL78jGVIX/q6/EZjtP7jCPo3O0eDkzeVBhk0Fsu5RgZrBQu
	 a2szpoePdLGbr9l7vq1hAOA6T9P1ht7N7Lr6ScYCa2/NOSB1xsaBIqTrU5MlWvH/zxYDM
	 MpbQ7M+W3laYK7k1tCC7owklTx2xGez6Qn9IP99lvz8yzeYxxQovljiV/+T5vJ6ZERdmo
	 U+k0p7DdPZLwC5f2aZT0WQvERpWWSdhHQUTEofVA3BwkS6EaL/IH5VTCqyStE8YVjwy8P
	 TOFAOuoJcKYK6zwdYZi1SoUlAMGBvZwYowF49t+s6dp/iXM368wx8VCrwVsSOsfMz7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969376;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ylZ1wcaz548opHJZIgSaFEO0vyvq+4WyriiYwp/UWtM=;
	b=jqUySiA4t9r97J9mEaY5GsqUTyRw9Kdivun9/4MeXQJFwtutCtqd5oXniAXiPgMlIHyJ
	 ebhoURZVHdIYbIPnKs2jX276feXZI00tvEgnrVKlmyoRWtXIc3sgC6YodysM6Ns6vLGEE
	 Itnb9X+guVNah3EvdhA6bqs0mMQh4i0HKUTfi8AAXNnQl5Kwmu6JTsKc8N7NSKU7rPPjr
	 kztaTgvTy0+6HaQ4llYeJ0VL6RlfGB62TaNKZFXTeMeok8EHpKukg64HDPwf2o+EpfVFQ
	 ghaKeICHccFnR4qO3M+BCOAT8Ir4FFCMz0+xHo7vO3vFGB1lXbwn3VB6NDCfwpSf7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEB5PUap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABD5606A31A;
	Tue, 22 Dec 2026 19:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEB5PUap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52F61F000D9;
	Tue, 22 Dec 2026 19:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969376;
	bh=ylZ1wcaz548opHJZIgSaFEO0vyvq+4WyriiYwp/UWtM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=KEB5PUapaPbhwVvOWL2KzjrRYpL1AH7N3e92ux+HAOb8d2+eHbec3zFSnSguV2Onq
	 7BbGVyNi3L/aPY1nSNX2FiSpJDsjGJ9og8EjdAcKCabXt/HCgi9xBpJeCX3XcAJhD+
	 bytGBlJ6bI8SWrYNhSi+HqJlingPr3WqXVlf65Sm26YWCJK6L/YGQZ8aVM0U+MnX2k
	 Fb6EQw5M+8GsbkGX3brEmNSvhH6QcmdRqpRKnaMCE6TyrPbwgFNIcpUWuokB3GaVo0
	 s3NpAp7EUV4iMdiMpZow4ormI8y08n9XIGtWY9xf0+3EY2FFYALq3jOc2hrh7fRy5Q
	 6lTxJug0pwmGw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC8B3808236;
	Tue, 22 Dec 2026 19:56:16 +0000 (UTC)
Subject: Re: [GIT PULL] Devicetree updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261214205130.GA2570604-robh@kernel.org>
References: <20261214205130.GA2570604-robh@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261214205130.GA2570604-robh@kernel.org>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/robh/linux.git tags/devicetree-for-7.5
X-PR-Tracked-Commit-Id: 5eff4d14b8b39ad211dfcec3bc9f97dcd1ad8747
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3850b2126add4333cb73b1db02984c549b1b850c
Message-Id: <179796937519.1166485.12461355605679829307.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:56:15 +0000
To: Rob Herring <robh@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Saravana Kannan <saravanak@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 14 Dec 2026 14:51:30 -0600:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/robh/linux.git tags/devicetree-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3850b2126add4333cb73b1db02984c549b1b850c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
