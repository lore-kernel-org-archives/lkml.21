Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028808;
	b=hUxokbsPK2wdtF00cxT/ZItxdR6m9SDnrb6cUzNIvMKLqCKt4UczhhgPX7abg+5/tHo+
	 eO8lnCJ/3fHJ+tl7qX4O4nmWDJikCMJDjrAttsJQTS79EGIqoz8yyxr4RcV/XghQ7tGYN
	 j/bqjcaWusSC6Zv+uWyjRNP6l4IJt1g/3Am8xT4WMXR9mTA7JqEvNmiYEsyaf+h3A7o9L
	 SKOony/eSv+TjLc7ylp6RoZQ39Zn5U/SwPCVQRFywl2bhUi4sVRYad/kWGjVlkBLDzM4A
	 q35oRhHhnYV6e9doth5ZBP7v2JSuvlI8DfD/N7lqZAElOlf85WQEW9sqlepIN1Qd03g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=sne07D4D1/LdzS9uSJcbpoUtpwLWXtkBbUGNEWBUot6fo7015ghC0v5uvsF0ZfRTgh1d
	 KE4SeElPgDyW2BP/pvRRjUC75fFKGnHTqdZh0zI+HiC9tCbQGGTI8pxJZP9Ezg0s1gSJL
	 3jRWydsHsV3XI/pweL/AFK70twNTg6d0bO7z6Lt9Tw1xGBmNLwJ2F8W4syEEBb/C+8AsG
	 Sn3Il6FiDTGXk9eOhtSY/34uYNSinur6XRHs3wrl24nPwcwLY6xzB4H906RQvarS+MKHj
	 kR3qlLXuOlIUNnKgYcvC/pf37/1OYXgXk2/u9BXaJQOnz8KWxN0lvqA6j9N0yG8/LdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV+5+A5y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757CF606A31C;
	Mon, 30 Nov 2026 08:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV+5+A5y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AD661F00897;
	Mon, 30 Nov 2026 08:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796028807;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AV+5+A5ySOSIW1IRGyEB4CkMnBr7aKt/Jej5cupGyTVFDdTYaqGplAxcWQ6LM2lLB
	 hioV1QMJWrmwL/BzP80YHTFp0yD0vS/1wLzolpa3h5Vm+iiG1WTnO3qbrlwApLgflZ
	 K+K9tX0OhL5J+5QKARbqdQ37Y0c/oKG+5fwa2e4+Rd5P8QkfrP0XXlq8Sdn43xZ+BI
	 zcvv1tJAytYUTxmC/rEdZGmD7RoOb6NXtgAEXzim7CQqK1/ld3pvZNuZSHGdPmmmn3
	 o1WVlfeGc9gfiGfElC2wWFzjNhDk4eCrtirgWzBKfdoSswRE1MsQDdm2yV7somLpMk
	 9z7VQ/vv/HlUA==
From: netdev-bot+sinfo@kernel.org
To: Binbin Deng <18983559317@163.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v1] net: sched: fully initialize tcf_chain before
 publishing it with RCU
Date: Mon, 30 Nov 2026 08:53:26 +0000
Message-ID: <179602880691.3305.16684147868697525989@kernel.org>
In-Reply-To: <20261130084751.151177-1-18983559317@163.com>
References: <20261130084751.151177-1-18983559317@163.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
