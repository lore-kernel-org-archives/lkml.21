Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109451;
	b=RCVvZh+EcKqy+qCmvMalRbGH2eZGEcSdRkrdv2BBGG6dEIf6r5eno92+q/u1edeX94Op
	 cQnz5A1T79TBJCWhpin93E0VmGGtgVc9mB46v5kWP8q00OFkyzmRxZZOqRWNp37DRS2Jg
	 E1rwujSQKPTjLWy9tZfWE0lWFCZ+3bAQd1BS3yj3dhCOtn/k2YU+OgT8zJ3wyRf8YJYip
	 Qt5huUFTUm6+xjqXcczkroSrSVmuJed6S+FkqSrIepB4Y26ZvxOmCs+2OjizZ/Bedn3AJ
	 lAmLx53rfa+dztvuTzorZGPnaqSjddLbEg2hFnc3osWIv+C38LgTO2q0XUDtZIIvUaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=picMzPi/QFSr+Quy+ALKvD377cDScLt3dlGZL+4xL0MPzz2nNKiK4CtDtaDGt0elo0Gc
	 kK/CKbUfIuLQy11hB+oM3K0dm1FmkAEIbmQ9G8tq0KacEIOMOzUhC/BHnH4g2d0Zv6eAM
	 maNAVakZiTlk2OqUkXmoZRtJbGiYVUQ21WSErOfRE9Uk32aO9HsmQF/lyk1Tb0ffhflq/
	 iE/6bR29cPYMVXfJEzb+3vu8htmIYUe/N6Ag+JhspiLqKpbYHUNO1ThnLd54SBLamX3qy
	 qUEM5B9y6YCMkUZH2IfE1n3/1G7s1Vu7udzKOAQsw5PJP5Vvcq+7peWVTvL9FYofkPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haYu43KR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD84606A31A;
	Thu, 24 Dec 2026 10:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haYu43KR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766641F000D9;
	Thu, 24 Dec 2026 10:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109450;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=haYu43KRTwvtUrCJO2DMRPsBz95QL9CgFIWgU6f/kZNB5Spisk+3OCgDfFHf7Czg+
	 skBntSuBe8GzdlZb8Zyc64u2raXb97xnMF3n9X8ktm9d78qf8ExmgYNMXcrVJ3sTE0
	 TVYNlNUpVMvxoiC1naxH3513LIYqled2ZKbZSy7i+XkS0XGVWeFsLljP/pFtGD5W5L
	 p/AQ0gk+4p3Yiqx4L7YPpMGwx3mYj99nPxuimJQV6DXeuPTitD2EHQGOjegVAL1W9S
	 eolNq74EYXnzdhKfiumwyQ9zGefkqCArKI1t9KILzsKbU0JTwY8WNL/tsUXFwfAsVW
	 jKGrwOxO30JTA==
From: netdev-bot+sinfo@kernel.org
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>, netdev@vger.kernel.org,
 Herbert Xu <herbert@gondor.apana.org.au>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH] xfrm: interface: make the skb head writable before transforming
Date: Thu, 24 Dec 2026 10:50:50 +0000
Message-ID: <179810945002.3287.4290002179086425141@kernel.org>
In-Reply-To: <20261224104519.868666-1-malhyuk97@gmail.com>
References: <20261224104519.868666-1-malhyuk97@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
