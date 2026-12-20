Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738606;
	b=ITgJSv2nGiCtvGUmtWyG6PM2CFH8iAb44CB+Et7b+q/MLFP7h4dl/nSvXGhrEVFkI1Zx
	 GoVIr4VezS9A6Y1Cq2K6tmW2MLhpQ/uqQnS3Sar5sfIDRo+3nuz4B4BoFu2HdQEY15Hn8
	 jOBGJRShc4vPDFsWh6nL2VZXBAJ2xOWh1vhCDcaPvZTQvnnNp8TcQcHNADqchSqE/gaIv
	 cpVDvidjetwA1W6RL84Fy7ekNxqUDZDbelknvNE7IFl15ufv+VZhA5jN1Lt35F7v3fEc3
	 KeWB4IIktcodLGTonWDeOhBtFC/XOirqdeDs5Hk8Qk2rnYN0N6xQoHbWLMq2i3iIqjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=DNFDuWyWitHEzZJB/5RxXSC7hKRKrjTo4ZAFYT0q8S9qBoYr1WQdkYH+/HOjM0ys5pnX
	 MiIeJCpRm5Nfn81aTPmcnPKF6UYTOZfXFB0sZweQ4n/QBRBCFhZDOsUMpzMXM7fNQ/nT4
	 RpdnLu4J1OuczjU+1Mexus/WIM8QerdgNbON0IqYve5gWulgRS8rTj3ymJLbe+MmVfqyd
	 s7LjtLkbqlh42PAVpmRq/QaV/VQKTCuajt86Ok6LxAQxo3TFRN0Gj1zlCWmnYQFCQtTlX
	 k028GOgwC1bHw2OLAmUG+GCI6stOqjeu6mvlKqgPMkc3Or6ItGSHohFUOLEa6tcdbQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPerSEUm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66794606A325;
	Sun, 20 Dec 2026 03:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPerSEUm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD011F000D9;
	Sun, 20 Dec 2026 03:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738606;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nPerSEUmjd5qtbWMtYm/notAqjgARBvJdqKUM1AToGMOxk0dofIqKaCPJ/8FpHn8I
	 PbpXtu6XEEgX2491Fhw/gxL+ll/elvUhEkGQFFfVVgIaaP1PE3RrM3xSScA8xM1Hzh
	 Wi1/LUs7YhfKqbNjUfZdOUgAHUGw781XftZJtxgRqQE82veknx7n4oNh0+fvPz8bOg
	 q9m5KmLVsbdd2OHi0WRlUkaLmgnjETfFIjbD2HjTibcs3bCVtSvo0uD6PuxZya6EDj
	 BJtI5uxkGQ35KQ2eSYBJRzPnif5mQ9lIL9mssswONu2PIaLgNxZ1pCnJ8ETRn08ZEn
	 dDnyO9XFtGhcQ==
From: netdev-bot+sinfo@kernel.org
To: Jianqiang Zou <jq.zou@outlook.com>
Cc: Richard Cochran <richardcochran@gmail.com>,
 Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Bin Yu <byu@xidian.edu.cn>,
 Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Xuan Tang <26031212449@stu.xidian.edu.cn>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ptp: ocp: initialize system timestamp clock ID
Date: Sun, 20 Dec 2026 03:50:04 +0000
Message-ID: <179773860474.382735.8481061897890798686@kernel.org>
In-Reply-To: <TYCPR01MB116074E6255BBF4068168903D895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
References: <TYCPR01MB116074E6255BBF4068168903D895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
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
