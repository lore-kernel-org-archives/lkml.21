Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456300;
	b=2uWFYOVwSXTkDWUnpCGQEYq4cA0czYZOi7UDHEKXjMuNhmTcSpGGoyT5i1yOil7Rvhzv
	 QQUnrgMTGc+hwr3ToH8zep/bUFPb2rr9+RtM4AITvTxhmkcq8NRS8Ywqot1LQ+JZl2nZs
	 YY+Nl7b03FHWkhU9mxRozzewshOg+yUYZvSZxpd/jYXErieR23T0aDRIpRhfNB5QFcdgv
	 ytF5AJsWh9WEHYibeqtcLT9Cm6RvgDxb3oVxlmbOlimy5BaOlrBNxEkg7sPcBBwWEIbsk
	 QY8u5+3pU1tSC3uSTZrbhSn0wZwVPFFfS7Fg9G8umfsbgtZn0Rx1MrjK9gAcwfl0M/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456300;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=d3hkcCQyWD7M3BaYyLxloqmDkIW9G2btRvnh6ZZXFFR7CK1iKxmhbK5ScJoh9c8Kg1aN
	 Y7AFSsVKwiUtK+8arbEMEW6wPinQekfUAXdw0Jeu7KE4Ltq9JgsxTIdluVLLRueyZHwwi
	 LEZ69nBz7DmWonif7H05OSU85O+tCmLgK49KBFZBLJHuVKhzHr4Cxvfn3KwEnDuQR8uWf
	 r6J0hFKVKigmmG6tdQxt1qYjVYIEwqIOku3loUQAGz4RHx6kbpFRuNgfucEIeNtePY5RP
	 tQXohPkn/VIm/d/2XZ+bY+YPxgykZ7Bn7sasjgC1/6cfwFGszU1sf7g56bL/nnVhG5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYZG4kNX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04129606A322;
	Sat,  5 Dec 2026 07:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYZG4kNX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A654B1F0092B;
	Sat,  5 Dec 2026 07:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456299;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IYZG4kNXu9Sh3Amaq+Q2P9ZUv2bQ1uAfLQwhGm1WLbpiT3nnRGhm6Z8sDlict4JuR
	 BJUDJXAa3Fyuggf67Vu1cQE1f7D8nbIT/HYOAGyxBno4zRlHK+6QXTwuT7GJ8lpzzV
	 SrYmzDLAF0XIxZYNq0Mxp284hTipVQ9aIIEmWydk+p7cCwcAKcthZ/yPKqPx3mcYD8
	 ygqTsUZuWmIA282RvG/UgeGv0AuWQFbHj2qGyFFKNE2bjAzwAqnqHWC0vHgX1IU8p3
	 z/yI9mA08vSJ1toZeX3ydLoErlXVPluQqh2mXbJVPPvcNEMkAxaUPMSJsl7bOJ0VH5
	 SxLGqqbYrWDdQ==
From: netdev-bot+sinfo@kernel.org
To: Jack Wang <163wangjack@gmail.com>
Cc: vinicius.gomes@intel.com, jhs@mojatatu.com, xiyou.wangcong@gmail.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, victor@mojatatu.com, mhm.dawod@gmail.com,
 esalomatkina@ispras.ru, andriy.shevchenko@linux.intel.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v5 0/2] net/sched: cbs: fix 32-bit rate conversions
 and slope tearing
Date: Sat, 05 Dec 2026 07:38:18 +0000
Message-ID: <179645629820.3305.6680326564896908402@kernel.org>
In-Reply-To: <20261205073304.86227-1-163wangjack@gmail.com>
References: <20261205073304.86227-1-163wangjack@gmail.com>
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
