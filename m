Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738614;
	b=o6IBkEpL4HrWavDCvtADzJQJQhtViero8bNQgot4jRKVhCYeITUCydsF2ExaRRHklNdH
	 znx3P8Zfp0kVxYB/arErgYiGqHd81IoUeCH3M885cWHkNkr5eh/D7br3d5BIDpUyRxrfE
	 nXFHnBWXEO9meEow0KPWeEO029VFNtGJIdInpJ/DimLvjW14IS7uZJHFHWUROnF4E1B7J
	 A+in2kFnvENbrLvyc8eKPMdovE5K2IW1RMz2CSCYQzB3pw6ed8GOGyvIORgobp1J1b1x3
	 82vKeAa8cEHxRKyaIKzvHUqoDDHVFFH3XUcanOCEFa+46BF44vCATGaBuVHZWz6Mkkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=pVQpin30FFRHPnTE+QYO2dtjb4Ku3lqEJfWVqiURllUCL/zZ8scjmwJaUK/Myz2mJ3Zk
	 uBgfpJ29Lzyg3/5dLw64Ts6HdYeiBoZ2agRFNwNMq13IIBu+3HToS7udDis0fFr7pUUfv
	 1QPYFe4+aWDVXsSBMzpm7pd4Q2x54mJNQvWgA+au5oP0x8FZ3CLuebTUHCztqdkjFN0Km
	 Uq9J/CAW9Pn3VaEmGGu0eUQhFFyN8r/EruJzWrxwlAKYPcMLKLqr6rMPw8ec7ovxRnbiw
	 E531U3k1k4IM/JLgRd6cQLcSrIZxBS4Rz7ZRLWz3punXTCoyQpk9QbD8lgBqEznawmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjmvD0oL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDCE606A33A;
	Sun, 20 Dec 2026 03:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjmvD0oL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390531F000DB;
	Sun, 20 Dec 2026 03:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738613;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HjmvD0oL1nDDv5D8+rEuprxXt3QnukIL3A1eWEodvYNsuNFNLgcGxlkqgBXvJ8mw5
	 rSPGOAlwfW4vSsu3DVNzEXxn77ewNmbbX6g98IydGKUQ53MCM94Bd107uymE3wzma4
	 42TZlrc2mguy223DdzHFOpWpr3MKgX2Lz70qCjO/1ecp5G/6mw4z2rxOJagiJXbBhO
	 ZK8CxwRHtFVXaunc9k9xavHShd5JJCQSo25nLP6vtr6rzySXvr98DUUF4l5wn0U65d
	 toF/HyPTdSAtNsizVZmBqkS54M0oWttk6/5wDYBkel0hrJlnRUMfze6IGjlnY2bwZi
	 i3LBE3TeWhrfw==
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
Subject: Re: [PATCH] ptp: ocp: handle missing signal output resources
Date: Sun, 20 Dec 2026 03:50:12 +0000
Message-ID: <179773861281.382735.5541061140931502683@kernel.org>
In-Reply-To: <TYCPR01MB11607AB43FC9D08A395E6F586895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
References: <TYCPR01MB11607AB43FC9D08A395E6F586895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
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
